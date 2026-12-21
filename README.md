# FishTank

FishTank is a project creating a small (ideally, life-like?) aquarium in a room,
and rendering it within the Godot engine, without the use of any pre-existing
textures or meshes. It is built upon `godot-rust`, which allows for Rust
scripting (instead of `GDScript`).

All materials are created via use of shaders; All meshes are created through
Rust scripting. This approach leads to a fairly liberal use of constants;
Wherever required, I've opted to use encode things as 'inches' (or unitless
measures).

# License TL;DR

This project is distributed under the MIT license. This is a paraphrasing of a
[short summary](https://tldrlegal.com/license/mit-license).

This license is a short, permissive software license. Basically, you can do
whatever you want with this software, as long as you include the original
copyright and license notice in any copy of this software/source.

## What you CAN do:

- You may commercially use this project in any way, and profit off it or the
  code included in any way;
- You may modify or make changes to this project in any way;
- You may distribute this project, the compiled code, or its source in any way;
- You may incorporate this work into something that has a more restrictive
  license in any way;
- And you may use the work for private use.

## What you CANNOT do:

- You may not hold me (the author) liable for anything that happens to this code
  as well as anything that this code accomplishes. The work is provided as-is.

## What you MUST do:

- You must include the copyright notice in all copies or substantial uses of the
  work;
- You must include the license notice in all copies or substantial uses of the
  work.

If you're feeling generous, give credit to me somewhere in your projects.
