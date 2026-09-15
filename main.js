// telegram @hooktable
const fs = require("fs");
const path = require("path");
const { dumpVm } = require("./src/vmdump");
const { liftRoot } = require("./src/lift");
const beautify = require("./src/mods/beautifier");
const luaparse = require("./src/mods/luaparse");
function deobfuscate(inputPath, outputPath) {
    const loaderSrc = fs.readFileSync(inputPath, "latin1");
    console.log("[1/3] extracting VM prototypes/constants/bytecode via lune...");
    const dump = dumpVm(loaderSrc);
    console.log("[2/3] lifting bytecode to Lua source...");
    const rawLua = liftRoot(dump, loaderSrc);
    console.log("[3/3] formatting output...");
    let finalLua = rawLua;
    try {
        luaparse.parse(rawLua);
        finalLua = beautify(rawLua, { solveMath: false });
    } catch (err) {
        console.warn("formatting step failed, writing unformatted output:", err.message);
    }
    fs.writeFileSync(outputPath, finalLua);
    console.log(`done -> ${outputPath}`);
}
if (require.main === module) {
    const inputPath = process.argv[2] || path.join(__dirname, "input.lua");
    const outputPath = process.argv[3] || path.join(__dirname, "out.lua");
    deobfuscate(inputPath, outputPath);
}
module.exports = { deobfuscate };
