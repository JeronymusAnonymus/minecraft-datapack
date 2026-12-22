#!/usr/bin/env python3
"""Validate the Cao Atrevido datapack without launching Minecraft.

Checks: no empty files, all JSON parses, singular registry folder names
(1.21.2+), and every caoatrevido: reference (functions, tags, advancement
parents/rewards, loot tables, predicates, dimensions, biomes, placed /
configured features) resolves to a real file.
Usage: python3 tools/validate_pack.py [pack_dir]   (default cao_atrevido_pack)
"""
import json
import os
import re
import sys

PACK = sys.argv[1] if len(sys.argv) > 1 else "cao_atrevido_pack"
NS = os.path.join(PACK, "data", "caoatrevido")
errors, warnings = [], []

BANNED_DIRS = {"functions", "advancements", "loot_tables", "predicates",
               "structures", "recipes", "item_modifiers"}


def files_under(root):
    for dp, dn, fn in os.walk(root):
        for f in sorted(fn):
            yield os.path.join(dp, f)


def rel(p):
    return os.path.relpath(p, PACK)


# --- inventory -------------------------------------------------------------
all_files = list(files_under(PACK))
if not os.path.isfile(os.path.join(PACK, "pack.mcmeta")):
    errors.append("pack.mcmeta missing at pack root")

for p in all_files:
    if os.path.getsize(p) == 0:
        errors.append(f"empty file: {rel(p)}")
    parts = set(rel(p).split(os.sep))
    bad = parts & BANNED_DIRS
    if bad:
        errors.append(f"plural registry folder {sorted(bad)} (use singular, 1.21.2+): {rel(p)}")

json_docs = {}
for p in all_files:
    if p.endswith((".json", ".mcmeta")):
        try:
            with open(p, encoding="utf-8") as f:
                json_docs[p] = json.load(f)
        except Exception as e:  # noqa: BLE001
            errors.append(f"invalid JSON {rel(p)}: {e}")

# --- registries ------------------------------------------------------------
def registry(folder, ext):
    base = os.path.join(NS, folder)
    out = set()
    if os.path.isdir(base):
        for p in files_under(base):
            if p.endswith(ext):
                out.add(os.path.relpath(p, base)[: -len(ext)].replace(os.sep, "/"))
    return out

FUNCTIONS = registry("function", ".mcfunction")
ADVANCEMENTS = registry("advancement", ".json")
LOOT = registry("loot_table", ".json")
PREDICATES = registry("predicate", ".json")
DIMENSIONS = registry("dimension", ".json")
DIM_TYPES = registry("dimension_type", ".json")
BIOMES = registry("worldgen/biome", ".json")
PLACED = registry("worldgen/placed_feature", ".json")
CONFIGURED = registry("worldgen/configured_feature", ".json")
FUNC_TAGS = registry("tags/function", ".json")


def check_ref(kind, ref, table, where):
    if ref.startswith("caoatrevido:"):
        name = ref.split(":", 1)[1]
        if name not in table:
            errors.append(f"{where}: dangling {kind} reference {ref}")


# --- function bodies -------------------------------------------------------
FUNC_REF = re.compile(r"\bfunction\s+(caoatrevido:[\w/]+)")
LOOT_REF = re.compile(r"\bloot\s+(?:give|insert|spawn)\b[^\n]*?\bloot\s+(caoatrevido:[\w/]+)")
PRED_REF = re.compile(r"\bpredicate=(caoatrevido:[\w/]+)|\bif predicate (caoatrevido:[\w/]+)")
ADV_REF = re.compile(r"advancement\s+(?:grant|revoke)\s+\S+\s+(?:only|from|until|through)\s+(caoatrevido:[\w/]+)")
DIM_REF = re.compile(r"\bexecute in (caoatrevido:[\w/]+)")
TAG_REF = re.compile(r"#(caoatrevido:[\w/]+)")

for name in sorted(FUNCTIONS):
    p = os.path.join(NS, "function", name + ".mcfunction")
    text = open(p, encoding="utf-8").read()
    lines = [ln for ln in text.splitlines() if ln.strip() and not ln.strip().startswith("#")]
    if not lines:
        errors.append(f"function with no commands: {name}")
    for ln in lines:
        if ln.lstrip().startswith("/"):
            errors.append(f"{name}: command starts with '/' (invalid in .mcfunction): {ln.strip()}")
    for m in FUNC_REF.finditer(text):
        check_ref("function", m.group(1), FUNCTIONS, name)
    for m in LOOT_REF.finditer(text):
        check_ref("loot_table", m.group(1), LOOT, name)
    for m in PRED_REF.finditer(text):
        check_ref("predicate", m.group(1) or m.group(2), PREDICATES, name)
    for m in ADV_REF.finditer(text):
        check_ref("advancement", m.group(1), ADVANCEMENTS, name)
    for m in DIM_REF.finditer(text):
        check_ref("dimension", m.group(1), DIMENSIONS, name)
    for m in TAG_REF.finditer(text):
        check_ref("function tag", m.group(1), FUNC_TAGS, name)

# --- tags ------------------------------------------------------------------
for p, doc in json_docs.items():
    if f"{os.sep}tags{os.sep}function{os.sep}" in p:
        for v in doc.get("values", []):
            ref = v["id"] if isinstance(v, dict) else v
            if ref.startswith("#"):
                check_ref("function tag", ref[1:], FUNC_TAGS, rel(p))
            else:
                check_ref("function", ref, FUNCTIONS, rel(p))

# load/tick wiring
for tag in ("load", "tick"):
    p = os.path.join(PACK, "data", "minecraft", "tags", "function", tag + ".json")
    if p not in json_docs:
        errors.append(f"missing minecraft:{tag} function tag (data/minecraft/tags/function/{tag}.json)")

# --- advancements ----------------------------------------------------------
for name in sorted(ADVANCEMENTS):
    doc = json_docs.get(os.path.join(NS, "advancement", name + ".json"), {})
    if "criteria" not in doc or not doc["criteria"]:
        errors.append(f"advancement {name}: no criteria")
    if "parent" in doc:
        check_ref("advancement parent", doc["parent"], ADVANCEMENTS, name)
    rewards = doc.get("rewards", {})
    for lt in rewards.get("loot", []):
        check_ref("loot_table", lt, LOOT, name)
    if "function" in rewards:
        check_ref("function", rewards["function"], FUNCTIONS, name)

# --- dimensions / biomes / features ---------------------------------------
def walk_strings(obj):
    if isinstance(obj, str):
        yield obj
    elif isinstance(obj, dict):
        for v in obj.values():
            yield from walk_strings(v)
    elif isinstance(obj, list):
        for v in obj:
            yield from walk_strings(v)

for name in sorted(DIMENSIONS):
    doc = json_docs.get(os.path.join(NS, "dimension", name + ".json"), {})
    if doc.get("type", "").startswith("caoatrevido:"):
        check_ref("dimension_type", doc["type"], DIM_TYPES, f"dimension {name}")
    for s in walk_strings(doc):
        if s.startswith("caoatrevido:") and s.split(":", 1)[1] in BIOMES:
            pass
        elif s.startswith("caoatrevido:") and "biome" in json.dumps(doc):
            # biome refs inside a dimension must exist as biomes
            if s.split(":", 1)[1] not in BIOMES and s != doc.get("type"):
                errors.append(f"dimension {name}: dangling biome reference {s}")

for name in sorted(BIOMES):
    doc = json_docs.get(os.path.join(NS, "worldgen/biome", name + ".json"), {})
    gen = doc.get("generation_settings", {})
    if "features" not in gen:
        errors.append(f"biome {name}: generation_settings.features missing (codec requires it)")
    for step in gen.get("features", []):
        for feat in step:
            if isinstance(feat, str):
                check_ref("placed_feature", feat, PLACED, f"biome {name}")

for name in sorted(PLACED):
    doc = json_docs.get(os.path.join(NS, "worldgen/placed_feature", name + ".json"), {})
    feat = doc.get("feature", "")
    if isinstance(feat, str):
        check_ref("configured_feature", feat, CONFIGURED, f"placed_feature {name}")
    for placement in doc.get("placement", []):
        if placement.get("type") == "minecraft:heightmap" and "heightmap" not in placement:
            errors.append(f"placed_feature {name}: heightmap placement without 'heightmap' field")

# pack_format sanity
mcmeta = json_docs.get(os.path.join(PACK, "pack.mcmeta"), {})
fmt = mcmeta.get("pack", {}).get("pack_format")
if fmt != 81:
    warnings.append(f"pack_format is {fmt!r}; expected 81 for MC 1.21.7/1.21.8")

print(f"pack: {PACK}  files={len(all_files)} functions={len(FUNCTIONS)} "
      f"advancements={len(ADVANCEMENTS)} loot={len(LOOT)} predicates={len(PREDICATES)} "
      f"dimensions={len(DIMENSIONS)} biomes={len(BIOMES)}")
for wmsg in warnings:
    print("WARN:", wmsg)
if errors:
    print(f"FAIL: {len(errors)} error(s)")
    for e in errors:
        print(" -", e)
    sys.exit(1)
print("OK: all JSON parses, no empty files, singular folders, every caoatrevido: reference resolves.")
