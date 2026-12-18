"""Load the particle catalogue: catalogue.json is an index that links to one JSON file per particle
(particles/<id>.json, owner 2026-12-14). load() returns the catalogue with every link replaced by the
particle's data, the shape scripts/gen-particle-catalogue.py and the dictionary generators read.
validate=True checks the index and every particle file against schemas/particle-catalogue/."""
from __future__ import annotations
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent.parent
SCHEMAS = ROOT / "schemas/particle-catalogue"


def _read(path: Path) -> dict:
    data = json.loads(path.read_text(encoding="utf-8"))
    data.pop("$schema", None)
    return data


def _check(schema: str, data: dict, where: str) -> list[str]:
    import jsonschema
    s = json.loads((SCHEMAS / schema).read_text(encoding="utf-8"))
    v = jsonschema.Draft202012Validator(s, registry=_registry())
    return [f"{where}: {list(e.absolute_path)}: {e.message}" for e in v.iter_errors(data)]


def _registry():
    from referencing import Registry, Resource
    reg = Registry()
    for f in SCHEMAS.glob("*.schema.json"):
        doc = json.loads(f.read_text(encoding="utf-8"))
        reg = reg.with_resource(doc["$id"], Resource.from_contents(doc))
    return reg


def load(validate: bool = False) -> dict:
    index = json.loads((HERE / "catalogue.json").read_text(encoding="utf-8"))
    errors = _check("particle-catalogue.schema.json", index, "catalogue.json") if validate else []
    cat = {k: v for k, v in index.items() if k != "$schema"}
    for key, schema in (("particles", "particle.schema.json"), ("dictionaryRows", "dictionary-row.schema.json")):
        items = []
        for rel in index.get(key, []):
            raw = json.loads((HERE / rel).read_text(encoding="utf-8"))
            if validate:
                errors += _check(schema, raw, rel)
            items.append(_read(HERE / rel))
        cat[key] = items
    if errors:
        raise ValueError("particle catalogue fails its schemas:\n  " + "\n  ".join(errors[:20]))
    return cat
