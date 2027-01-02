#!/usr/bin/env python3
"""Naming audit for the MathlibContrib package (epic qou-tcvs; owner 2026-12-29).

Owner, verbatim: "that should be a QA audit = tidy, organized names w/ approparite
smenatic grouping". Modules moved out of qou into litlfred/mathlib4 `MathlibContrib`
must be named the way Mathlib would name them: a Mathlib area, then a mathematical
topic folder, then an UpperCamelCase file, with no trace of the paper that wrote them.

Each module of the pinned source (scripts/lib/mathlib_contrib_src.py) is checked:

  paper-folder   a folder is a qou paper chapter or a qou bucket (MassTheory, Nuclear,
                 StandardModel, Core, Analytic, ...), not a mathematical topic
  model-word     a folder or file name carries a model word as a whole token (proton,
                 mass, binding, colour, Q_beta, ...; MODEL_WORDS)
  file-case      the file name is not UpperCamelCase (Mathlib file names are)
  doubled        two adjacent path segments are the same word
  qou-namespace  the file declares a `QOU` namespace (Mathlib-style namespaces only)
  catch-all      the module sits in the fallback area `Data` although it imports nothing
                 from `Mathlib.Data`: the area was a default, not a grouping
  flat-folder    a folder holds more than FLAT files directly: too many to read as one
                 topic, so it needs topic subfolders (reported per folder)

Modes
  (default)  counts per check, and the worst folders
  --list C   every finding of check C
  --write    write the drain-only baseline docs/audits/mathlib-contrib-naming-baseline.json
  --check    exit 1 on a finding that is not in the baseline (NEW), or a baseline entry
             that no longer fires (GONE: drop it). New moves must arrive tidy.
  --json     findings as JSON on stdout

The baseline only shrinks. Never add an entry to it by hand to pass --check: rename the
module instead (scripts/lean-placement-plan.py proposes names that pass this audit).
"""
from __future__ import annotations

import collections
import importlib.util
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
BASELINE = ROOT / "docs/audits/mathlib-contrib-naming-baseline.json"
FLAT = 60
sys.path.insert(0, str(ROOT / "scripts/lib"))
import mathlib_contrib_src as CONTRIB  # noqa: E402

_spec = importlib.util.spec_from_file_location("plan", ROOT / "scripts/lean-placement-plan.py")
_plan = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(_plan)
strip = _plan.strip
# Model words, matched against the CamelCase / snake_case TOKENS of a name (so `Frame`
# is not `AME`, and `Massey` is not `mass`). Bring's curve is classical mathematics and
# is not on the list.
MODEL_WORDS = frozenset("""
proton protons neutron neutrons nucleon nucleons nucleus nuclear nuclei electron muon
positron photon photons gluon gluons quark quarks lepton leptons hadron hadrons meson
mesons pion pions boson bosons fermion fermions neutrino neutrinos mev gev binding
isotope isotopes deuteron codata ame pdg aether substrate mass masses calibration
borromean confinement confining eightfold colour color qbeta spacetime gravity cosmology
cosmological planck particle particles vacuum brane universe universes transcription
yukawa koide weinberg ckm isospin helicity standardmodel decay
""".split())
TOKEN = re.compile(r"[A-Z]+(?=[A-Z][a-z]|\d|_|$)|[A-Z]?[a-z]+|\d+")


def model_words(name: str) -> list[str]:
    toks = [t.lower() for t in TOKEN.findall(name)]
    joined = {a + b for a, b in zip(toks, toks[1:])}
    return sorted((set(toks) | joined) & MODEL_WORDS)

# Folders that name a qou paper chapter, or a qou-internal bucket, rather than mathematics.
PAPER_FOLDERS = frozenset("""
Analytic Core MassTheory Nuclear StandardModel BraidsAndKnots BringsSurface Observations
FluidDynamics PreTranscription EightfoldWay Confinement LiftingDescent Gravity
QuantumObservableUniverses Molecular QBeta Probes Audit DiscussionReview Electromagnetism
LeastAction MathlibExt Mathlib Chemistry Cosmology Leptons Spacetime Units Interactions
Transcendental MathlibInfra BraidKnot Photon GaugeGroups
BraidKnotOctonion HeckeTemperleyLieb QCalculus ToricConicOpt TwistedFrobeniusHopf
CompactQuantumMetrics Electrical
""".split())
NS_RX = re.compile(r"^\s*namespace\s+(\S+)", re.M)
IMP_RX = re.compile(r"^\s*(?:public\s+)?import\s+([\w.]+)", re.M)
CAMEL = re.compile(r"^[A-Z][A-Za-z0-9]*$")


def scan(mods: dict[str, Path]):
    """Return {check: {key: detail}} with key = module name (or folder for flat-folder)."""
    f = collections.defaultdict(dict)
    direct = collections.Counter()
    for m, p in sorted(mods.items()):
        if m == "MathlibContrib":
            continue
        seg = m.split(".")
        direct[".".join(seg[:-1])] += 1
        folders = seg[1:-1]
        bad = [s for s in folders if s in PAPER_FOLDERS]
        if bad:
            f["paper-folder"][m] = bad
        words = sorted({w for s in seg[1:] for w in model_words(s)})
        if words:
            f["model-word"][m] = words
        if not CAMEL.match(seg[-1]):
            f["file-case"][m] = seg[-1]
        dup = [a for a, b in zip(seg, seg[1:]) if a == b]
        if dup:
            f["doubled"][m] = dup
        src = p.read_text(encoding="utf-8", errors="replace")
        ns = sorted({n for n in NS_RX.findall(strip(src)) if n == "QOU" or n.startswith("QOU.")})
        if ns:
            f["qou-namespace"][m] = ns[:3]
        if len(seg) > 2 and seg[1] == "Data" and not any(
                i.startswith("Mathlib.Data.") for i in IMP_RX.findall(src)):
            f["catch-all"][m] = "Data"
    for d, n in direct.items():
        if n > FLAT:
            f["flat-folder"][d] = n
    return f


def main(argv: list[str]) -> int:
    mods = CONTRIB.modules(ROOT)
    if not mods:
        print("mathlib-contrib-naming-audit: MathlibContrib source unavailable", file=sys.stderr)
        return 2
    f = scan(mods)
    if "--json" in argv:
        json.dump(f, sys.stdout, indent=1, ensure_ascii=False)
        return 0
    if "--list" in argv:
        c = argv[argv.index("--list") + 1]
        for k, v in sorted(f.get(c, {}).items()):
            print(f"{k}  {v}")
        return 0
    flat = {c: sorted(v) for c, v in f.items()}
    if "--write" in argv:
        BASELINE.parent.mkdir(parents=True, exist_ok=True)
        BASELINE.write_text(json.dumps({"schema": "mathlib-contrib-naming/v1",
                                        "flat": FLAT, "findings": flat},
                                       indent=1, ensure_ascii=False) + "\n")
        print(f"wrote {sum(map(len, flat.values()))} findings to {BASELINE.relative_to(ROOT)}")
        return 0
    if "--check" in argv:
        base = json.loads(BASELINE.read_text())["findings"] if BASELINE.exists() else {}
        new = [(c, k) for c, ks in flat.items() for k in ks if k not in set(base.get(c, []))]
        gone = [(c, k) for c, ks in base.items() for k in ks if k not in set(flat.get(c, []))]
        for c, k in new:
            print(f"NEW  {c:14s} {k}  {f[c][k]}")
        for c, k in gone:
            print(f"GONE {c:14s} {k}  (drop it from the baseline)")
        print(f"naming findings {sum(map(len, flat.values()))} "
              f"(baseline {sum(map(len, base.values()))}), new {len(new)}, gone {len(gone)}")
        return 1 if (new or gone) else 0
    print(f"MathlibContrib modules: {len(mods)}")
    for c in ("paper-folder", "model-word", "file-case", "doubled", "qou-namespace",
              "catch-all", "flat-folder"):
        print(f"  {c:14s} {len(f.get(c, {})):5d}")
    worst = sorted(f.get("flat-folder", {}).items(), key=lambda x: -x[1])[:10]
    if worst:
        print("  flattest folders: " + ", ".join(f"{d} ({n})" for d, n in worst))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
