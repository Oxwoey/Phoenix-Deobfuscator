# Phoenix Deobfuscator

A deobfuscator for Roblox scripts protected by **Phoenix Skid** (`phoenixdevelopment.xyz`).

## Requirements

- [Node.js](https://nodejs.org/) 18+
- [`lune`](https://github.com/lune-org/lune)

## Usage

```
node main.js input.lua out.lua
```

## Known limitations

- Opcode matching is based on the samples seen so far. A new fused instruction or
  opcode shape throws with the offending handler body, making it straightforward to
  add a rule to `src/vmscheme.js`.

## Credits

Built by **hooktable**
Telegram: @hooktable · Discord: crysorune
