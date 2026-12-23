# Cao Atrevido — World Expansion (Minecraft Data Pack)

Um datapack de **conteúdo**, como um mod: dimensões novas, biomas, sonhos,
relíquias, quests, altar e um boss final — tudo em vanilla, sem mods.
Feito por **Cao_Atrevido / C_A Studios**.

*A content datapack, like a mod: new dimensions, biomes, dreams, relics,
quests, an altar and a final boss — all in vanilla, no mods needed.
English summary at the bottom.*

> **Versão / Version:** Minecraft Java **26.3 / 26.3** (`pack_format` 81).
> Faz backup do mundo antes de instalar. / Back up your world first.

## Instalar / Install

**Opção A — zip (recomendado):** põe `cao-atrevido-datapack.zip` na pasta
`datapacks` do teu mundo: `<mundo>/datapacks/cao-atrevido-datapack.zip`

**Opção B — pasta:** copia a pasta `cao_atrevido_pack/` deste repositório
(a que contém `pack.mcmeta`) para `<mundo>/datapacks/`, ficando
`datapacks/cao_atrevido_pack/pack.mcmeta`.

Depois entra no mundo (ou `/reload`) e confirma com `/datapack list`.
Precisas de cheats/OP para os comandos `/function` abaixo.

## Como jogar / How to play

1. **Primeira entrada:** recebes o Osso do Cao Atrevido e pão, com instruções.
2. **Sonhos:** dorme numa cama → és teleportado para a **dimensão dos
   Sonhos** (Floresta dos Sonhos) durante 2 minutos, com um evento aleatório
   (sonho tranquilo, pesadelo, tesouro ou presença estranha). Ao acordar
   voltas exatamente ao sítio onde dormiste e ganhas XP e, às vezes, uma
   relíquia. Sair mais cedo: `/function caoatrevido:sleep/leave`
3. **Mundo Atrevido:** `/function caoatrevido:world/enter` leva-te à nova
   dimensão com **6 biomas**: Planícies dos Cães (lobos), Campos do Scratch
   (gatos/coelhos), Minecraftices (papagaios), Fábrica Blockbench (pilares
   de ferro, zombies), Terras de Cristal (cristais gigantes) e Floresta dos
   Sonhos (árvores de cerejeira). Voltar: `/function caoatrevido:world/leave`
   (spawn do Overworld em 0,101,0 — desce com cuidado).
4. **Quests:** `/function caoatrevido:quests/start` — 4 missões em cadeia:
   juntar 8 ametistas → visitar os Sonhos → depositar 3 relíquias →
   derrotar o boss. Recompensas de XP e relíquias em cada etapa.
5. **Relíquias e altar:** cristal (ametista), essência (eco) e núcleo
   (estrela do Nether) vêm de sonhos, quests e do boss. Cria o altar com
   `/function caoatrevido:hub/setup`, fica em cima do bloco de ametista e
   deposita com `/function caoatrevido:hub/item_drop`. Com **3 relíquias
   depositadas**, o boss fica desbloqueado.
6. **Boss final:** `/function caoatrevido:bosses/summon` invoca o **Cão
   Atrevido Supremo** (Warden com 300 HP, barra de boss, 3 fases: matilha
   de lobos → velocidade/força → levitação/resistência). Ao morrer dá o
   Núcleo Atrevido, diamantes, maçãs douradas, XP e o advancement final.

## Comandos / Commands

| Comando | O que faz |
|---|---|
| `/function caoatrevido:world/enter` / `world/leave` | Ir ao Mundo Atrevido / voltar |
| `/function caoatrevido:sleep/leave` | Acordar já do sonho |
| `/function caoatrevido:quests/start` | Começar as missões |
| `/function caoatrevido:hub/setup` | Construir o altar das relíquias |
| `/function caoatrevido:hub/item_drop` | Depositar 1 relíquia no altar |
| `/function caoatrevido:bosses/summon` | Invocar o boss (após 3 relíquias) |
| `/function caoatrevido:spawn/setup` | Definir spawn + altar aqui |
| `/function caoatrevido:spawn/item_drop` | Kit inicial (pão, tochas, Pixel) |
| `/function caoatrevido:loot/give_crystal` (+`give_dream_essence`, `give_core`, `give_pixel`) | Dar relíquias (cheat/teste) |
| `/function caoatrevido:biomes/dog_plains` (etc.) | Cartão de visita de cada bioma |
| `/function caoatrevido:debug/test_boss` / `test_quests` / `test_sleep` | Testes rápidos |

## Conteúdo / Features

- 2 dimensões (`caoatrevido:atrevido_world`, `caoatrevido:dreams`) + tipo de
  dimensão dos sonhos próprio
- 6 biomas custom com cores, spawns e features (árvores de cerejeira,
  cristais gigantes, pilares de ferro)
- Sistema de sonhos ao dormir, com eventos aleatórios e regresso à cama
- 4 quests em cadeia com deteção automática e recompensas
- 3 relíquias + altar de depósito que desbloqueia o boss
- Boss com barra, 300 HP e 3 fases; loot próprio
- 7 advancements com critérios reais (entrar, dormir, sonhar, relíquias, boss)
- 4 loot tables, 3 predicates, funções de bioma/hub/spawn/debug
- As verificações do pack correm a cada 10 ticks (0,5s), não a cada tick

**Honesto / honest notes:** as estruturas NBT planeadas (templo, torre,
arena) ainda não existem — foram removidas em vez de ficarem ficheiros
vazios a partir o carregamento; o altar é construído por função. Não há
portal de blocos: viaja-se por função e a dormir. A posição de regresso do
sonho é partilhada (se dois jogadores dormirem ao mesmo tempo, ganha o
último). Isto é um datapack de conteúdo, não de otimização de FPS.

## Desinstalar / Uninstall

`/datapack disable` + apagar o zip/pasta de `datapacks`. As dimensões
custom deixam de carregar — tira os jogadores de lá antes. Os itens de
relíquia ficam como itens normais com nome.

## Desenvolvimento / Development

`tools/validate_pack.py` valida o pack sem abrir o Minecraft: JSON válido,
sem ficheiros vazios, nomes de pastas singulares (1.21.2+), e todas as
referências `caoatrevido:` (funções, tags, advancements, loot, predicates,
dimensões, biomas) resolvem para ficheiros reais.

```bash
python3 tools/validate_pack.py cao_atrevido_pack
```

## Limpeza pendente / Pending cleanup (opcional)

Restam 27 ficheiros antigos na pasta plural
`cao_atrevido_pack/data/caoatrevido/functions/` (`tick.mcfunction` +
`loot/`, `player/`, `quests/`, `setup/`, `sleep/`, `spawn/`, `world/`).
O Minecraft 1.21.2+ **ignora** essa pasta (a válida é `function/`), por
isso não partem nada — são só duplicados antigos. Podes apagar a pasta
`functions/` inteira de uma vez no GitHub quando quiseres. O `pack.png`
vazio foi removido do repositório; o ícone real vai dentro do zip de
instalação (para o teres no repo, faz upload do PNG para
`cao_atrevido_pack/pack.png`).

## English summary

Install the zip (or the `cao_atrevido_pack/` folder) into your world's
`datapacks` folder on Minecraft Java 26.3. Sleep in a bed to visit
the Dream dimension, run `/function caoatrevido:world/enter` for the
6-biome Atrevido World, start quests, deposit 3 relics at the altar
(`/function caoatrevido:hub/setup` + `hub/item_drop`) to unlock the final
boss, and summon it with `/function caoatrevido:bosses/summon`. Content
datapack, not an FPS optimizer. MIT license — see [LICENSE](LICENSE).
