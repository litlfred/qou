#!/usr/bin/env python3
"""Flag CODATA / AME / q0 values typed by hand into Rust, and unlinked data-source paths.

Every measured value a Rust crate uses must come from the `qou-constants` crate, which is
generated from the KG library entries `library/codata-*` and `library/ame-2020`
(issue #11247). This check reads those same entries and reports, for each `.rs` file under
`crates/` and `tools/hecke-engine-r/` (generated code, `archive/` and `#[cfg(test)]` modules
excluded):

  * a decimal literal whose digits equal, or are a truncation of, a CODATA or AME value
    (>= 6 significant digits), with the edition and slug it should come from;
  * a literal of the substrate pin q0 (`1.1099...`, `1.10998`, `1.1097`): q0 is derived from
    CAL-1/CAL-2 and must be solved, not typed;
  * (a line carrying `// provenance-ok: <reason>` is skipped: a solver seed, or a modulus
    such as q* that is near q0 but is not q0)
  * a doc comment naming a data file (`allascii.txt`, `mass_1.mas20`, `values.json`) with no
    link on the line.

Warn-only by default (exit 0); `--strict` exits 1 when anything is found.

`--baseline` is the ratchet used by scripts/precision-gates.sh: it exits 1 only on a finding
that is not in `scripts/rust-constant-provenance-baseline.json`, keyed by (file, kind,
literal) and not by line, so an unrelated edit that moves a line does not count as new. The
baseline only shrinks: `--write-baseline` refuses to add an entry. `--self-test` checks that
the detector still fires on planted literals.

Usage:
    python3 scripts/rust-constant-provenance-check.py [--strict] [--json]
    python3 scripts/rust-constant-provenance-check.py --baseline [--write-baseline]
    python3 scripts/rust-constant-provenance-check.py --self-test
"""
from __future__ import annotations

import argparse
import json
import re
import sys
from decimal import Decimal
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SCAN = [ROOT / "crates", ROOT / "tools/hecke-engine-r"]
SKIP_PARTS = {"target", "archive"}
SKIP_FILES = {ROOT / "crates/qou-constants/src/generated.rs"}

LIT = re.compile(r'(?<![\w.])-?(\d+\.\d+(?:[eE][-+]?\d+)?)(?:_?f64|_?f32)?(?![\w.])')
DOC_PATH = re.compile(r"(allascii(?:-codata-\d+)?\.txt|mass_1\.mas20(?:\.txt)?|values\.json)")
Q0 = re.compile(r"^1\.(1099\d*|10998|1097)$")


def digits(s: str) -> str:
    """Significant digits of a decimal string, e.g. '0.51099895069' -> '51099895069'."""
    d = Decimal(s)
    if d == 0:
        return ""
    t = format(abs(d), "f").replace(".", "").lstrip("0")
    return t.rstrip("0") or "0"


def magnitude(s: str) -> int:
    return Decimal(s).copy_abs().adjusted()


def reference_values() -> list[tuple[str, str, str, str]]:
    """(digits, magnitude-tag, value, where-it-should-come-from)."""
    refs = []
    for year in (2018, 2022):
        rows = json.loads((ROOT / f"library/codata-{year}/values.json").read_text())
        for slug, r in rows.items():
            v = r["value"]
            refs.append((v, f"CODATA {year} `{r['quantity']}` = {v}"
                         + (f" ± {r['uncertainty']}" if r["uncertainty"] else " (exact)")
                         + f" (library/codata-{year}, slug `{slug}`)",
                         f"qou_constants::codata_lookup(CodataEdition::Y{year}, \"{slug}\")"))
    ame = json.loads((ROOT / "library/ame-2020/values.json").read_text())
    for slug, r in ame.items():
        if r.get("binding_energy_keV") and r["A"] <= 16:
            kev = r["binding_energy_keV"]
            mev = format(Decimal(kev).scaleb(-3), "f")
            src = (f"AME2020 B({r['nuclide']}) = {mev} ± {format(Decimal(r['binding_energy_unc_keV']).scaleb(-3), 'f')} MeV"
                   f" (library/ame-2020, slug `{slug}`)")
            refs.append((mev, src, f"qou_constants::ame2020_lookup(\"{slug}\")"))
            refs.append((kev, src, f"qou_constants::ame2020_lookup(\"{slug}\")"))
    return refs


def match(lit: str, refs) -> tuple[str, str, str] | None:
    try:
        ld, lm = digits(lit), magnitude(lit)
    except Exception:
        return None
    if len(ld) < 6:
        return None
    for value, src, use in refs:
        vd = digits(value)
        if magnitude(value) == lm and vd.startswith(ld):
            kind = "equals" if vd == ld else "is a truncation of"
            return kind, src, use
        # a rounded literal: same magnitude, last digit off by one after rounding
        if magnitude(value) == lm and len(vd) > len(ld):
            rounded = format(Decimal("0." + vd).quantize(Decimal(1).scaleb(-len(ld))), "f")[2:]
            if rounded == ld:
                return "is a rounding of", src, use
    return None


def rs_files():
    for base in SCAN:
        for p in sorted(base.rglob("*.rs")):
            if SKIP_PARTS & set(p.relative_to(ROOT).parts) or p in SKIP_FILES:
                continue
            yield p


def scan() -> list[dict]:
    refs = reference_values()
    out = []
    for p in rs_files():
        rel = p.relative_to(ROOT)
        in_test = False
        for n, line in enumerate(p.read_text(errors="replace").splitlines(), 1):
            s = line.strip()
            if s.startswith("#[cfg(test)]"):
                in_test = True  # test modules sit at the end of the file in this tree
            if in_test:
                continue
            if s.startswith("//"):
                if s.startswith(("///", "//!")):
                    m = DOC_PATH.search(s)
                    if m and "](" not in s and "http" not in s:
                        out.append({"file": str(rel), "line": n, "kind": "unlinked-source",
                                    "text": s[:120],
                                    "message": f"doc comment names `{m.group(1)}` without a link. "
                                               "Link the KG entry, e.g. [`library/codata-2022/values.json`]"
                                               "(https://github.com/litlfred/qou/blob/main/library/codata-2022/values.json), "
                                               "and add a `data-ref: qou.library.<entry>.<slug>` tag."})
                continue
            code = s.split("//")[0]
            # An explicit waiver on the line itself, with a reason: a solver SEED is not a
            # pin, and a nearby modulus (the decay-sector q*) is not q0. A waiver with no
            # reason after the colon is ignored.
            waiver = line.split("provenance-ok:", 1)[1].strip() if "provenance-ok:" in line else ""
            if waiver:
                continue
            for m in LIT.finditer(code):
                lit = m.group(1)
                if Q0.match(lit):
                    out.append({"file": str(rel), "line": n, "kind": "q0-literal", "literal": lit,
                                "message": f"q0 typed as `{lit}`. q0 is derived from CAL-1/CAL-2: solve it "
                                           "(qou_gg_eval::scalars::solve_q0_proton or qou-values SubstrateContext) "
                                           "instead of typing it."})
                    continue
                hit = match(lit, refs)
                if hit:
                    kind, src, use = hit
                    out.append({"file": str(rel), "line": n, "kind": "measured-literal", "literal": lit,
                                "message": f"`{lit}` {kind} {src}. Use {use} (or the named constant in "
                                           "qou_constants) instead of a literal."})
    return out


BASELINE = ROOT / "scripts/rust-constant-provenance-baseline.json"


def _key(f: dict) -> tuple:
    return (f["file"], f["kind"], f.get("literal", ""))


def _load_baseline() -> set:
    if not BASELINE.exists():
        return set()
    data = json.loads(BASELINE.read_text())
    return {tuple(e) for e in data["entries"]}


def self_test() -> int:
    """Plant one literal of each kind and require the scanner to report it."""
    import tempfile
    global SCAN
    saved = SCAN
    with tempfile.TemporaryDirectory(dir=ROOT, prefix=".rust-prov-selftest-") as d:
        f = Path(d) / "planted.rs"
        f.write_text("const A: f64 = 1.1099785827513808;\n"
                     "const B: f64 = 0.51099895;\n"
                     "/// read from allascii.txt\nfn x() {}\n")
        SCAN = [Path(d)]
        try:
            kinds = {x["kind"] for x in scan()}
        finally:
            SCAN = saved
    want = {"q0-literal", "measured-literal"}
    missing = want - kinds
    if missing:
        print(f"self-test FAILED: no {sorted(missing)} finding on planted literals (got {sorted(kinds)})")
        return 1
    print(f"self-test ok: planted literals reported as {sorted(kinds)}")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--strict", action="store_true", help="exit 1 when anything is found")
    ap.add_argument("--json", action="store_true")
    ap.add_argument("--baseline", action="store_true",
                    help="exit 1 only on findings not in the committed baseline")
    ap.add_argument("--write-baseline", action="store_true",
                    help="with --baseline: rewrite the baseline to the current findings (shrink only)")
    ap.add_argument("--self-test", action="store_true")
    a = ap.parse_args()
    if a.self_test:
        return self_test()
    found = scan()
    if a.baseline:
        base = _load_baseline()
        now = {_key(f) for f in found}
        new = [f for f in found if _key(f) not in base]
        gone = base - now
        if a.write_baseline:
            if new and BASELINE.exists():
                print(f"refusing to grow the baseline: {len(new)} new finding(s). Fix them at the source.")
                for f in new:
                    print(f"  {f['file']}:{f['line']}: [{f['kind']}] {f['message']}")
                return 1
            BASELINE.write_text(json.dumps({
                "schema": "qou-rust-constant-provenance-baseline/v1",
                "note": "Tolerated backlog of hand-typed CODATA/AME/q0 literals in Rust (issue #11247). "
                        "Drains only; scripts/rust-constant-provenance-check.py --baseline blocks new ones.",
                "entries": sorted(list(k) for k in now)}, indent=1) + "\n")
            print(f"baseline written: {len(now)} entries ({len(gone)} drained)")
            return 0
        for f in new:
            print(f"NEW {f['file']}:{f['line']}: [{f['kind']}] {f['message']}")
        print(f"{len(found)} finding(s), {len(base)} in baseline, {len(new)} new, {len(gone)} drained"
              + (" -- run with --baseline --write-baseline to record the drain" if gone else ""))
        return 1 if new else 0
    if a.json:
        print(json.dumps(found, indent=1))
    else:
        for f in found:
            print(f"{f['file']}:{f['line']}: [{f['kind']}] {f['message']}")
        kinds = {}
        for f in found:
            kinds[f["kind"]] = kinds.get(f["kind"], 0) + 1
        print(f"\n{len(found)} finding(s): " + ", ".join(f"{k} {v}" for k, v in sorted(kinds.items()))
              if found else "no hand-typed measured values, q0 literals or unlinked sources")
    return 1 if (a.strict and found) else 0


if __name__ == "__main__":
    sys.exit(main())
