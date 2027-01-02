#!/usr/bin/env python3
"""Plan where every Lean module of the `qou` package belongs (epic qou-tcvs).

Owner ruling 2026-12-28 (docs/coordination/owner-rulings.md): the Lean package
tree is the main hierarchy. `MathlibContrib` keeps Mathlib's areas; theme
packages extend them; papers keep only their own model. This script proposes,
for each module, a target package and a new module name, and says why.

A module is CORE when it is free of model vocabulary, has no `sorry`, and every
module it imports is core or comes from Mathlib (a fixpoint over the import
graph). Everything else stays in its paper. The vocabulary test is a first cut:
each module still gets a content read when it moves.

Usage:
    python3 scripts/lean-placement-plan.py            # summary on stdout
    python3 scripts/lean-placement-plan.py --write    # also writes
        docs/coordination/lean-placement-plan.json
    python3 scripts/lean-placement-plan.py --theme ElectricalNetworks
        # list the modules of one target, old -> new
"""
from __future__ import annotations

import argparse
import collections
import json
import os
import re
import sys

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
LEAN = os.path.join(REPO, "folio", "quantum-observable-universe", "lean")
OUT = os.path.join(REPO, "docs", "coordination", "lean-placement-plan.json")

LIBS = ["MathlibExt", "QCalculus", "TwistedFrobeniusHopf", "ToricConicOpt",
        "CompactQuantumMetrics", "HeckeTemperleyLieb", "BraidKnotOctonion", "ElectricalNetworks", "QOU"]
CORE_LIBS = set(LIBS) - {"QOU"}
# Prefixes inside QOU that were always meant as core (Mathlib extensions).
CORE_PREFIXES = ("QOU.MathlibExt", "QOU.Transcendental.MathlibExt")
# Modules the owner assigns to the paper even though the vocabulary test calls
# them core: the 17 QOU-specific network modules (volume-structure card,
# 2026-12-28, option C). Their target is QOU.Electrical.<name>. Those already
# moved live under QOU.Electrical (PAPER_PREFIXES); the rest stay at their
# current path until their strangler debt is cleared, because moving them into
# QOU/ would add new strangler crossings to the paper tree (bean qou-en17).
PAPER_PREFIXES = ("QOU.Electrical.",)
_EN = ("TetFlipWindow MarkovKron MarkovKronBlock "
       "MarkovKronLadder TopologicalFoldingRebound CartanMaxwellContinuumLimit "
       "ConstructiveStrataClassification").split()
PAPER_MODULES = {"MathlibExt.Electrical." + u: "QOU.Electrical." + u for u in _EN}
PAPER_MODULES["ToricConicOpt.ElectricalCollisionSaddle"] = "QOU.Electrical.ElectricalCollisionSaddle"
# MathlibContrib is a base library too: a module that imports an already moved
# module directly (not through its qou shim) is not held back for it (owner
# note 2026-12-29 19:02Z).
BASE_ROOTS = {"Mathlib", "MathlibContrib", "Lean", "Init", "Std", "Aesop", "Batteries", "Qq",
              "ProofWidgets", "ImportGraph", "Plausible", "LeanSearchClient"}

# Theme packages (draft 3 of the hierarchy). First match wins.
THEMES = [
    ("ElectricalNetworks", r"Electrical|IharaBass|WeightedGraph"),
    ("RandomWalks", r"LatticeGreen|Kesten|Watson|FccMadelung"),
    ("ConicOptimization", r"^ToricConicOpt\b"),
    ("OperatorAlgebras", r"^CompactQuantumMetrics\b|Rieffel|FourDCalculus|GNS|Bicommutant"),
    ("HomologicalAlgebra", r"DGBimodule|LieCohomology|Koszul"),
    ("ComplexGeometry", r"CompactSurface|RiemannSurface|RiemannSphere|Meromorphic|Dolbeault|Dbar|"
                        r"LineResidue|ReebFlow|PrincipalBundle|Cech"),
    ("LowDimTopology", r"BraidKnotOctonion\.Topology\.PL|PLPolygonal|Braid|Knot|Link(?!ing)|Jones|Skein|"
                       r"Writhe|Linking|Khesin|Mobius|Reidemeister|Alexander|Vassiliev|MilnorTriple|"
                       r"TorusKnot|TwistKnot|Seifert|AnnularSkein|OneLoop|RozanskyOhtsuki|Kashaev|"
                       r"MurakamiYokota|FigureEight|Tetrahedr|IdealSimplex|IdealVolume|AngleStructure|"
                       r"AngledGluing|Hyperbolic|Cusp|Gromov|Bloch|Lobachevsky|Schlafli|KanComplex|"
                       r"SingularKan|TopologicalHorn|SingularPi|SingularLoops|PathClass|PathFibration|"
                       r"EdgeLoops|PlusFundamental|PlusHomology|PlusCovering|Covering|ConeCover|"
                       r"ExcisionGluing|SurfaceCover|^BraidKnotOctonion\b"),
    ("QuantumAlgebra", r"Hecke|TemperleyLieb|Hopf|Frobenius|Comodule|Antipode|Bialgebra|Quantum|KLR|"
                       r"Crystal|PBW|MisraMiwa|SixJ|Casimir|SchurWeyl|SkewHowe|MixedTensor|Yokonuma|"
                       r"Markov|Plancherel|AistonMorton|ModularBranching|Tilting|ModifiedTrace|KZ|"
                       r"Cluster|Iwahori|ArikiKoike|Drinfeld|Octonion|^TwistedFrobeniusHopf\b|"
                       r"^HeckeTemperleyLieb\b"),
    ("ArithmeticGeometry", r"Curve|FunctionField|FunctionPoints|ConstantField|RiemannRoch|RiemannHurwitz|"
                           r"Hyperelliptic|HasseWeil|WeilLower|WeilForm|Stepanov|Bombieri|Plucker|"
                           r"ProjectiveZeros|BostConnes|Stickelberger|GrossKoblitz|Padic|Coleman|Zeta|"
                           r"Selberg|Eisenstein|Cyclotomic|Roth|Siegel|GelfondSchneider|HermiteLindemann"),
    ("QSeries", r"^QCalculus\b|QCalculus|Habiro|QGamma|QBorel|QExponential|QEuler|QDiff|QAlien|QHolonomic|"
                r"QPochhammer|Polylog|Dilog|Faddeev|Alien|Gevrey|BirkhoffGuenther|GaussPoly|Heun|Theta"),
]
AREAS = ["Algebra", "RingTheory", "LinearAlgebra", "GroupTheory", "RepresentationTheory",
         "FieldTheory", "NumberTheory", "Analysis", "MeasureTheory", "Probability", "Topology",
         "AlgebraicTopology", "Geometry", "AlgebraicGeometry", "CategoryTheory", "Combinatorics",
         "Data", "Order", "Logic", "SetTheory", "Dynamics", "Computability"]
WEAK_AREAS = {"Tactic", "Data", "Order", "Logic", "Init", "Util", "Lean", "Mathport"}

VOCAB = re.compile(
    r"proton|neutron|nucleon|electron|muon|positron|photon|gluon|quark|lepton|hadron|meson|pion|"
    r"boson|fermion(?!ic)|neutrino|MeV|GeV|binding|nucle|isotope|deuteron|alpha_?em|fine.?structure|"
    r"CODATA|AME|PDG|q₀|q0|aether|substrate|observable|mass|calibrat|CAL-|Bring|Borromean|confine|"
    r"eightfold|colour|color|Q_?β|QBeta|beta.?decay|spacetime|gravity|cosmolog|Planck|particle|"
    r"vacuum|brane|universe|transcription|Standard ?Model|Yukawa|Koide|Weinberg|CKM|isospin|helicity",
    re.I)
AXIOM = re.compile(r"^\s*(?:private\s+|protected\s+)?axiom\s", re.M)
# Modules held in qou although the tests call them core, with the reason.
HOLD = {
    "QOU.MassTheory.GammaGammaIsospinChannel":
        "declares six names that QOU.Core.GammaGammaIsospinChannel also declares",
    "QOU.MassTheory.S5So3WLambdaLift":
        "declares QOU.MassTheory.reweight_is_coefficient_ratio, as does S5So3GeometricWLambda",
    "BraidKnotOctonion.spectral_sequence_h3_explicit":
        "declares QOU.BraidKnot.inversionCount, as does sorting_color_energy with another type; "
        "the two cannot be imported together until one is renamed",
}
COMMENT = re.compile(r"--[^\n]*|/-.*?-/", re.S)


def strip(src: str) -> str:
    return COMMENT.sub("", src)


def load():
    mods = {}
    for lib in LIBS:
        for dp, _, fs in os.walk(os.path.join(LEAN, lib)):
            for f in fs:
                if f.endswith(".lean"):
                    p = os.path.join(dp, f)
                    mods[os.path.relpath(p, LEAN)[:-5].replace(os.sep, ".")] = p
        if os.path.exists(os.path.join(LEAN, lib + ".lean")):
            mods[lib] = os.path.join(LEAN, lib + ".lean")
    src = {m: open(p, errors="ignore").read() for m, p in mods.items()}
    imp = {m: re.findall(r"^import\s+([\w.]+)", s, re.M) for m, s in src.items()}
    return mods, src, imp


def classify(mods, src, imp):
    body = {m: strip(s) for m, s in src.items()}
    def clean(m):
        b = re.sub(r"^(namespace|end|open|section)\b.*$", "", body[m], flags=re.M)
        return not re.search(r"\bsorry\b", body[m]) and not VOCAB.search(b)
    core = {m for m in mods if m.split(".")[0] in CORE_LIBS or m.startswith(CORE_PREFIXES) or clean(m)}
    core = {m for m in core if not re.search(r"\bsorry\b", body[m]) and not AXIOM.search(body[m])}
    core -= set(HOLD)
    # An import shim left by a move re-exports MathlibContrib; its target name may carry
    # words the vocabulary test flags, but nothing in it is model content.
    core |= {m for m in mods if re.fullmatch(r"\s*import\s+MathlibContrib\.\S+\s*", body[m])}
    changed = True
    while changed:
        changed = False
        for m in list(core):
            for x in imp[m]:
                if x.split(".")[0] in BASE_ROOTS:
                    continue
                if x not in core:
                    core.discard(m)
                    changed = True
                    break
    return core


def area(m, imp, mods, memo):
    if m in memo:
        return memo[m]
    memo[m] = collections.Counter()
    c = collections.Counter()
    for x in imp[m]:
        if x.startswith(("Mathlib.", "MathlibContrib.")):
            a = x.split(".")[1]
            c[a] += 1 if a in WEAK_AREAS else 3
        elif x in mods:
            for k, v in area(x, imp, mods, memo).items():
                c[k] += v / 4
    memo[m] = c
    return c


def rest_of(m: str) -> list[str]:
    p = m.split(".")
    if m.startswith("QOU.Transcendental.MathlibExt."):
        return ["Analytic"] + p[3:]
    if m.startswith("QOU.Transcendental."):
        return ["Analytic"] + p[2:]
    if m.startswith("QOU.MathlibExt."):
        return p[2:]
    if m.startswith("QOU."):
        return p[1:]
    return p[1:] if len(p) > 1 else p


def plan():
    mods, src, imp = load()
    core = classify(mods, src, imp)
    memo = {}
    rows = {}
    for m in sorted(mods):
        cur_lib = m.split(".")[0]
        if "(import shim)" in src[m] and len(imp[m]) == 1 and not re.sub(r"^import\s+\S+\s*$", "", strip(src[m]), flags=re.M).strip():
            rows[m] = {"lib": cur_lib, "target": "shim", "new": imp[m][0],
                       "why": "import shim left at the old path by a theme move"}
            continue
        if m.startswith(PAPER_PREFIXES):
            rows[m] = {"lib": cur_lib, "target": "QOU", "new": m,
                       "why": "paper: QOU model content (volume-structure card, 2026-12-28)"}
            continue
        if m in PAPER_MODULES:
            rows[m] = {"lib": cur_lib, "target": "QOU", "new": PAPER_MODULES[m],
                       "why": "paper: QOU model content (volume-structure card, 2026-12-28); held at its current path until its strangler debt is cleared"}
            continue
        if "." not in m:
            rows[m] = {"lib": cur_lib, "target": "QOU", "new": m,
                       "why": "Lake library root: stays with its package in qou"}
            continue
        if m in HOLD:
            rows[m] = {"lib": cur_lib, "target": "QOU", "new": m, "why": HOLD[m]}
            continue
        if m not in core:
            why = "axiom" if AXIOM.search(strip(src[m])) else "sorry" if re.search(r"\bsorry\b", strip(src[m])) else (
                "imports a paper module" if any(x in mods and x not in core for x in imp[m])
                else "model vocabulary")
            rows[m] = {"lib": cur_lib, "target": "QOU", "new": m, "why": why}
            continue
        target = None
        for name, rx in THEMES:
            if re.search(rx, m):
                target = name
                break
        rest = rest_of(m)
        if target is None:
            c = area(m, imp, mods, memo)
            a = max(c, key=c.get) if c else "Data"
            a = a if a in AREAS else "Data"
            target = "MathlibContrib"
            new = ".".join(["MathlibContrib", a] + rest)
        else:
            # Themes are folders inside the one MathlibContrib package (owner card 2026-12-29).
            new = ".".join(["MathlibContrib", target] + rest)
        segs = new.split(".")
        new = ".".join(x for i, x in enumerate(segs) if i == 0 or x != segs[i - 1])
        rows[m] = {"lib": cur_lib, "target": target, "new": new,
                   "why": "core library" if cur_lib in CORE_LIBS else "model-free closure"}
    # Collisions: two modules proposed the same new name.
    seen = collections.defaultdict(list)
    shipped = {r["new"] for r in rows.values() if r["target"] == "shim"}
    for m, r in rows.items():
        if r["target"] != "shim":
            seen[r["new"]].append(m)
    for new in shipped:  # a name already shipped in MathlibContrib is taken
        if new in seen:
            seen[new].insert(0, "(shipped)")
    for new, ms in seen.items():
        if len(ms) > 1:
            for i, m in enumerate(sorted(ms, key=lambda x: x != "(shipped)")):
                if i and m != "(shipped)":
                    rows[m]["new"] = new + "_" + rows[m]["lib"]
                    rows[m]["collision"] = sorted(ms)
    return rows, imp


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--write", action="store_true")
    ap.add_argument("--theme")
    a = ap.parse_args()
    rows, imp = plan()
    if a.theme:
        for m, r in rows.items():
            if r["target"] == a.theme:
                print(m, "->", r["new"])
        return 0
    by = collections.Counter(r["target"] for r in rows.values())
    from_qou = collections.Counter(r["target"] for r in rows.values()
                                   if r["lib"] == "QOU" and r["target"] != "QOU")
    up = collections.Counter(r["lib"] for r in rows.values()
                             if r["lib"] != "QOU" and r["target"] == "QOU")
    print(f"modules {len(rows)}")
    for t, n in by.most_common():
        print(f"  {t:22s} {n:6d}   from the QOU paper library: {from_qou.get(t, 0)}")
    print("core-library modules that must stay with the paper (they import model code or carry sorry):")
    for lib, n in up.most_common():
        print(f"  {lib:22s} {n}")
    print("collisions renamed:", sum("collision" in r for r in rows.values()))
    if a.write:
        json.dump({"$schema": "lean-placement-plan/v1",
                   "rule": "docs/coordination/owner-rulings.md 2026-12-28, 2026-12-29 (theme folders); epic qou-tcvs",
                   "modules": rows}, open(OUT, "w"), indent=1, ensure_ascii=False)
        print("wrote", os.path.relpath(OUT, REPO))
    return 0


if __name__ == "__main__":
    sys.exit(main())
