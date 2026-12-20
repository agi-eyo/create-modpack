# Mod list

Minecraft 1.21.1, NeoForge. The source of truth is `mods/*.pw.toml` in the repo.
Run `packwiz list` for the exact current list. Update this file when you add mods.

## Core (required)
| Mod | Version | Side | Why |
|---|---|---|---|
| Create | 6.0.10 | both | Base mod. Must match exactly between server and clients. |
| Sable | 2.0.6 | both | Physics engine used by Aeronautics. |
| Create Aeronautics (bundled) | 1.3.3 | both | Airships, planes, and vehicles. |

## World generation
| Mod | Version | Side | Why |
|---|---|---|---|
| Terralith | 2.5.8 | both | New biomes and terrain. |
| Tectonic | 3.0.28 | both | Bigger mountains and oceans. Needs Lithostitched. |
| Lithostitched | 1.8.1 | both | Library for Tectonic. |

## Create addons
| Mod | Version | Side | Why |
|---|---|---|---|
| Steam 'n' Rails | 0.3.0-beta.2 | both | Trains and railways. |
| Create Deep Seas | 3.4.8 (beta) | both | Submarines and underwater content. |

## Storage
| Mod | Version | Side | Why |
|---|---|---|---|
| Sophisticated Backpacks | 3.26.27.2292 | both | Backpacks. |
| Sophisticated Core | 1.5.51.2541 | both | Library for Sophisticated mods. |
| Sophisticated Backpacks Create Integration | 0.2.3.194 | both | Create compatibility. |

## Interface
| Mod | Version | Side | Why |
|---|---|---|---|
| JEI | 19.76.1.484 | both | Recipe and item browser. |
| MezzConfig | 0.7.5 | both | Library for JEI. |
| Jade | 15.11.0 | both | Shows what you are looking at. |

## Performance (optional on the client, installed everywhere)
| Mod | Version | Side | Why |
|---|---|---|---|
| Lithium | 0.15.4 | both | Game logic and tick optimizations. |
| FerriteCore | 7.0.3 | both | Lower memory use. |
| ModernFix | 5.28.0 | both | Faster startup, less memory. |
| spark | 1.10.124 | both | Profiler for finding lag. |
| Distant Horizons | 3.4.1 | both | Distant terrain (LODs). On the server it generates and sends LODs to players. May glitch on moving contraptions. |

## Server only
| Mod | Version | Side | Why |
|---|---|---|---|
| Chunky | 1.4.23 | server | World pre-generation (/chunky). Clients do not download it. |

## Client only
| Mod | Version | Side | Why |
|---|---|---|---|
| Sodium | 0.8.13 | client | Rendering performance. Pinned: 0.8.14+ needs NeoForge 21.1.262+ and a newer Veil than Sable/Aeronautics bundle. Embeddium is blocked by Veil. |
| ImmediatelyFast | 1.6.15 | client | Faster GUI and entity rendering. |

## Planned / optional
See the optional QOL list in README.md section 3. Move mods into the table
above as they are added.
