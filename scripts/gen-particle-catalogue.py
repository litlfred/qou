#!/usr/bin/env python3
"""Generate the particle catalogue of the Rust and Python APIs.

Source: ``crates/qou-particles/catalogue.json``: every particle, nucleus, atom
and molecule definition of the paper, with the structural data its Lean
definition fixes (braid word, charge, strand weight, quark content, (Z, N)).

Outputs:
  crates/qou-particles/src/generated.rs
  tools/qou-substrate/python/qou_substrate/_particles_generated.py
  simulators/lib/particles-data.mjs

Each generated item carries ``defined-in:``, ``lean-ref:`` and ``data-ref:``
tags, so ``scripts/lean-ref-check.py`` checks every name it copies.

Checks (also on write):
  * every catalogue label is a content block, and its Lean ref is copied from
    the block's ``lean.ref`` (never typed);
  * every ``leanData`` name is a Lean declaration;
  * every ``comparison`` data-ref is a row of ``library/<entry>/values.json``;
  * every ``def:`` block whose label names a particle, nucleus, atom or
    molecule is in the catalogue (coverage).

Measured values are comparison data only: the catalogue names them by
data-ref and never copies a number.

Usage:
  python3 scripts/gen-particle-catalogue.py          # write
  python3 scripts/gen-particle-catalogue.py --check  # exit 1 if stale or a check fails
"""
from __future__ import annotations

import argparse
import importlib.util
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "crates/qou-particles/catalogue.json"
OUT_RS = ROOT / "crates/qou-particles/src/generated.rs"
OUT_PY = ROOT / "tools/qou-substrate/python/qou_substrate/_particles_generated.py"
OUT_JS = ROOT / "simulators/lib/particles-data.mjs"

# A def: block whose label matches is a particle/matter definition and must be catalogued.
SCOPE_RE = re.compile(
    r"^def:(?:.*-)?(electron|positron|muon|tau-lepton|lepton|neutrino|antineutrino|quark|"
    r"photon|gluon|w-boson|z-boson|higgs-boson|pion|kaon|meson|hadron|baryon|proton|neutron|"
    r"nucleon-hecke-element|diquark|deuteron|triton|helion|alpha-particle|nucleus|nuclide|"
    r"isotope-knot|atom-knot|atom|atomic-braid|molecular-braid|antiparticle)$"
)

KINDS = {
    "lepton": "Lepton", "quark": "Quark", "gauge-boson": "GaugeBoson",
    "scalar-boson": "ScalarBoson", "meson": "Meson", "baryon": "Baryon",
    "hadron": "Hadron", "nucleus": "Nucleus", "atom": "Atom",
    "molecule": "Molecule", "operation": "Operation",
}


def load_catalogue() -> dict:
    """catalogue.json with each particle link replaced by its file, validated against schemas/particle-catalogue/."""
    spec = importlib.util.spec_from_file_location("load_catalogue", ROOT / "crates/qou-particles/load_catalogue.py")
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod.load(validate=True)


def load_ref_check():
    spec = importlib.util.spec_from_file_location("lean_ref_check", ROOT / "scripts/lean-ref-check.py")
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def library_has(ref: str) -> bool:
    prefix = "qou.library."
    if not ref.startswith(prefix):
        return False
    entry, _, slug = ref[len(prefix):].partition(".")
    path = ROOT / "library" / entry / "values.json"
    if not path.exists():
        return False
    data = json.loads(path.read_text())
    data = data.get("values", data)
    return slug in data


def validate(cat: dict) -> tuple[list[str], dict[str, str]]:
    lrc = load_ref_check()
    list(lrc.block_refs())
    labels: dict[str, str | None] = lrc.block_refs.labels
    idx = lrc.build_index()
    errors: list[str] = []
    refs: dict[str, str] = {}
    seen: set[str] = set()
    for item in cat["particles"] + cat["families"]:
        label = item["label"]
        seen.add(label)
        if label not in labels:
            errors.append(f"{label}: no content block has this label")
            continue
        ref = labels[label]
        if not ref:
            errors.append(f"{label}: block has no lean.ref")
            continue
        refs[label] = ref
        if item["kind"] not in KINDS:
            errors.append(f"{label}: unknown kind {item['kind']!r}")
    for item in cat["particles"]:
        for ref in item.get("leanData", []):
            if idx.resolve(ref) not in ("decl", "duplicate"):
                errors.append(f"{item['id']}: leanData {ref} is {idx.resolve(ref)}")
        for ref in item.get("comparison", []):
            if not library_has(ref):
                errors.append(f"{item['id']}: comparison {ref} is not a library row")
        for c in item.get("content", []):
            cid = c.removeprefix("anti:")
            if not any(p["id"] == cid for p in cat["particles"]):
                errors.append(f"{item['id']}: content {c} is not a catalogue id")
    syms = cat.get("elementSymbols", [])
    if len(syms) != 119 or syms[0] != "n":
        errors.append("elementSymbols must list Z = 0..118 with 'n' at Z = 0")
    ame = json.loads((ROOT / "library/ame-2020/values.json").read_text())
    for slug, row in ame.get("values", ame).items():
        z, name = row.get("Z"), row.get("nuclide") or ""
        m = re.fullmatch(r"(\d+)([A-Za-z]+)", name)
        if m and 1 <= z < len(syms) and m.group(2) != syms[z]:
            errors.append(f"elementSymbols[{z}] = {syms[z]!r} but AME names {name!r}")
    for label in sorted(labels):
        if SCOPE_RE.match(label) and label not in seen:
            errors.append(f"{label}: a particle/matter definition missing from the catalogue")
    return errors, refs


def const_name(pid: str) -> str:
    return pid.upper().replace("-", "_")


def rs_str_list(xs) -> str:
    return "&[" + ", ".join(json.dumps(x, ensure_ascii=False) for x in xs) + "]"


def rs_opt(v, fmt) -> str:
    return "None" if v is None else f"Some({fmt(v)})"


def gen_rs(cat: dict, refs: dict[str, str]) -> str:
    out = [
        "// @generated by scripts/gen-particle-catalogue.py from crates/qou-particles/catalogue.json.",
        "// Do not edit by hand; run `python3 scripts/gen-particle-catalogue.py`.",
        "",
        "use crate::{BraidWord, Charge, Family, Kind, Nuclide, Particle};",
        "",
    ]
    for p in cat["particles"]:
        name = const_name(p["id"])
        out.append(f"/// {p['symbol']} (`{p['id']}`), defined in `{p['label']}`.")
        out.append("///")
        out.append(f"/// defined-in: {p['label']}")
        out.append(f"/// lean-ref: {refs[p['label']]} defines")
        for r in p.get("leanData", []):
            out.append(f"/// lean-ref: {r}")
        for r in p.get("comparison", []):
            out.append(f"/// data-ref: {r}")
        word = p.get("word")
        fields = [
            f"id: {json.dumps(p['id'])}",
            f"label: {json.dumps(p['label'])}",
            f"symbol: {json.dumps(p['symbol'], ensure_ascii=False)}",
            f"kind: Kind::{KINDS[p['kind']]}",
            f"lean_ref: {json.dumps(refs[p['label']])}",
            f"lean_data: {rs_str_list(p.get('leanData', []))}",
            "word: " + rs_opt(word, lambda w: f"BraidWord {{ strands: {w['strands']}, letters: &{w['letters']} }}"),
            "element: " + rs_opt(p.get("element"), lambda e: json.dumps(e, ensure_ascii=False)),
            "charge: " + rs_opt(p.get("charge"), lambda c: f"Charge {{ num: {c[0]}, den: {c[1]} }}"),
            "isospin_weight: " + rs_opt(p.get("isospinWeight"), str),
            "generation: " + rs_opt(p.get("generation"), str),
            "antiparticle: " + rs_opt(p.get("antiparticle"), json.dumps),
            f"content: {rs_str_list(p.get('content', []))}",
            "nuclide: " + rs_opt(p.get("nuclide"), lambda zn: f"Nuclide {{ z: {zn[0]}, n: {zn[1]} }}"),
            f"comparison: {rs_str_list(p.get('comparison', []))}",
        ]
        out.append(f"pub const {name}: Particle = Particle {{")
        out += [f"    {f}," for f in fields]
        out.append("};")
        out.append("")
    out.append("/// IUPAC element symbols for `Z = 0..=118` (`Z = 0` is the bare neutron `\"n\"`).")
    out.append("pub const ELEMENT_SYMBOLS: [&str; %d] = [" % len(cat["elementSymbols"]))
    out.append("    " + ", ".join(json.dumps(x) for x in cat["elementSymbols"]) + ",")
    out.append("];")
    out.append("")
    out.append("/// The light nuclei most probes use, by name.")
    out.append("pub const LIGHT_NUCLEI: [&str; %d] = [%s];" % (len(cat["lightNuclei"]), ", ".join(json.dumps(x) for x in cat["lightNuclei"])))
    out.append("")
    out.append("/// Every particle of the catalogue, in catalogue order.")
    out.append("pub static PARTICLES: [Particle; %d] = [" % len(cat["particles"]))
    out += [f"    {const_name(p['id'])}," for p in cat["particles"]]
    out.append("];")
    out.append("")
    out.append("/// The definitions of a class of objects (atoms, molecules, …) that carry no single word.")
    out.append("pub static FAMILIES: [Family; %d] = [" % len(cat["families"]))
    for f in cat["families"]:
        out.append(f"    // defined-in: {f['label']}")
        out.append(f"    // lean-ref: {refs[f['label']]} defines")
        out.append(
            f"    Family {{ label: {json.dumps(f['label'])}, kind: Kind::{KINDS[f['kind']]}, "
            f"lean_ref: {json.dumps(refs[f['label']])} }},"
        )
    out.append("];")
    return "\n".join(out) + "\n"


def gen_py(cat: dict, refs: dict[str, str]) -> str:
    out = [
        '"""The particle catalogue data. Generated; do not edit.',
        "",
        "@generated by scripts/gen-particle-catalogue.py from crates/qou-particles/catalogue.json.",
        "Read it through :mod:`qou_substrate.particles`.",
        '"""',
        "",
        "from __future__ import annotations",
        "",
        "PARTICLES = (",
    ]
    for p in cat["particles"]:
        out.append(f"    # defined-in: {p['label']}")
        out.append(f"    # lean-ref: {refs[p['label']]} defines")
        for r in p.get("leanData", []):
            out.append(f"    # lean-ref: {r}")
        for r in p.get("comparison", []):
            out.append(f"    # data-ref: {r}")
        rec = {
            "id": p["id"], "label": p["label"], "symbol": p["symbol"], "kind": p["kind"],
            "lean_ref": refs[p["label"]], "lean_data": tuple(p.get("leanData", [])),
            "word": None if p.get("word") is None else (p["word"]["strands"], tuple(p["word"]["letters"])),
            "element": p.get("element"),
            "charge": None if p.get("charge") is None else tuple(p["charge"]),
            "isospin_weight": p.get("isospinWeight"), "generation": p.get("generation"),
            "antiparticle": p.get("antiparticle"), "content": tuple(p.get("content", [])),
            "nuclide": None if p.get("nuclide") is None else tuple(p["nuclide"]),
            "comparison": tuple(p.get("comparison", [])),
        }
        out.append(f"    {rec!r},")
    out.append(")")
    out.append("")
    out.append(f"ELEMENT_SYMBOLS = {tuple(cat['elementSymbols'])!r}")
    out.append(f"LIGHT_NUCLEI = {tuple(cat['lightNuclei'])!r}")
    out.append("")
    out.append("FAMILIES = (")
    for f in cat["families"]:
        out.append(f"    # defined-in: {f['label']}")
        out.append(f"    # lean-ref: {refs[f['label']]} defines")
        out.append(f"    {{'label': {f['label']!r}, 'kind': {f['kind']!r}, 'lean_ref': {refs[f['label']]!r}}},")
    out.append(")")
    return "\n".join(out) + "\n"


def gen_js(cat: dict, refs: dict[str, str]) -> str:
    parts = []
    for p in cat["particles"]:
        parts.append({
            "id": p["id"], "label": p["label"], "symbol": p["symbol"], "kind": p["kind"],
            "leanRef": refs[p["label"]], "leanData": p.get("leanData", []), "word": p.get("word"),
            "element": p.get("element"), "charge": p.get("charge"), "isospinWeight": p.get("isospinWeight"),
            "generation": p.get("generation"), "antiparticle": p.get("antiparticle"),
            "content": p.get("content", []), "nuclide": p.get("nuclide"), "comparison": p.get("comparison", []),
        })
    fams = [{"label": f["label"], "kind": f["kind"], "leanRef": refs[f["label"]]} for f in cat["families"]]
    dump = lambda x: json.dumps(x, ensure_ascii=False, indent=1)
    return (
        "// @generated by scripts/gen-particle-catalogue.py from crates/qou-particles/catalogue.json.\n"
        "// Do not edit by hand. Read it through simulators/lib/particles.mjs.\n\n"
        f"export const PARTICLES = Object.freeze({dump(parts)});\n\n"
        f"export const FAMILIES = Object.freeze({dump(fams)});\n\n"
        f"export const ELEMENT_SYMBOLS = Object.freeze({json.dumps(cat['elementSymbols'])});\n\n"
        f"export const LIGHT_NUCLEI = Object.freeze({json.dumps(cat['lightNuclei'])});\n"
    )


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--check", action="store_true")
    args = ap.parse_args()
    cat = load_catalogue()  # catalogue.json links one file per particle (owner 2026-12-14)
    errors, refs = validate(cat)
    for e in errors:
        print(f"error: {e}", file=sys.stderr)
    if errors:
        return 1
    files = {OUT_RS: gen_rs(cat, refs), OUT_PY: gen_py(cat, refs), OUT_JS: gen_js(cat, refs)}
    stale = [p for p, text in files.items() if not p.exists() or p.read_text() != text]
    if args.check:
        for p in stale:
            print(f"stale: {p.relative_to(ROOT)}", file=sys.stderr)
        print(f"particle catalogue: {len(cat['particles'])} particles, {len(cat['families'])} families, "
              f"{'stale' if stale else 'current'}")
        return 1 if stale else 0
    for p, text in files.items():
        p.write_text(text)
    print(f"wrote {len(files)} files ({len(cat['particles'])} particles, {len(cat['families'])} families)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
