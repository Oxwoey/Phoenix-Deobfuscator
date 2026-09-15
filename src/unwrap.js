function evalArith(expr) {
    const s = expr.replace(/\s+/g, "");
    let i = 0;

    function peek() { return s[i]; }
    function parseNum() {
        const start = i;
        while (i < s.length && /[0-9]/.test(s[i])) i++;
        return parseInt(s.slice(start, i), 10);
    }
    function parseFactor() {
        if (peek() === "(") { i++; const v = parseExpr(); i++; return v; }
        if (peek() === "-") { i++; return -parseFactor(); }
        return parseNum();
    }
    function parseTerm() {
        let v = parseFactor();
        while (peek() === "*" || peek() === "/") {
            const op = s[i++];
            const rhs = parseFactor();
            v = op === "*" ? v * rhs : Math.trunc(v / rhs);
        }
        return v;
    }
    function parseExpr() {
        let v = parseTerm();
        while (peek() === "+" || peek() === "-") {
            const op = s[i++];
            const rhs = parseTerm();
            v = op === "+" ? v + rhs : v - rhs;
        }
        return v;
    }

    return parseExpr();
}

function findArrayLiteral(src, name) {
    const re = new RegExp("local\\s+" + name + "\\s*=\\s*\\{([^}]*)\\}");
    const m = src.match(re);
    if (!m) throw new Error("array literal not found: " + name);

    const body = m[1];
    const parts = [];
    let depth = 0, cur = "";
    for (const ch of body) {
        if (ch === "(") depth++;
        if (ch === ")") depth--;
        if (ch === "," && depth === 0) { parts.push(cur); cur = ""; }
        else cur += ch;
    }
    if (cur.trim()) parts.push(cur);

    return parts.map(p => evalArith(p.trim().replace(/^\(|\)$/g, "")));
}

function findConcatOrder(src, name) {
    const pattern =
        "local\\s+" + name + "\\s*=\\s*\\{\\}local\\s+(\\w+)\\s*=\\s*0\\s*" +
        "((?:for\\s+(\\w+)\\s*=\\s*1\\s*,\\s*#(\\w+)\\s+do\\s+\\1=\\1\\+1\\s+" +
        name + "\\[\\1\\]=\\4\\[\\3\\]end\\s*)+)";
    const m = src.match(new RegExp(pattern));
    if (!m) throw new Error("concat loop not found for: " + name);

    const block = m[2];
    return [...block.matchAll(/#(\w+)\s+do/g)].map(x => x[1]);
}

function buildAscii85Regex() {
    const parts = [
        "local\\s+function\\s+(?<fn>\\w+)\\((?<param>\\w+)\\)",
        "\\k<param>=(?<gsub>\\w+)\\(\\k<param>,\"\\[%s\\]\",\"\"\\)",
        "local\\s+(?<pad>\\w+)=(?<charfn>\\w+)\\(33\\):rep\\(5\\)",
        "\\k<param>=\\k<gsub>\\(\\k<param>,\"z\",\\k<pad>\\)",
        "local\\s+(?<out>\\w+)=\\{\\}",
        "for\\s+(?<i>\\w+)=1,#\\k<param>,5\\s+do\\s+",
        "local\\s+(?<d>\\w+),(?<e>\\w+),(?<f>\\w+),(?<g>\\w+),(?<h>\\w+)=(?<bytefn>\\w+)\\(\\k<param>,\\k<i>,\\k<i>\\+4\\)",
        "local\\s+(?<v>\\w+)=\\(\\k<d>-33\\)\\*52200625\\+\\(\\k<e>-33\\)\\*614125\\+\\(\\k<f>-33\\)\\*7225\\+\\(\\k<g>-33\\)\\*85\\+\\(\\k<h>-33\\)",
        "\\k<out>\\[#\\k<out>\\+1\\]=(?<packfn>\\w+)\\(\">I4\",\\k<v>\\)",
        "end\\s+",
        "return\\s+(?<subfn>\\w+)\\((?<concatfn>\\w+)\\(\\k<out>\\),1,(?<len>\\d+)\\)",
        "end"
    ].join("");
    return new RegExp(parts);
}

function ascii85Decode(str, len) {
    const s = str.replace(/\s/g, "").split("z").join("!!!!!");
    const buf = Buffer.alloc(Math.ceil(s.length / 5) * 4);
    let off = 0;
    for (let i = 0; i < s.length; i += 5) {
        const d = s.charCodeAt(i), e = s.charCodeAt(i + 1), f = s.charCodeAt(i + 2),
            g = s.charCodeAt(i + 3), h = s.charCodeAt(i + 4);
        const v = (d - 33) * 52200625 + (e - 33) * 614125 + (f - 33) * 7225 + (g - 33) * 85 + (h - 33);
        buf.writeUInt32BE(v >>> 0, off);
        off += 4;
    }
    return buf.subarray(0, len);
}

function substitutionDecode(buf, sbox, keyArr) {
    const out = Buffer.alloc(buf.length);
    let prev = 0;
    for (let i = 0; i < buf.length; i++) {
        const enc = buf[i];
        const sub = enc ^ keyArr[i % keyArr.length] ^ prev;
        out[i] = sbox[sub];
        prev = enc;
    }
    return out;
}

function unwrap(src) {
    const sboxLoopRe = /local\s+(\w+)\s*=\s*\{\}for\s+(\w+)\s*=\s*1\s*,\s*256\s+do\s+\1\[\2\]=(\w+)\((\w+)\[\2\],(\([^()]*\)|\w+)\)end/;
    const sboxLoopM = src.match(sboxLoopRe);
    if (!sboxLoopM) throw new Error("could not locate sbox-build loop; input doesn't look like Luavex 1.3 output");
    const [, , , , sboxSrcArr, sboxConstExpr] = sboxLoopM;
    const sboxConst = evalArith(sboxConstExpr);

    const keyLoopRe = /local\s+(\w+)\s*=\s*#(\w+)\s*local\s+(\w+)\s*=\s*\{\}for\s+(\w+)\s*=\s*1\s*,\s*\1\s+do\s+\3\[\4\]=(\w+)\(\2\[\4\],(\([^()]*\)|\w+)\)end/;
    const keyLoopM = src.match(keyLoopRe);
    if (!keyLoopM) throw new Error("could not locate key-stream build loop");
    const [, , keySrcArr, , , , keyConstExpr] = keyLoopM;
    const keyConst = evalArith(keyConstExpr);

    const sbox = findConcatOrder(src, sboxSrcArr).flatMap(n => findArrayLiteral(src, n)).map(v => v ^ sboxConst);
    const keyArr = findConcatOrder(src, keySrcArr).flatMap(n => findArrayLiteral(src, n)).map(v => v ^ keyConst);

    if (sbox.length !== 256) throw new Error(`sbox has ${sbox.length} entries, expected 256`);

    const ascii85M = src.match(buildAscii85Regex());
    if (!ascii85M) throw new Error("could not locate the base85 decoder function");
    const ascii85Fn = ascii85M.groups.fn;
    const truncLen = parseInt(ascii85M.groups.len, 10);

    const blobRe = new RegExp(ascii85Fn.replace(/[.*+?^${}()|[\]\\]/g, "\\$&") + "\\(\\[(=*)\\[([\\s\\S]*?)\\]\\1\\]\\)");
    const blobM = src.match(blobRe);
    if (!blobM) throw new Error("could not locate the encoded payload string");

    const raw = ascii85Decode(blobM[2], truncLen);
    return substitutionDecode(raw, sbox, keyArr);
}

module.exports = { unwrap };
