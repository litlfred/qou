#!/usr/bin/env python3
"""4He under port rule P1 on the corpus Tait route (PREREGISTRATION.md Amendment 2)."""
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
TAIT = [(1, 2, 3), (2, 5, 6), (2, 1, 7), (3, 8, 9), (3, 4, 10), (3, 0, 11)]
AME_HE4 = Fraction(str(_cc.AME_B_HE4_MEV_VALIDATION))  # AME2020, comparison only
def tbond(a, b, var):
    over = var == "over"; gs = list(range(a, b - 1))
    return [("S" if over else "I", g) for g in gs] + [("E", b - 1)] + [("I" if over else "S", g) for g in reversed(gs)]
def word(order, var, bonded=True):
    after = [[] for _ in range(4)]
    if bonded:
        for blk, a, b in TAIT: after[blk] += tbond(a, b, var)
    w = []
    for k, ch in enumerate(order):
        w += {"v": B.v3_at, "p": B.proton, "n": B.neutron, "1": lambda k: []}[ch](3 * k) + after[k]
    return w
rep = B.TwoRow(12)
def ratio(order, var): return rep.trace(word(order, var)) / rep.trace(word(order, var, False))
def inv(p): return sum(1 for i in range(4) for j in range(i+1, 4) if p[i] > p[j])
out = {}
for var in ("over", "under"):
    print("R1 bare", var, B.fmt(-ratio("1111", var).log()/two.log(), 14), flush=True)
cache = {}
for var in ("over", "under"):
    for order in set("".join(x) for x in itertools.permutations("ppnn")):
        cache[(order, var)] = ratio(order, var)
        print("  ", var, order, "L/ln[2] =", B.fmt(-cache[(order, var)].log()/two.log(), 10), flush=True)
    for arm in ("primary", "uniform"):
        num = 0; den = 0
        for p in itertools.permutations(range(4)):
            order = "".join("ppnn"[i] for i in p)
            w = q ** (2 * inv(p)) if arm == "primary" else flint.arb(1)
            num += w * cache[(order, var)]; den += w
        r = num / den
        L = float((-r.log()/two.log()).mid()); Bv = float((-E0 * r.log()).mid())
        out[f"{var}_{arm}"] = {"L_over_ln2": L, "B_MeV": Bv}
        print(f"4He {var:5s} {arm:8s} L/ln[2] = {L:.6f}  B = {Bv:.4f} MeV (AME {float(AME_HE4):.3f}, {float(100*(Fraction(Bv)-AME_HE4)/AME_HE4):+.2f} %)", flush=True)
(HERE / "he4_port_rule.out.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default) + "\n")
