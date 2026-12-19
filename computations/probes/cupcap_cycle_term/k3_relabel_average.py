#!/usr/bin/env python3
"""Relabelling-averaged K3 cup-cap term (PREREGISTRATION.md in this folder). Exact R(c) from cycle_term.out.json."""
from fractions import Fraction
import itertools, json
from pathlib import Path
import sympy as sp
import sys
sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "substrate")); import codata_constants as _cc  # canonical AME2020 accessor
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
HERE = Path(__file__).resolve().parent; REPO = HERE.parents[2]
q = sp.symbols("q", positive=True); d = q + 1/q
O = json.loads((HERE / "cycle_term.out.json").read_text())
R = {(m, v): sp.sympify(O[f"R_{m}_{v}"], locals={"q": q}) for m in "vpn" for v in ("over", "under")}
W = json.loads((REPO / "computations" / "gg-hadron-datum-table.witness.json").read_text())["data"]["q0_summary"]
q0 = sp.Float(W["q0"], 50); E0 = sp.Float(W["e0_tower_mev"], 50)
AME = {"3H": Fraction(str(_cc.AME_B_TRITIUM_MEV_VALIDATION)), "3He": Fraction(str(_cc.AME_B_HE3_MEV_VALIDATION))}  # AME2020, comparison only
REF = {"3H": "pnn", "3He": "ppn"}
def inv(p): return sum(1 for i in range(3) for j in range(i+1, 3) if p[i] > p[j])
out = {}
for nuc, ref in REF.items():
    for var in ("over", "under"):
        for arm in ("primary", "uniform"):
            num = 0; den = 0
            for p in itertools.permutations(range(3)):
                w = q**(2*inv(p)) if arm == "primary" else sp.Integer(1)
                num += w * R[(ref[p[1]], var)]; den += w
            Rbar = sp.simplify(num/den)
            ratio = (Rbar / d**3).subs(q, q0)
            B = sp.N(-E0 * sp.log(ratio), 12)
            out[f"{nuc}_{var}_{arm}"] = float(B)
            print(f"{nuc:4s} {var:5s} {arm:8s} B = {B} MeV  (AME {float(AME[nuc])}, miss {float((B-sp.Rational(AME[nuc].numerator, AME[nuc].denominator))/sp.Rational(AME[nuc].numerator, AME[nuc].denominator)*100):+.2f} %)")
bare = sp.N(-E0*sp.log((1/d**3).subs(q, q0)), 12); print("P0 bare:", bare, "MeV = 3 E0 ln[2]")
for var in ("over","under"):
    print(f"P2 {var}: B(3He) - B(3H) = {out[f'3He_{var}_primary']-out[f'3H_{var}_primary']:+.4f} MeV (primary)")
    print(f"P1 {var}: primary vs uniform 3H {100*(out[f'3H_{var}_primary']/out[f'3H_{var}_uniform']-1):+.3f} %, 3He {100*(out[f'3He_{var}_primary']/out[f'3He_{var}_uniform']-1):+.3f} %")
(HERE / "k3_relabel_average.out.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default) + "\n")
