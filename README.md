# Cao Atrevido — Minecraft Data Pack

A Minecraft data pack by Cao_Atrevido: a "Cao Atrevido World Expansion" with
custom dimensions, biomes, functions, advancements, loot tables and worldgen
content under the `caoatrevido` namespace.

> **Work in progress.** This pack is not finished. Many files are still empty
> placeholders (including some `.json`, `.mcfunction`, `.nbt` files and
> `pack.png`), so parts of the planned content do not work yet. Expect rough
> edges, and back up your world before trying it.

## Installation

The data pack itself is the **`cao_atrevido_pack/` subfolder** of this
repository (the folder containing `pack.mcmeta`) — not the repository root.

1. Download or clone this repository.
2. Copy the `cao_atrevido_pack/` folder into the `datapacks` folder of your
   Minecraft world, so the result looks like:

   ```text
   <your world>/datapacks/cao_atrevido_pack/pack.mcmeta
   ```

3. Start the world (or run `/reload` if it is already running).
4. Optionally check that the pack loaded with `/datapack list`.

The pack declares `pack_format` 81 in `cao_atrevido_pack/pack.mcmeta`. If
Minecraft warns that the pack was made for a different version, that is the
format number to compare against your game version.

## Repository layout

```text
cao_atrevido_pack/
  pack.mcmeta        data pack metadata
  pack.png           pack icon (placeholder for now)
  data/
    caoatrevido/     custom dimensions, biomes, functions, advancements, ...
    minecraft/       load/tick function tags
```

## License

MIT — see [LICENSE](LICENSE).
