#!/usr/bin/env python3
"""Write README.md's particle table from the particle catalogue.

    python3 scripts/gen-readme-particles.py [--check]

Reads crates/qou-particles/catalogue.json (the catalogue the Rust and Python
packages are generated from) and rewrites the region between
`<!-- qou:particles:begin -->` and `<!-- qou:particles:end -->`. The platform's
`readme:sync` writes the README's other generated sections; this one is qou's
own, so its generator is here. readme-sync.yml runs both.

--check writes nothing and exits 1 when the table is out of date.
"""
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "scripts" / "lib"))
from paper_roots import paper_roots  # noqa: E402

CATALOGUE = ROOT / "crates/qou-particles/catalogue.json"
FOLIO = ROOT / "folio/quantum-observable-universe"
README = ROOT / "README.md"
BEGIN, END = "<!-- qou:particles:begin -->", "<!-- qou:particles:end -->"
# A quark is one strand with a weight and a generation, not a word.
NOT_A_WORD = "strand-weight"
SUB = str.maketrans("0123456789", "₀₁₂₃₄₅₆₇₈₉")
SUP = str.maketrans("0123456789-", "⁰¹²³⁴⁵⁶⁷⁸⁹⁻")
CLOSURES = {"T(2,2)": "Hopf link T(2,2)", "4_1": "figure-eight 4₁", "Borromean": "Borromean rings"}


def braid(word: dict) -> str:
    """Letters as a braid word, runs as powers: [1, 1, -2] in B3 is σ₀²σ₁⁻¹ ∈ B₃."""
    runs: list[list[int]] = []
    for i in word["letters"]:
        if runs and runs[-1][0] == i:
            runs[-1][1] += 1
        else:
            runs.append([i, 1])
    out = ""
    for i, n in runs:
        power = n if i > 0 else -n
        out += "σ" + str(abs(i) - 1).translate(SUB) + ("" if power == 1 else str(power).translate(SUP))
    return f"{out or '1'} ∈ B{str(word['strands']).translate(SUB)}"


def closure(name: str | None) -> str:
    if not name:
        return "—"
    mirror = name.startswith("mirror ")
    base = name.removeprefix("mirror ")
    return CLOSURES.get(base, base) + (", mirror image" if mirror else "")


def block_paths() -> dict[str, str]:
    """Block label -> its narrative file, relative to the repository root."""
    paths = {}
    for paper in paper_roots(ROOT):
        for ts in sorted(paper.glob("*/*.ts")):
            if ts.parent.name == "lean":
                continue
            m = re.search(r'^\s*label:\s*["\']([^"\']+)["\']', ts.read_text(encoding="utf-8"), re.M)
            md = ts.with_suffix(".md")
            if m and md.exists():
                paths.setdefault(m.group(1), md.relative_to(ROOT).as_posix())
    return paths


def table() -> str:
    cat = json.loads(CATALOGUE.read_text(encoding="utf-8"))
    entries = [json.loads((CATALOGUE.parent / p).read_text(encoding="utf-8")) for p in cat["particles"]]
    rows = [e for e in entries if e.get("dictionary") and e["dictionary"]["rowKind"] != NOT_A_WORD]
    paths = block_paths()
    out = ["| Particle | Braid word or element | Closure | Status | Defined in |", "|---|---|---|---|---|"]
    for e in sorted(rows, key=lambda e: e["dictionary"]["order"]):
        d = e["dictionary"]
        word = braid(e["word"]) if e.get("word") else e.get("element") or "—"
        name = d.get("name", e["id"])
        if e["symbol"] not in name:
            name += f" {e['symbol']}"
        path = paths.get(d["block"])
        if path is None:
            raise SystemExit(f"{e['id']}: no block in {FOLIO.name} is labelled {d['block']}")
        out.append(f"| {name} | {word} | {closure(d.get('closure'))} "
                   f"| {d['idStatus']} | [`{d['block']}`]({path}) |")
    meanings = cat["dictionaryConventions"]["idStatus"]
    used = dict.fromkeys(e["dictionary"]["idStatus"] for e in rows)
    out += ["", "Status: " + "; ".join(f"**{s}**, {meanings[s]}" for s in meanings if s in used) + "."]
    return "\n".join(out)


def main() -> int:
    text = README.read_text(encoding="utf-8")
    if text.count(BEGIN) != 1 or text.count(END) != 1:
        raise SystemExit(f"README.md must hold exactly one {BEGIN} … {END} region")
    head, rest = text.split(BEGIN)
    _, tail = rest.split(END)
    new = f"{head}{BEGIN}\n\n{table()}\n\n{END}{tail}"
    if new == text:
        print("README.md particle table: up to date")
        return 0
    if "--check" in sys.argv[1:]:
        print("README.md particle table is out of date: python3 scripts/gen-readme-particles.py", file=sys.stderr)
        return 1
    README.write_text(new, encoding="utf-8")
    print("README.md particle table: updated")
    return 0


if __name__ == "__main__":
    sys.exit(main())
