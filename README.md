# Phoenix Deobfuscator

A deobfuscator for Roblox scripts protected by **Phoenix Skid** (`phoenixdevelopment.xyz`).

## Requirements

- [Node.js](https://nodejs.org/) 18+
- [`lune`](https://github.com/lune-org/lune)
<<<<<<< HEAD
=======

  Install it with [aftman](https://github.com/LPGhatguy/aftman) or [rokit](https://github.com/rojo-rbx/rokit):

  ```
  aftman add lune-org/lune
  ```
>>>>>>> 636a87ef1ce67a8ef7a7d8baf942b2428ceb68aa

## Usage

```
node main.js input.lua out.lua
```

## Known limitations

<<<<<<< HEAD
- Opcode matching is based on the samples seen so far. A new fused instruction or
  opcode shape throws with the offending handler body, making it straightforward to
  add a rule to `src/vmscheme.js`.
=======
* Closures created inside loops don't currently capture loop variables correctly on each iteration because the VM's `CLOSE` opcode is still a no-op. This only shows up in the specific case where a loop creates multiple closures and each one is supposed to keep its own copy of the loop variable.

* The opcode patterns in `src/vmscheme.js` were based on three real samples. They all use basically the same operations, but the opcode numbers and layout are different. There are also a few fused instructions that combine two or three operations into one, like two `MOVE`s in a row or `GETGLOBAL + GETTABLE + CALL`.The fused instructions aren't always the same between scripts either. It looks like the VM generates its opcode handlers per script and strips out unused ones. So if a future Luavex build introduces a different fused instruction or a completely new operation, it won't just produce garbage silently. It'll throw an error showing the opcode number and the exact instruction body, which makes it pretty straightforward to add the new case to `buildMatchers()`.

## Credits

Built by **hooktable**
Telegram: @hooktable · Discord: crysorune
>>>>>>> 636a87ef1ce67a8ef7a7d8baf942b2428ceb68aa
