// telegram @hooktable
function scanFunctionBody(src, startPos) {
    const tokenRe = /\b(if|then|elseif|else|for|while|do|function|repeat|until|end)\b|"(?:[^"\\]|\\.)*"/g;
    tokenRe.lastIndex = startPos;
    let depth = 1;
    let pendingLoop = false;
    let m;
    while ((m = tokenRe.exec(src))) {
        const kw = m[1];
        if (!kw) continue;
        if (kw === "if" || kw === "function" || kw === "repeat") depth++;
        else if (kw === "for" || kw === "while") { depth++; pendingLoop = true; }
        else if (kw === "do") { if (pendingLoop) pendingLoop = false; else depth++; }
        else if (kw === "until" || kw === "end") {
            depth--;
            if (depth === 0) return { body: src.slice(startPos, m.index), end: tokenRe.lastIndex };
        }
    }
    throw new Error("unterminated handler body while scanning the Phoenix opcode table");
}
function extractHandlers(src) {
    const headRe = /(\w+)\[(\d+)\]=function\((\w+),(\w+),(\w+),(\w+)\)/g;
    const byTable = new Map();
    let m;
    while ((m = headRe.exec(src))) {
        const [, table, num, inst, reg, consts, frame] = m;
        const { body, end } = scanFunctionBody(src, headRe.lastIndex);
        if (!byTable.has(table)) byTable.set(table, []);
        byTable.get(table).push({ num: Number(num), params: { inst, reg, consts, frame }, body });
        headRe.lastIndex = end;
    }
    let best = null;
    for (const [table, list] of byTable) if (!best || list.length > best.list.length) best = { table, list };
    if (!best || best.list.length < 20) throw new Error("could not locate the Phoenix opcode handler table");
    return best.list;
}
function normalizeBody(h) {
    const { inst, reg, consts, frame } = h.params;
    const map = { [inst]: "I", [reg]: "R", [consts]: "K", [frame]: "F" };
    return h.body.replace(/(?<![.\w])[A-Za-z_]\w*/g, (id) => (map[id] !== undefined ? map[id] : id));
}
const W = "\\w+";
const RULES = [
    ["SELFCALL", (s) => /I\.d/.test(s) && /\+1\]=\w+;/.test(s) && /\(\)/.test(s)],
    ["GETTABLECALL", (s) => /I\.d/.test(s) && /\(\)/.test(s) && /local \w+=R\[I\.b\];/.test(s)],
    ["LOADKSETTABLE", (s) => /R\[I\.d\]=/.test(s) && /K\[I\.c\+1\]/.test(s)],
    ["TAILCALL", (s) => /\.done=true/.test(s) && /if not \w+ then \w+\(\);end;/.test(s)],
    ["RETURN", (s) => /\.done=true/.test(s) && /\.rc=0/.test(s)],
    ["CALL", (s) => /if not \w+ then \w+\(\);end;/.test(s) && /I\.c-1/.test(s)],
    ["CLOSURE", (s) => /\.nups==0/.test(s)],
    ["VARARG", (s) => /\.numvarargs/.test(s)],
    ["SETLIST", (s) => /\*50/.test(s)],
    ["FORLOOP", (s) => />0 and \w+<=\w+\)?\s*or\s*\(?\w+<=0 and \w+>=\w+/.test(s)],
    ["FORPREP", (s) => new RegExp(`R\\[${W}\\]=R\\[${W}\\]-R\\[${W}\\+2\\];`).test(s)],
    ["TFORLOOP", (s) => /~=nil then R\[\w+\+2\]=R\[\w+\+3\];/.test(s)],
    ["CLOSE", (s) => /^if F\.O then \w+\(I\.a,F\.O,R\);end;$/.test(s)],
    ["EQJMP", (s) => /1-\w+\(/.test(s) && /\.sbx/.test(s) && /==/.test(s) && /I\.a~=0/.test(s)],
    ["LTJMP", (s) => /1-\w+\(/.test(s) && /\.sbx/.test(s) && /\w\)<\w/.test(s) && /I\.a~=0/.test(s)],
    ["LEJMP", (s) => /1-\w+\(/.test(s) && /\.sbx/.test(s) && /\)<=\w/.test(s) && /I\.a~=0/.test(s)],
    ["TESTSETJMP", (s) => /1-\w+\(/.test(s) && /\.sbx/.test(s) && /\[0\]=/.test(s)],
    ["TESTJMP", (s) => /1-\w+\(/.test(s) && /\.sbx/.test(s) && /~=nil and/.test(s)],
    ["TESTSET", (s) => /\[0\]=/.test(s) && /~=nil and/.test(s)],
    ["TEST", (s) => /~=nil and/.test(s) && /I\.c~=0/.test(s)],
    ["EQ", (s) => /I\.a~=0 and 1 or 0/.test(s) && /\)==\w+\(/.test(s)],
    ["LT", (s) => /I\.a~=0 and 1 or 0/.test(s) && /\)<\w+\(/.test(s)],
    ["LE", (s) => /I\.a~=0 and 1 or 0/.test(s) && /\)<=\w+\(/.test(s)],
    ["JMP", (s) => /I\.sbx/.test(s) && !/I\.[abcd]\b/.test(s)],
    ["LOADBOOL", (s) => /I\.b~=0/.test(s) && /I\.c~=0 and 1 or 0/.test(s)],
    ["GETGLOBAL", (s) => /I\.bx\+1/.test(s) && /==nil then/.test(s)],
    ["SETGLOBAL", (s) => /I\.bx\+1/.test(s) && /R\[I\.a\];/.test(s) && /\w+\[\w+\]=\w+;/.test(s)],
    ["LOADK", (s) => /I\.bx\+1/.test(s) && /R\[I\.a\]=\w+;$/.test(s)],
    ["GETUPVAL", (s) => /F\.U\[I\.b\+1\]/.test(s) && /R\[I\.a\]=/.test(s)],
    ["SETUPVAL", (s) => /F\.U\[I\.b\+1\]/.test(s)],
    ["LOADNIL", (s) => /^(?:local \w+,\w+=I\.a,I\.b;)?for \w+=\w+(?:\.a)?,\w+(?:\.b)?(?:,1)? do R\[\w+\]=nil;end;$/.test(s)],
    ["NEWTABLE", (s) => /^R\[I\.a\]=\{\};$/.test(s)],
    ["SELF", (s) => /R\[\w+\+1\]=R\[\w+\];R\[\w+\]=R\[\w+\]\[/.test(s)],
    ["CONCAT", (s) => /\.\./.test(s)],
    ["UNM", (s) => /^R\[I\.a\]=-R\[I\.b\];$/.test(s)],
    ["NOT", (s) => /^R\[I\.a\]=not R\[I\.b\];$/.test(s)],
    ["LEN", (s) => /^R\[I\.a\]=#R\[I\.b\];$/.test(s)],
    ["MOVE", (s) => /^R\[I\.a\]=R\[I\.b\];$/.test(s) || /^local (\w+)=R\[I\.b\];R\[I\.a\]=\1;$/.test(s)],
];
const ARITH = { "+": "ADD", "-": "SUB", "*": "MUL", "/": "DIV", "%": "MOD", "^": "POW" };
function classifyArith(s) {
    let m = s.match(/^R\[I\.a\]=\w+\(I\.b,R,K\)([-+*/%^])\w+\(I\.c,R,K\);$/);
    if (m) return ARITH[m[1]];
    m = s.match(/^local (\w+)=\w+\(I\.b,R,K\);local (\w+)=\w+\(I\.c,R,K\);R\[I\.a\]=\1([-+*/%^])\2;$/);
    if (m) return ARITH[m[3]];
    return null;
}
function classifyTableAccess(s) {
    if (/^R\[I\.a\]=R\[I\.b\]\[\w+\(I\.c,R,K\)\];$/.test(s)) return "GETTABLE";
    if (/^local (\w+)=R\[I\.b\];local (\w+)=\w+\(I\.c,R,K\);R\[I\.a\]=\1\[\2\];$/.test(s)) return "GETTABLE";
    if (/^R\[I\.a\]\[\w+\(I\.b,R,K\)\]=\w+\(I\.c,R,K\);$/.test(s)) return "SETTABLE";
    if (/^local (\w+)=R\[I\.a\];local (\w+)=\w+\(I\.b,R,K\);local (\w+)=\w+\(I\.c,R,K\);\1\[\2\]=\3;$/.test(s)) return "SETTABLE";
    return null;
}
function classifyOpcodes(loaderSrc) {
    const handlers = extractHandlers(loaderSrc);
    const table = new Map();
    for (const h of handlers) {
        const s = normalizeBody(h);
        let name = classifyArith(s) || classifyTableAccess(s);
        if (!name) {
            for (const [ruleName, test] of RULES) {
                if (test(s)) { name = ruleName; break; }
            }
        }
        if (!name) {
            throw new Error(`unrecognized Phoenix opcode handler ${h.num}; body:\n${h.body}\n\nThis Phoenix build uses a handler shape this tool doesn't know yet - add a rule to src/vmscheme.js.`);
        }
        table.set(h.num, name);
    }
    return table;
}
module.exports = { classifyOpcodes, extractHandlers };
