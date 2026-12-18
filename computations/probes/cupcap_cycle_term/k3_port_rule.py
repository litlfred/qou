#!/usr/bin/env python3
"""K3 under port rule P1 (PREREGISTRATION.md Amendment 1). arb at 200 bits via the Dec 7 two-row engine."""
from fractions import Fraction
import itertools, json, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "bond_word_cupcap"))
import flint, bond_word_cupcap_probe as B
sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "substrate")); import codata_constants as _cc  # canonical AME2020 accessor
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
flint.ctx.prec = 200
q = B.q; two = q + 1/q; E0 = B.E0T
def tbond(a, b, var):
    over = var == "over"; gs = list(range(a, b - 1))
    return [("S" if over else "I", g) for g in gs] + [("E", b - 1)] + [("I" if over else "S", g) for g in reversed(gs)]
def word(order, a, b, var, bonded=True):
    w = []
    for k, ch in enumerate(order):
        w += {"v": B.v3_at, "p": B.proton, "n": B.neutron, "1": lambda k: []}[ch](3 * k)
        if bonded and k == 1: w += [("E", 2)]
        if bonded and k == 2: w += [("E", 5)] + tbond(a, b, var)
    return w
rep = B.TwoRow(9)
AME = {"3H": Fraction(str(_cc.AME_B_TRITIUM_MEV_VALIDATION)), "3He": Fraction(str(_cc.AME_B_HE3_MEV_VALIDATION))}  # AME2020, comparison only
def ratio(order, a, b, var):
    return rep.trace(word(order, a, b, var)) / rep.trace(word(order, a, b, var, False))
def inv(p): return sum(1 for i in range(3) for j in range(i+1, 3) if p[i] > p[j])
out = {}
print("Q1 bare (L/ln[2]):")
for a, b in itertools.product((0, 1), (7, 8)):
    for var in ("over", "under"):
        r = ratio("111", a, b, var); print(f"  a={a} b={b} {var:5s}", B.fmt(-r.log()/two.log(), 14))
for nuc, ref in (("3H", "pnn"), ("3He", "ppn")):
    for var in ("over", "under"):
        for arm in ("primary", "uniform"):
            num = 0; den = 0
            for p in itertools.permutations(range(3)):
                order = "".join(ref[i] for i in p)
                w = q ** (2 * inv(p)) if arm == "primary" else flint.arb(1)
                rs = sum((ratio(order, a, b, var) for a, b in itertools.product((0, 1), (7, 8))), flint.arb(0)) / 4
                num += w * rs; den += w
            Bv = float((-E0 * (num / den).log()).mid())
            out[f"{nuc}_{var}_{arm}"] = Bv
            print(f"{nuc:4s} {var:5s} {arm:8s} B = {Bv:.6f} MeV (AME {float(AME[nuc])}, {float(100*(Fraction(Bv)-AME[nuc])/AME[nuc]):+.2f} %)", flush=True)
for var in ("over", "under"):
    print(f"Q3 {var}: B(3He)-B(3H) = {out[f'3He_{var}_primary']-out[f'3H_{var}_primary']:+.4f} MeV")
print("per-order detail (over, strand-averaged L/ln[2]):")
for order in ("ppn", "pnp", "npp", "pnn", "npn", "nnp"):
    rs = sum((ratio(order, a, b, "over") for a, b in itertools.product((0, 1), (7, 8))), flint.arb(0)) / 4
    print(" ", order, B.fmt(-rs.log()/two.log(), 10))
(HERE / "k3_port_rule.out.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default) + "\n")
