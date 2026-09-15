// telegram @hooktable
const { classifyOpcodes } = require("./vmscheme");
const IS_MASKED_B = new Set(["MOVE"]);
function decodeInstructions(code, opcodeTable) {
    const instrs = [];
    for (let idx = 0; idx < code.length; idx++) {
        const raw = code[idx];
        const pc = idx + 1;
        if (!raw) { instrs.push({ pc, name: "NOP" }); continue; }
        const name = opcodeTable.get(raw.op);
        if (!name) throw new Error(`unknown Phoenix opcode ${raw.op} at pc=${pc}`);
        const key = raw.key;
        const a = raw.a ^ key;
        const b = IS_MASKED_B.has(name) ? (raw.b ^ key) : raw.b;
        const c = raw.c;
        const d = raw.d;
        const sbx = d !== null && d !== undefined ? d : b;
        instrs.push({ pc, name, a, b, c, d, bx: b, sbx });
    }
    return instrs;
}
function luaStringLiteral(s) {
    let out = '"';
    for (const ch of s) {
        const code = ch.codePointAt(0);
        if (ch === '"') out += '\\"';
        else if (ch === "\\") out += "\\\\";
        else if (ch === "\n") out += "\\n";
        else if (ch === "\r") out += "\\r";
        else if (ch === "\t") out += "\\t";
        else if (code < 0x20 || code === 0x7f) out += "\\" + code;
        else out += ch;
    }
    return out + '"';
}
function emitAssign(stmts, target, value) {
    if (target !== value) stmts.push(`${target} = ${value}`);
}
function isConstNil(v) {
    return v && typeof v === "object" && v.__nil === true;
}
function numberLiteral(v) {
    if (!Number.isFinite(v)) return "0";
    if (Number.isInteger(v)) return String(v);
    return String(v);
}
function constLiteral(v) {
    if (isConstNil(v)) return "nil";
    if (v && typeof v === "object" && v.__error) throw new Error("constant failed extraction: " + v.__error);
    if (typeof v === "boolean") return v ? "true" : "false";
    if (typeof v === "number") return numberLiteral(v);
    if (typeof v === "string") return luaStringLiteral(v);
    return "nil";
}
const LUA_KEYWORDS = new Set(["and", "break", "do", "else", "elseif", "end", "false", "for", "function", "goto", "if", "in", "local", "nil", "not", "or", "repeat", "return", "then", "true", "until", "while"]);
function indexExpr(target, keyLiteral) {
    const m = keyLiteral.match(/^"([A-Za-z_][A-Za-z0-9_]*)"$/);
    if (m && !LUA_KEYWORDS.has(m[1])) return `${target}.${m[1]}`;
    return `${target}[${keyLiteral}]`;
}
let envTableUsed = false;
const GLOBAL_ENV_NAME = "_ENV_TABLE";
function globalExpr(keyLiteral) {
    const m = keyLiteral.match(/^"([A-Za-z_][A-Za-z0-9_]*)"$/);
    if (m && !LUA_KEYWORDS.has(m[1])) return m[1];
    envTableUsed = true;
    return `${GLOBAL_ENV_NAME}[${keyLiteral}]`;
}
const SIMPLE_EXPR_RE = /^(?:f\d+_r\d+|"(?:[^"\\]|\\.)*"|-?\d+(?:\.\d+)?(?:e-?\d+)?|true|false|nil|[A-Za-z_][A-Za-z0-9_]*)$/;
const REG_RE = /^f\d+_r\d+$/;
const LHS_PREFIX_RE = /^(?:f\d+_r\d+, )*f\d+_r\d+ = /;
function lhsPrefix(line) {
    const m = line.match(LHS_PREFIX_RE);
    return m ? m[0] : null;
}
function assignsTo(line, reg) {
    const prefix = lhsPrefix(line);
    if (!prefix) return false;
    return prefix.slice(0, -3).split(", ").includes(reg);
}
function copyPropagate(stmts, localRegs) {
    const out = stmts.slice();
    for (let i = 0; i < out.length; i++) {
        const m = out[i].match(/^(f\d+_r\d+) = (.+)$/);
        if (!m) continue;
        const [, reg, expr] = m;
        if (!SIMPLE_EXPR_RE.test(expr)) continue;
        if (localRegs && !localRegs.has(reg)) continue;
        const wordRe = new RegExp(`\\b${reg}\\b`, "g");
        const exprIsReg = REG_RE.test(expr);
        let useCount = 0, useIndex = -1, blocked = false;
        for (let j = i + 1; j < out.length; j++) {
            const line = out[j];
            const isRedef = assignsTo(line, reg);
            const prefix = isRedef ? lhsPrefix(line) : null;
            const lineForCounting = prefix ? line.slice(prefix.length) : line;
            const matches = lineForCounting.match(wordRe) || [];
            useCount += matches.length;
            if (useCount === 1 && useIndex === -1) useIndex = j;
            if (useCount > 1) { blocked = true; break; }
            if (exprIsReg && assignsTo(line, expr)) { blocked = true; break; }
            if (isRedef) break;
        }
        if (blocked || useCount !== 1) continue;
        if (out[useIndex].includes("\n")) continue;
        const useLine = out[useIndex];
        const prefix = lhsPrefix(useLine);
        if (prefix) {
            out[useIndex] = prefix + useLine.slice(prefix.length).replace(wordRe, expr);
        } else {
            out[useIndex] = useLine.replace(wordRe, expr);
        }
        out.splice(i, 1);
        i--;
    }
    return out;
}
function foldTableConstructors(stmts) {
    const out = [];
    for (let i = 0; i < stmts.length; i++) {
        const m = stmts[i].match(/^(\S+) = \{\}$/);
        if (!m) { out.push(stmts[i]); continue; }
        const reg = m[1];
        const fields = [];
        let j = i + 1;
        for (; j < stmts.length; j++) {
            const fm = stmts[j].match(/^(\S+)\[(.+)\] = (.+)$/);
            if (!fm || fm[1] !== reg) break;
            if (fm[3].includes(reg)) break;
            fields.push([fm[2], fm[3]]);
        }
        if (fields.length === 0) { out.push(stmts[i]); continue; }
        const body = fields.map(([k, v]) => {
            const km = k.match(/^"([A-Za-z_][A-Za-z0-9_]*)"$/);
            if (km && !LUA_KEYWORDS.has(km[1])) return `${km[1]} = ${v}`;
            return `[${k}] = ${v}`;
        }).join(", ");
        out.push(`${reg} = { ${body} }`);
        i = j - 1;
    }
    return out;
}
function foldSelfCalls(stmts) {
    const out = [];
    for (let i = 0; i < stmts.length; i++) {
        const selfM = stmts[i].match(/^(f\d+_r)(\d+) = (\S+)\[(.+)\]$/);
        if (selfM) {
            const [, prefix, regNum, tableExpr, keyLiteral] = selfM;
            const methodReg = `${prefix}${regNum}`;
            const selfArgReg = `${prefix}${Number(regNum) + 1}`;
            const nextLine = stmts[i + 1];
            const km = keyLiteral.match(/^"([A-Za-z_][A-Za-z0-9_]*)"$/);
            if (nextLine && km && !LUA_KEYWORDS.has(km[1])) {
                const esc = (s) => s.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
                const callM = nextLine.match(new RegExp(`^((?:\\S+, )*\\S+ = |return )?${esc(methodReg)}\\(${esc(selfArgReg)}(?:, (.+))?\\)$`));
                if (callM) {
                    const copyLine = out[out.length - 1];
                    const copyM = copyLine && copyLine.match(new RegExp(`^${esc(selfArgReg)} = (\\S+)$`));
                    if (copyM && copyM[1] === tableExpr) out.pop();
                    const [, pfx, restArgs] = callM;
                    const call = `${tableExpr}:${km[1]}(${restArgs || ""})`;
                    out.push(`${pfx || ""}${call}`);
                    i++;
                    continue;
                }
            }
        }
        out.push(stmts[i]);
    }
    return out;
}
function foldDotMethodCalls(stmts) {
    const out = [];
    for (let i = 0; i < stmts.length; i++) {
        const m = stmts[i].match(/^(f\d+_r\d+) = (f\d+_r\d+|[A-Za-z_]\w*)\.([A-Za-z_]\w*)$/);
        if (m) {
            const [, reg, tbl, method] = m;
            const nl = stmts[i + 1];
            const esc = (s) => s.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
            const cm = nl && nl.match(new RegExp(`^((?:\\S+, )*\\S+ = |return )?${esc(reg)}\\((.*)\\)$`));
            if (cm) {
                const [, lhs, args] = cm;
                let rest = null;
                if (args === tbl) rest = "";
                else if (args.startsWith(tbl + ", ")) rest = args.slice(tbl.length + 2);
                if (rest !== null) {
                    out.push(`${lhs || ""}${tbl}:${method}(${rest})`);
                    i++;
                    continue;
                }
            }
        }
        out.push(stmts[i]);
    }
    return out;
}
function foldCalleeLoads(stmts, localRegs) {
    const out = [];
    for (let i = 0; i < stmts.length; i++) {
        const m = stmts[i].match(/^(f\d+_r\d+) = ([A-Za-z_][\w.]*|f\d+_r\d+)$/);
        if (m && (!localRegs || localRegs.has(m[1]))) {
            const [, reg, callee] = m;
            const nl = stmts[i + 1];
            const esc = (s) => s.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
            const cm = nl && nl.match(new RegExp(`^((?:\\S+, )*\\S+ = |return )?${esc(reg)}\\((.*)\\)$`));
            if (cm && !new RegExp(`\\b${esc(reg)}\\b`).test(cm[2])) {
                out.push(`${cm[1] || ""}${callee}(${cm[2]})`);
                i++;
                continue;
            }
        }
        out.push(stmts[i]);
    }
    return out;
}
function dotSugarSettable(stmts) {
    return stmts.map((line) => {
        const m = line.match(/^(f\d+_r\d+)\[(".*")\] = (.+)$/);
        if (!m) return line;
        const [, target, key, value] = m;
        const km = key.match(/^"([A-Za-z_][A-Za-z0-9_]*)"$/);
        if (km && !LUA_KEYWORDS.has(km[1])) return `${target}.${km[1]} = ${value}`;
        return line;
    });
}
function peephole(stmts, localRegs) {
    let s = foldTableConstructors(stmts);
    s = copyPropagate(s, localRegs);
    s = foldDotMethodCalls(s);
    s = foldSelfCalls(s);
    s = foldCalleeLoads(s, localRegs);
    s = copyPropagate(s, localRegs);
    return dotSugarSettable(s);
}
let funcCounter = 0;
let vmContext = null;
function liftProto(proto, upvalNames) {
    const funcId = funcCounter++;
    const regName = (n) => `f${funcId}_r${n}`;
    const instrs = decodeInstructions(proto.code, vmContext.opcodeTable);
    const consts = proto.consts;
    const resolveRK = (x) => (x >= 256 ? constLiteral(consts[x - 256]) : regName(x));
    const resolveConst = (idx) => constLiteral(consts[idx]);
    const upvalCaptures = new Map();
    const skipSlots = new Set();
    for (let i = 0; i < instrs.length; i++) {
        if (instrs[i].name !== "CLOSURE") continue;
        const child = proto.children[instrs[i].b];
        const nups = child ? child.nups : 0;
        const caps = [];
        for (let k = 1; k <= nups; k++) skipSlots.add(instrs[i].pc + k);
        for (let k = 1; k <= nups; k++) {
            const rawDesc = proto.code[instrs[i].pc + k - 1];
            const descName = vmContext.opcodeTable.get(rawDesc.op);
            if (IS_MASKED_B.has(descName)) {
                caps.push({ fromLocal: true, index: rawDesc.b ^ rawDesc.key });
            } else {
                caps.push({ fromLocal: false, index: rawDesc.b });
            }
        }
        upvalCaptures.set(instrs[i].pc, caps);
    }
    const activeInstrs = instrs.filter((ins) => !skipSlots.has(ins.pc));
    const jumpTargets = new Set();
    const addTarget = (pc) => jumpTargets.add(pc);
    for (const ins of activeInstrs) {
        const next = ins.pc + 1;
        switch (ins.name) {
            case "JMP": addTarget(next + ins.sbx); break;
            case "FORPREP": addTarget(next + ins.sbx); break;
            case "FORLOOP": addTarget(next + ins.sbx); addTarget(next); break;
            case "EQ": case "LT": case "LE":
            case "TEST": case "TESTSET":
                addTarget(next); addTarget(next + 1); break;
            case "EQJMP": case "LTJMP": case "LEJMP":
            case "TESTJMP": case "TESTSETJMP":
                addTarget(next + ins.sbx); addTarget(next); break;
            case "LOADBOOL": if (ins.c !== 0) addTarget(next + 1); break;
            case "TFORLOOP": addTarget(next); addTarget(next + 1); break;
            default: break;
        }
    }
    function argList(base, count) {
        const parts = [];
        for (let k = 0; k < count; k++) parts.push(regName(base + k));
        return parts.join(", ");
    }
    function buildCallArgs(argBase, nargs, lastMultret, stmts) {
        if (nargs >= 0) return { args: argList(argBase, nargs), consumed: false };
        if (lastMultret && lastMultret.baseReg >= argBase && lastMultret.stmtsRef === stmts && lastMultret.nextPc === lastMultret.nextPc) {
            const fixed = [];
            for (let r = argBase; r < lastMultret.baseReg; r++) fixed.push(regName(r));
            fixed.push(lastMultret.callExpr);
            return { args: fixed.join(", "), consumed: true };
        }
        return { args: argList(argBase, 0), consumed: false };
    }
    function liftBody() {
        const TERMINATORS = new Set([
            "JMP", "FORPREP", "FORLOOP", "EQ", "LT", "LE", "TEST", "TESTSET",
            "EQJMP", "LTJMP", "LEJMP", "TESTJMP", "TESTSETJMP", "LOADBOOL",
            "TFORLOOP", "RETURN", "TAILCALL",
        ]);
        const blockDefs = [];
        let curBlock = null;
        for (const ins of activeInstrs) {
            if (curBlock === null || jumpTargets.has(ins.pc)) {
                if (curBlock) blockDefs.push(curBlock);
                curBlock = { pc: ins.pc, instrs: [] };
            }
            curBlock.instrs.push(ins);
            if (TERMINATORS.has(ins.name)) {
                blockDefs.push(curBlock);
                curBlock = null;
            }
        }
        if (curBlock) blockDefs.push(curBlock);
        const blocksByPc = new Map();
        for (const block of blockDefs) {
            const stmts = [];
            const term = emitBlock(block.instrs, stmts);
            blocksByPc.set(block.pc, { pc: block.pc, stmts, term });
        }
        const entryPc = activeInstrs[0] ? activeInstrs[0].pc : 1;
        threadEmptyJumps(blocksByPc);
        pruneUnreachable(blocksByPc, entryPc);
        mergeLinearChains(blocksByPc, entryPc);
        const blockCount = new Map();
        for (const b of blocksByPc.values()) {
            const seen = new Set();
            for (const s of b.stmts) for (const r of s.match(/f\d+_r\d+/g) || []) seen.add(r);
            for (const r of seen) blockCount.set(r, (blockCount.get(r) || 0) + 1);
        }
        const localRegs = new Set();
        for (const [r, n] of blockCount) if (n === 1) localRegs.add(r);
        for (const b of blocksByPc.values()) b.stmts = peephole(b.stmts, localRegs);
        return blocksByPc;
    }
    function emitBlock(blockInstrs, stmts) {
        let term = null;
        let lastMultret = null;
        for (let i = 0; i < blockInstrs.length; i++) {
            const ins = blockInstrs[i];
            const isLast = i === blockInstrs.length - 1;
            const next = ins.pc + 1;
            let thisMultret = null;
            let mergedReturn = false;
            const emitCall = (retBase, calleeExpr, argBase, nargs, nret) => {
                const { args, consumed } = buildCallArgs(argBase, nargs, lastMultret, stmts);
                if (consumed) lastMultret.stmtsRef.pop();
                const callExpr = `${calleeExpr}(${args})`;
                if (nret < 0) {
                    stmts.push(`${regName(retBase)} = ${callExpr}`);
                    return { baseReg: retBase, callExpr, stmtsRef: stmts, nextPc: next };
                } else if (nret === 0) {
                    stmts.push(callExpr);
                } else {
                    const targets = [];
                    for (let k = 0; k < nret; k++) targets.push(regName(retBase + k));
                    stmts.push(`${targets.join(", ")} = ${callExpr}`);
                }
                return null;
            };
            switch (ins.name) {
                case "NOP":
                    break;
                case "MOVE":
                    emitAssign(stmts, regName(ins.a), regName(ins.b));
                    break;
                case "LOADK":
                    stmts.push(`${regName(ins.a)} = ${resolveConst(ins.bx)}`);
                    break;
                case "LOADBOOL":
                    stmts.push(`${regName(ins.a)} = ${ins.b !== 0 ? "true" : "false"}`);
                    term = { kind: "jump", target: ins.c !== 0 ? next + 1 : next };
                    break;
                case "LOADNIL":
                    for (let k = ins.a; k <= ins.b; k++) stmts.push(`${regName(k)} = nil`);
                    break;
                case "GETGLOBAL":
                    stmts.push(`${regName(ins.a)} = ${globalExpr(resolveConst(ins.bx))}`);
                    break;
                case "SETGLOBAL":
                    stmts.push(`${globalExpr(resolveConst(ins.bx))} = ${regName(ins.a)}`);
                    break;
                case "GETUPVAL":
                    stmts.push(`${regName(ins.a)} = ${upvalNames[ins.b]}`);
                    break;
                case "SETUPVAL":
                    stmts.push(`${upvalNames[ins.b]} = ${regName(ins.a)}`);
                    break;
                case "GETTABLE":
                    stmts.push(`${regName(ins.a)} = ${indexExpr(regName(ins.b), resolveRK(ins.c))}`);
                    break;
                case "SETTABLE":
                    stmts.push(`${indexExpr(regName(ins.a), resolveRK(ins.b))} = ${resolveRK(ins.c)}`);
                    break;
                case "LOADKSETTABLE": {
                    const val = resolveConst(ins.c);
                    stmts.push(`${regName(ins.d)} = ${val}`);
                    stmts.push(`${indexExpr(regName(ins.a), resolveRK(ins.b))} = ${val}`);
                    break;
                }
                case "NEWTABLE":
                    stmts.push(`${regName(ins.a)} = {}`);
                    break;
                case "SELF":
                    emitAssign(stmts, regName(ins.a + 1), regName(ins.b));
                    stmts.push(`${regName(ins.a)} = ${regName(ins.b)}[${resolveRK(ins.c)}]`);
                    break;
                case "ADD": stmts.push(`${regName(ins.a)} = ${resolveRK(ins.b)} + ${resolveRK(ins.c)}`); break;
                case "SUB": stmts.push(`${regName(ins.a)} = ${resolveRK(ins.b)} - ${resolveRK(ins.c)}`); break;
                case "MUL": stmts.push(`${regName(ins.a)} = ${resolveRK(ins.b)} * ${resolveRK(ins.c)}`); break;
                case "DIV": stmts.push(`${regName(ins.a)} = ${resolveRK(ins.b)} / ${resolveRK(ins.c)}`); break;
                case "MOD": stmts.push(`${regName(ins.a)} = ${resolveRK(ins.b)} % ${resolveRK(ins.c)}`); break;
                case "POW": stmts.push(`${regName(ins.a)} = ${resolveRK(ins.b)} ^ ${resolveRK(ins.c)}`); break;
                case "UNM": stmts.push(`${regName(ins.a)} = -${regName(ins.b)}`); break;
                case "NOT": stmts.push(`${regName(ins.a)} = not ${regName(ins.b)}`); break;
                case "LEN": stmts.push(`${regName(ins.a)} = #${regName(ins.b)}`); break;
                case "CONCAT": {
                    const parts = [];
                    for (let k = ins.b; k <= ins.c; k++) parts.push(regName(k));
                    stmts.push(`${regName(ins.a)} = ${parts.join(" .. ")}`);
                    break;
                }
                case "CLOSURE": {
                    const child = proto.children[ins.b];
                    const caps = upvalCaptures.get(ins.pc) || [];
                    const childUpvalNames = caps.map((cap) => (cap.fromLocal ? regName(cap.index) : upvalNames[cap.index]));
                    const childSrc = liftProto(child, childUpvalNames);
                    stmts.push(`${regName(ins.a)} = ${childSrc}`);
                    break;
                }
                case "CLOSE":
                    break;
                case "VARARG": {
                    const cnt = ins.b - 1;
                    if (cnt < 0) {
                        stmts.push(`${regName(ins.a)} = ...`);
                    } else {
                        const targets = [];
                        for (let k = 0; k < cnt; k++) targets.push(regName(ins.a + k));
                        if (targets.length) stmts.push(`${targets.join(", ")} = ...`);
                    }
                    break;
                }
                case "CALL":
                    thisMultret = emitCall(ins.a, regName(ins.a), ins.a + 1, ins.b - 1, ins.c - 1);
                    break;
                case "SELFCALL": {
                    const nargs = Math.floor(ins.d / 256) - 1;
                    const nret = (ins.d % 256) - 1;
                    const km = resolveRK(ins.c).match(/^"([A-Za-z_][A-Za-z0-9_]*)"$/);
                    if (nargs >= 1 && km && !LUA_KEYWORDS.has(km[1])) {
                        const sugarCount = nargs - 1;
                        const { args, consumed } = buildCallArgs(ins.a + 2, sugarCount === 0 && nargs < 0 ? -1 : sugarCount, lastMultret, stmts);
                        if (consumed) lastMultret.stmtsRef.pop();
                        const callExpr = `${regName(ins.b)}:${km[1]}(${args})`;
                        if (nret < 0) { stmts.push(`${regName(ins.a)} = ${callExpr}`); thisMultret = { baseReg: ins.a, callExpr, stmtsRef: stmts, nextPc: next }; }
                        else if (nret === 0) stmts.push(callExpr);
                        else { const t = []; for (let k = 0; k < nret; k++) t.push(regName(ins.a + k)); stmts.push(`${t.join(", ")} = ${callExpr}`); }
                    } else {
                        emitAssign(stmts, regName(ins.a + 1), regName(ins.b));
                        stmts.push(`${regName(ins.a)} = ${regName(ins.b)}[${resolveRK(ins.c)}]`);
                        thisMultret = emitCall(ins.a, regName(ins.a), ins.a + 1, nargs, nret);
                    }
                    break;
                }
                case "GETTABLECALL": {
                    const nargs = Math.floor(ins.d / 256) - 1;
                    const nret = (ins.d % 256) - 1;
                    const callee = indexExpr(regName(ins.b), resolveRK(ins.c));
                    thisMultret = emitCall(ins.a, callee, ins.a + 1, nargs, nret);
                    break;
                }
                case "TAILCALL": {
                    const nargs = ins.b - 1;
                    const { args } = buildCallArgs(ins.a + 1, nargs, lastMultret, stmts);
                    stmts.push(`return ${regName(ins.a)}(${args})`);
                    term = { kind: "return" };
                    break;
                }
                case "RETURN": {
                    const cnt = ins.b - 1;
                    if (cnt < 0) {
                        if (lastMultret && lastMultret.baseReg === ins.a && lastMultret.nextPc === ins.pc && !jumpTargets.has(ins.pc)) {
                            lastMultret.stmtsRef.pop();
                            lastMultret.stmtsRef.push(`return ${lastMultret.callExpr}`);
                            mergedReturn = true;
                        } else {
                            stmts.push(`return ${regName(ins.a)}`);
                        }
                    } else if (cnt === 0) {
                        stmts.push(`return`);
                    } else {
                        const vals = [];
                        for (let k = 0; k < cnt; k++) vals.push(regName(ins.a + k));
                        stmts.push(`return ${vals.join(", ")}`);
                    }
                    term = { kind: "return" };
                    break;
                }
                case "JMP":
                    term = { kind: "jump", target: next + ins.sbx };
                    break;
                case "EQ": case "LT": case "LE": {
                    const op = ins.name === "EQ" ? ["==", "~="] : ins.name === "LT" ? ["<", ">="] : ["<=", ">"];
                    const cond = ins.a !== 0
                        ? `${resolveRK(ins.b)} ${op[0]} ${resolveRK(ins.c)}`
                        : `${resolveRK(ins.b)} ${op[1]} ${resolveRK(ins.c)}`;
                    term = { kind: "cond", cond, then: next, else: next + 1 };
                    break;
                }
                case "EQJMP": case "LTJMP": case "LEJMP": {
                    const op = ins.name === "EQJMP" ? ["==", "~="] : ins.name === "LTJMP" ? ["<", ">="] : ["<=", ">"];
                    const cond = ins.a !== 0
                        ? `${resolveRK(ins.b)} ${op[0]} ${resolveRK(ins.c)}`
                        : `${resolveRK(ins.b)} ${op[1]} ${resolveRK(ins.c)}`;
                    term = { kind: "cond", cond, then: next + ins.sbx, else: next };
                    break;
                }
                case "TEST": {
                    const cond = ins.c !== 0 ? regName(ins.a) : `not ${regName(ins.a)}`;
                    term = { kind: "cond", cond, then: next, else: next + 1 };
                    break;
                }
                case "TESTJMP": {
                    const cond = ins.c !== 0 ? regName(ins.a) : `not ${regName(ins.a)}`;
                    term = { kind: "cond", cond, then: next + ins.sbx, else: next };
                    break;
                }
                case "TESTSET": {
                    emitAssign(stmts, regName(ins.a), regName(ins.b));
                    const cond = ins.c !== 0 ? regName(ins.b) : `not ${regName(ins.b)}`;
                    term = { kind: "cond", cond, then: next, else: next + 1 };
                    break;
                }
                case "TESTSETJMP": {
                    emitAssign(stmts, regName(ins.a), regName(ins.b));
                    const cond = ins.c !== 0 ? regName(ins.b) : `not ${regName(ins.b)}`;
                    term = { kind: "cond", cond, then: next + ins.sbx, else: next };
                    break;
                }
                case "FORPREP":
                    stmts.push(`${regName(ins.a)} = ${regName(ins.a)} - ${regName(ins.a + 2)}`);
                    term = { kind: "jump", target: next + ins.sbx };
                    break;
                case "FORLOOP": {
                    stmts.push(`${regName(ins.a)} = ${regName(ins.a)} + ${regName(ins.a + 2)}`);
                    stmts.push(`${regName(ins.a + 3)} = ${regName(ins.a)}`);
                    const step = regName(ins.a + 2), idx = regName(ins.a), limit = regName(ins.a + 1);
                    const cond = `(${step} > 0 and ${idx} <= ${limit}) or (${step} <= 0 and ${idx} >= ${limit})`;
                    term = { kind: "cond", cond, then: next + ins.sbx, else: next };
                    break;
                }
                case "TFORLOOP": {
                    const nres = ins.c;
                    stmts.push(`local __tf${ins.pc} = { ${regName(ins.a)}(${regName(ins.a + 1)}, ${regName(ins.a + 2)}) }`);
                    for (let k = 1; k <= nres; k++) stmts.push(`${regName(ins.a + 2 + k)} = __tf${ins.pc}[${k}]`);
                    stmts.push(`${regName(ins.a + 2)} = __tf${ins.pc}[1]`);
                    term = { kind: "cond", cond: `__tf${ins.pc}[1] ~= nil`, then: next, else: next + 1 };
                    break;
                }
                case "SETLIST": {
                    const t = regName(ins.a);
                    const base = (ins.c - 1) * 50;
                    let cnt = ins.b;
                    if (cnt !== 0) {
                        for (let k = 1; k <= cnt; k++) stmts.push(`${t}[${base + k}] = ${regName(ins.a + k)}`);
                    } else if (lastMultret && lastMultret.baseReg === ins.a + 1 && lastMultret.nextPc === ins.pc) {
                        lastMultret.stmtsRef.pop();
                        stmts.push(`do local __vals = { ${lastMultret.callExpr} } for __i = 1, #__vals do ${t}[${base}+__i] = __vals[__i] end end`);
                    }
                    break;
                }
                default:
                    throw new Error(`unhandled opcode ${ins.name} at pc=${ins.pc}`);
            }
            if (mergedReturn) { lastMultret = null; continue; }
            lastMultret = thisMultret;
            if (isLast && !term) term = { kind: "jump", target: next };
        }
        return term;
    }
    const blocksByPc = liftBody();
    let bodyLines;
    const entryPc = activeInstrs[0] ? activeInstrs[0].pc : 1;
    try {
        bodyLines = renderStructured(blocksByPc, entryPc);
    } catch (err) {
        if (process.env.PHOENIX_DEBUG) console.error(`structuring failed for f${funcId}, falling back to dispatch loop:`, err.message);
        bodyLines = renderFlatDispatch(blocksByPc, entryPc, funcId);
    }
    const paramNames = [];
    for (let k = 0; k < proto.numparams; k++) paramNames.push(`p${funcId}_${k}`);
    const paramList = proto.isVararg ? [...paramNames, "..."] : paramNames;
    const regDecls = [];
    for (let k = 0; k < proto.maxstack; k++) regDecls.push(regName(k));
    const body = [];
    if (regDecls.length > 0) {
        if (proto.numparams > 0) {
            const rhs = paramNames.slice();
            while (rhs.length < regDecls.length) rhs.push("nil");
            body.push(`local ${regDecls.join(", ")} = ${rhs.join(", ")}`);
        } else {
            body.push(`local ${regDecls.join(", ")}`);
        }
    }
    for (const l of bodyLines) body.push(l);
    return `function(${paramList.join(", ")})\n${body.join("\n")}\nend`;
}
function getSuccessors(term) {
    if (!term || term.kind === "return") return [];
    if (term.kind === "jump") return [term.target];
    if (term.kind === "cond") return [term.then, term.else];
    return [];
}
function threadEmptyJumps(blocksByPc) {
    const isEmptyJump = (pc) => {
        const b = blocksByPc.get(pc);
        return b && b.stmts.length === 0 && b.term.kind === "jump";
    };
    const resolve = (pc) => {
        const seen = new Set();
        while (isEmptyJump(pc) && !seen.has(pc)) {
            seen.add(pc);
            pc = blocksByPc.get(pc).term.target;
        }
        return pc;
    };
    for (const b of blocksByPc.values()) {
        if (b.term.kind === "jump") b.term = { kind: "jump", target: resolve(b.term.target) };
        else if (b.term.kind === "cond") b.term = { ...b.term, then: resolve(b.term.then), else: resolve(b.term.else) };
    }
}
function pruneUnreachable(blocksByPc, entryPc) {
    const reachable = new Set();
    const stack = [entryPc];
    while (stack.length) {
        const pc = stack.pop();
        if (reachable.has(pc) || !blocksByPc.has(pc)) continue;
        reachable.add(pc);
        for (const s of getSuccessors(blocksByPc.get(pc).term)) stack.push(s);
    }
    for (const pc of [...blocksByPc.keys()]) if (!reachable.has(pc)) blocksByPc.delete(pc);
}
function mergeLinearChains(blocksByPc, entryPc) {
    let changed = true;
    while (changed) {
        changed = false;
        const predCount = new Map();
        for (const pc of blocksByPc.keys()) predCount.set(pc, 0);
        for (const b of blocksByPc.values()) {
            for (const s of getSuccessors(b.term)) {
                if (predCount.has(s)) predCount.set(s, predCount.get(s) + 1);
            }
        }
        for (const [pc, b] of blocksByPc) {
            if (b.term.kind !== "jump") continue;
            const target = b.term.target;
            if (target === pc || target === entryPc || !blocksByPc.has(target)) continue;
            if (predCount.get(target) !== 1) continue;
            const t = blocksByPc.get(target);
            b.stmts.push(...t.stmts);
            b.term = t.term;
            blocksByPc.delete(target);
            changed = true;
        }
    }
}
function renderFlatDispatch(blocksByPc, entryPc, funcId) {
    const pcVar = `pc${funcId}`;
    const lines = [];
    lines.push(`local ${pcVar} = ${entryPc}`);
    lines.push(`while true do`);
    const pcs = [...blocksByPc.keys()].sort((a, b) => a - b);
    pcs.forEach((pc, idx) => {
        const b = blocksByPc.get(pc);
        lines.push(`${idx === 0 ? "if" : "elseif"} ${pcVar} == ${pc} then`);
        for (const s of b.stmts) lines.push(s);
        const term = b.term;
        if (term.kind === "jump") lines.push(`${pcVar} = ${term.target}`);
        else if (term.kind === "cond") lines.push(`if ${term.cond} then ${pcVar} = ${term.then} else ${pcVar} = ${term.else} end`);
    });
    lines.push(`else error("bad pc: " .. tostring(${pcVar}))`);
    lines.push(`end`);
    lines.push(`end`);
    return lines;
}
const INVERSE_CMP = { "==": "~=", "~=": "==", "<": ">=", "<=": ">", ">": "<=", ">=": "<" };
function negate(cond) {
    if (cond.startsWith("not ") && !cond.slice(4).includes(" ")) return cond.slice(4);
    const m = cond.match(/^(\S+) (==|~=|<|<=|>|>=) (\S+)$/);
    if (m) return `${m[1]} ${INVERSE_CMP[m[2]]} ${m[3]}`;
    return `not (${cond})`;
}
function pushIfElse(lines, cond, thenLines, elseLines) {
    if (thenLines.length === 0 && elseLines.length === 0) return;
    if (elseLines.length === 0) {
        lines.push(`if ${cond} then`);
        for (const l of thenLines) lines.push("    " + l);
        lines.push(`end`);
    } else if (thenLines.length === 0) {
        lines.push(`if ${negate(cond)} then`);
        for (const l of elseLines) lines.push("    " + l);
        lines.push(`end`);
    } else {
        lines.push(`if ${cond} then`);
        for (const l of thenLines) lines.push("    " + l);
        lines.push(`else`);
        for (const l of elseLines) lines.push("    " + l);
        lines.push(`end`);
    }
}
function renderStructured(blocksByPc, entryPc) {
    pruneUnreachable(blocksByPc, entryPc);
    const pcs = [...blocksByPc.keys()];
    const preds = new Map(pcs.map((pc) => [pc, []]));
    for (const pc of pcs) {
        for (const s of getSuccessors(blocksByPc.get(pc).term)) {
            if (preds.has(s)) preds.get(s).push(pc);
        }
    }
    const dom = new Map();
    for (const pc of pcs) dom.set(pc, new Set(pcs));
    dom.set(entryPc, new Set([entryPc]));
    let changed = true;
    while (changed) {
        changed = false;
        for (const pc of pcs) {
            if (pc === entryPc) continue;
            const ps = preds.get(pc).filter((p) => dom.has(p));
            if (ps.length === 0) continue;
            let next = null;
            for (const p of ps) {
                next = next === null ? new Set(dom.get(p)) : new Set([...next].filter((x) => dom.get(p).has(x)));
            }
            next.add(pc);
            const cur = dom.get(pc);
            if (next.size !== cur.size || [...next].some((x) => !cur.has(x))) {
                dom.set(pc, next);
                changed = true;
            }
        }
    }
    const loopHeaders = new Map();
    for (const pc of pcs) {
        for (const s of getSuccessors(blocksByPc.get(pc).term)) {
            if (dom.has(s) && dom.get(pc).has(s)) {
                const bodySet = loopHeaders.get(s) || new Set([s]);
                bodySet.add(pc);
                const worklist = [pc];
                while (worklist.length) {
                    const n = worklist.pop();
                    for (const p of preds.get(n) || []) {
                        if (!bodySet.has(p)) { bodySet.add(p); worklist.push(p); }
                    }
                }
                loopHeaders.set(s, bodySet);
            }
        }
    }
    const loopExit = new Map();
    for (const [header, bodySet] of loopHeaders) {
        const exits = new Set();
        for (const bpc of bodySet) {
            for (const s of getSuccessors(blocksByPc.get(bpc).term)) {
                if (!bodySet.has(s)) exits.add(s);
            }
        }
        if (exits.size > 1) throw new Error("loop with ambiguous exit");
        loopExit.set(header, exits.size === 0 ? null : [...exits][0]);
    }
    const EXIT = -1;
    const succOf = (pc) => {
        const b = blocksByPc.get(pc);
        if (!b || b.term.kind === "return") return [EXIT];
        return getSuccessors(b.term);
    };
    const pdom = new Map();
    pdom.set(EXIT, new Set([EXIT]));
    for (const pc of pcs) pdom.set(pc, new Set([EXIT, ...pcs]));
    {
        let changed = true;
        while (changed) {
            changed = false;
            for (const pc of pcs) {
                const succs = succOf(pc).filter((s) => pdom.has(s));
                let next = null;
                for (const s of succs) {
                    next = next === null ? new Set(pdom.get(s)) : new Set([...next].filter((x) => pdom.get(s).has(x)));
                }
                if (next === null) next = new Set();
                next.add(pc);
                const cur = pdom.get(pc);
                if (next.size !== cur.size || [...next].some((x) => !cur.has(x))) {
                    pdom.set(pc, next);
                    changed = true;
                }
            }
        }
    }
    const ipdom = (pc) => {
        let best = null;
        for (const c of pdom.get(pc)) {
            if (c === pc) continue;
            if (best === null || pdom.get(c).size > pdom.get(best).size) best = c;
        }
        return best;
    };
    const MAX_STEPS = 200000;
    let steps = 0;
    function edgeKind(target, loopStack) {
        for (let i = loopStack.length - 1; i >= 0; i--) {
            if (target === loopStack[i].exit) {
                if (i !== loopStack.length - 1) throw new Error("break escapes loop nesting");
                return "break";
            }
            if (target === loopStack[i].header) {
                if (i !== loopStack.length - 1) throw new Error("continue escapes loop nesting");
                return "continue";
            }
        }
        return "goto";
    }
    function render(startPc, stopPc, loopStack, entryHeader) {
        const lines = [];
        let pc = startPc;
        let first = true;
        while (true) {
            if (++steps > MAX_STEPS) throw new Error("structuring exceeded step budget");
            if (pc == null || pc === stopPc) return lines;
            const top = loopStack[loopStack.length - 1];
            if (top) {
                if (pc === top.exit) { lines.push("break"); return lines; }
                if (pc === top.header && !(first && entryHeader === pc)) return lines;
            }
            for (let i = 0; i < loopStack.length - 1; i++) {
                if (pc === loopStack[i].header || pc === loopStack[i].exit) throw new Error("branch escapes loop nesting");
            }
            first = false;
            const isCurrentHeader = top && top.header === pc && entryHeader === pc;
            if (loopHeaders.has(pc) && !isCurrentHeader) {
                const exit = loopExit.get(pc);
                const newStack = [...loopStack, { header: pc, exit }];
                const bodyLines = render(pc, undefined, newStack, pc);
                lines.push(`while true do`);
                for (const l of bodyLines) lines.push("    " + l);
                lines.push(`end`);
                if (exit == null) return lines;
                pc = exit;
                continue;
            }
            const b = blocksByPc.get(pc);
            if (!b) throw new Error(`missing block for pc ${pc}`);
            for (const s of b.stmts) lines.push(s);
            if (b.term.kind === "return") return lines;
            if (b.term.kind === "jump") { pc = b.term.target; continue; }
            if (b.term.kind === "cond") {
                const thenEdge = edgeKind(b.term.then, loopStack);
                const elseEdge = edgeKind(b.term.else, loopStack);
                if (elseEdge === "break" && thenEdge === "goto") {
                    lines.push(`if ${negate(b.term.cond)} then break end`);
                    pc = b.term.then;
                    continue;
                }
                if (thenEdge === "break" && elseEdge === "goto") {
                    lines.push(`if ${b.term.cond} then break end`);
                    pc = b.term.else;
                    continue;
                }
                let merge = ipdom(pc);
                if (merge === EXIT) merge = null;
                const noMerge = merge === null;
                const branchStop = noMerge ? stopPc : merge;
                const thenLines = renderBranch(b.term.then, branchStop, loopStack, merge);
                const elseLines = renderBranch(b.term.else, branchStop, loopStack, merge);
                pushIfElse(lines, b.term.cond, thenLines, elseLines);
                if (noMerge) return lines;
                pc = merge;
                continue;
            }
            throw new Error("unknown terminator kind");
        }
    }
    function renderBranch(target, stopPc, loopStack, merge) {
        if (target === merge) return [];
        const kind = edgeKind(target, loopStack);
        if (kind === "break") return ["break"];
        if (kind === "continue") return [];
        return render(target, stopPc, loopStack);
    }
    return render(entryPc, null, [], null);
}
function liftRoot(dump, loaderSrc) {
    funcCounter = 0;
    envTableUsed = false;
    const opcodeTable = classifyOpcodes(loaderSrc);
    vmContext = { opcodeTable };
    const src = liftProto(dump, []);
    const envDecl = envTableUsed ? `local ${GLOBAL_ENV_NAME} = (type(getfenv) == "function" and getfenv(0)) or _G\n` : "";
    return `${envDecl}return (${src})(...)`;
}
module.exports = { liftRoot, decodeInstructions };
