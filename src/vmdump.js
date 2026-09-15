// telegram @hooktable
const fs = require("fs");
const os = require("os");
const path = require("path");
const { execFileSync } = require("child_process");
function findLoaderNames(src) {
    const unlockM = src.match(/local function (\w+)\((\w+),(\w+)\)local \w+=\2\.blocks\[\3\];if not \w+ or \w+\.unlocked then return;end;/);
    if (!unlockM) throw new Error("could not locate the block-unlock function; input doesn't look like Phoenix output");
    const rootM = src.match(/local (\w+)=(\w+)\(\);(\w+)=nil;/);
    if (!rootM) throw new Error("could not locate the root prototype deserialization (local root=readProto();blob=nil;)");
    const constM = src.match(/(\w+)\(\w+,\w+\.bx\+1\)/);
    if (!constM) throw new Error("could not locate the lazy constant decoder");
    const tailM = src.match(/local (\w+)=\(\(\d+\+\w+\)\)%65536;/);
    if (!tailM) throw new Error("could not locate the VM entry trampoline");
    return {
        unlockFn: unlockM[1],
        rootVar: rootM[1],
        constFn: constM[1],
        tailIndex: tailM.index,
    };
}
function buildHarness(src, dumpPath) {
    const n = findLoaderNames(src);
    const dumpPathLua = dumpPath.replace(/\\/g, "/");
    const injected = `
do
    local __fs = require("@lune/fs")
    local __fmt, __byte, __concat = string.format, string.byte, table.concat
    local function __str(s)
        local t = {}
        for i = 1, #s do t[i] = __fmt("%02x", __byte(s, i)) end
        return '"' .. __concat(t) .. '"'
    end
    local function __num(v)
        if v ~= v then return '"nan"' end
        if v == math.huge then return '"inf"' end
        if v == -math.huge then return '"-inf"' end
        return __fmt("%.17g", v)
    end
    local function __val(v)
        if v == nil then return "null" end
        return __num(v)
    end
    local function __dumpProto(p, out)
        for bi = 1, #p.blocks do
            ${n.unlockFn}(p, bi)
        end
        out[#out + 1] = '{"numparams":' .. p.numparams
            .. ',"isVararg":' .. p.is_vararg
            .. ',"maxstack":' .. p.maxstacksize
            .. ',"nups":' .. p.nups
            .. ',"code":['
        for pc = 1, p.numCode do
            local bi = p.pcToBlock[pc]
            local blk = bi and p.blocks[bi]
            if pc > 1 then out[#out + 1] = "," end
            if blk and blk.p_OP and blk.p_OP[pc] ~= nil then
                local raw = blk.p_OP[pc]
                out[#out + 1] = "[" .. raw .. "," .. __val(p.invPerm[raw])
                    .. "," .. __val(blk.p_A[pc]) .. "," .. __val(blk.p_B[pc])
                    .. "," .. __val(blk.p_C[pc]) .. "," .. __val(blk.p_D[pc])
                    .. "," .. blk.regKey .. "]"
            else
                out[#out + 1] = "null"
            end
        end
        out[#out + 1] = '],"consts":['
        local consts = p.constants
        for i = 1, p.numconstants do
            local v = consts[i]
            if type(v) == "table" and v[1] then
                v = ${n.constFn}(consts, i)
            end
            if i > 1 then out[#out + 1] = "," end
            local t = type(v)
            if v == nil then
                out[#out + 1] = '{"t":"nil"}'
            elseif t == "boolean" then
                out[#out + 1] = '{"t":"bool","v":' .. (v and "true" or "false") .. '}'
            elseif t == "number" then
                out[#out + 1] = '{"t":"num","v":' .. __num(v) .. '}'
            elseif t == "string" then
                out[#out + 1] = '{"t":"str","hex":' .. __str(v) .. '}'
            else
                out[#out + 1] = '{"t":"unknown","type":"' .. t .. '"}'
            end
        end
        out[#out + 1] = '],"children":['
        for i = 1, p.numprototypes do
            if i > 1 then out[#out + 1] = "," end
            __dumpProto(p.prototypes[i], out)
        end
        out[#out + 1] = "]}"
    end
    local __out = {}
    __dumpProto(${n.rootVar}, __out)
    __fs.writeFile("${dumpPathLua}", __concat(__out))
end
do return end
`;
    return src.slice(0, n.tailIndex) + injected + src.slice(n.tailIndex);
}
function locateLune() {
    const candidates = ["lune", "lune.exe"];
    for (const c of candidates) {
        try {
            execFileSync(c, ["--version"], { stdio: "pipe" });
            return c;
        } catch (_) { }
    }
    const home = os.homedir();
    for (const p of [path.join(home, ".aftman", "bin", "lune.exe"), path.join(home, ".rokit", "bin", "lune.exe")]) {
        if (fs.existsSync(p)) return p;
    }
    throw new Error("could not find the `lune` Luau runtime on PATH. Install it (e.g. via aftman/rokit: `aftman add lune-org/lune`) to enable VM bytecode extraction.");
}
function decodeConsts(consts) {
    return consts.map((c) => {
        switch (c.t) {
            case "nil": return { __nil: true };
            case "bool": return c.v;
            case "num":
                if (c.v === "nan") return NaN;
                if (c.v === "inf") return Infinity;
                if (c.v === "-inf") return -Infinity;
                return c.v;
            case "str": return Buffer.from(c.hex, "hex").toString("latin1");
            default: return { __error: "unsupported constant type " + c.type };
        }
    });
}
function normalizeProto(p) {
    return {
        numparams: p.numparams,
        isVararg: p.isVararg !== 0,
        maxstack: p.maxstack,
        nups: p.nups,
        code: p.code.map((ins) => ins && {
            raw: ins[0], op: ins[1], a: ins[2], b: ins[3], c: ins[4], d: ins[5], key: ins[6],
        }),
        consts: decodeConsts(p.consts),
        children: p.children.map(normalizeProto),
    };
}
function dumpVm(loaderSrc) {
    const lune = locateLune();
    const tmpDir = fs.mkdtempSync(path.join(os.tmpdir(), "phoenix-"));
    const scriptPath = path.join(tmpDir, "harness.luau");
    const dumpPath = path.join(tmpDir, "dump.json");
    fs.writeFileSync(scriptPath, buildHarness(loaderSrc, dumpPath), "latin1");
    try {
        execFileSync(lune, ["run", scriptPath], { stdio: "pipe" });
    } catch (err) {
        const out = (err.stdout || "").toString() + (err.stderr || "").toString();
        throw new Error("lune failed while executing the Phoenix loader:\n" + out);
    }
    if (!fs.existsSync(dumpPath)) throw new Error("lune ran but did not produce a dump (loader layout may have changed)");
    const data = JSON.parse(fs.readFileSync(dumpPath, "utf8"));
    fs.rmSync(tmpDir, { recursive: true, force: true });
    return normalizeProto(data);
}
module.exports = { dumpVm, buildHarness };
