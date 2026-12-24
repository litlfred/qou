"""Quartet-count shape test of PREREGISTRATION.md. Exact rationals for R/A and R/n_q (R from the 70-digit cache)."""
import json, os
from fractions import Fraction as Fr
from statistics import median
H = os.path.dirname(os.path.abspath(__file__))
c = json.load(open(os.path.join(H, "..", "binding_error_budget", "rows_cache.json")))
bands = [(2, 20), (21, 40), (41, 60), (61, 100), (101, 150), (151, 300)]
ibins = [("I<0.05", Fr(-1), Fr(1, 20)), ("0.05-0.15", Fr(1, 20), Fr(3, 20)), ("I>=0.15", Fr(3, 20), Fr(2))]
out = {"bands": {}}
for lo, hi in bands:
    b = {}
    for nm, ilo, ihi in ibins:
        rA, rq = [], []
        for r in c["rows"]:
            Z, N = r["Z"], r["N"]; A = Z + N
            if not (lo <= A <= hi): continue
            I = Fr(N - Z, A)
            if not (ilo <= I < ihi): continue
            e, f, t, h, C, sh, B = (Fr(r[k]) for k in ("edge_unc", "face", "tet", "hinge", "Cc", "shell", "Bame"))
            R = B - (e / 2 + f + t + h - C + sh)
            nq = min(Z // 2, N // 2)
            rA.append(R / A)
            if nq > 0: rq.append(R / nq)
        if len(rA) >= 5 and len(rq) >= 5:
            b[nm] = {"n": len(rA), "R_per_A": float(median(rA)), "R_per_nq": float(median(rq))}
    S = {}
    if len(b) >= 2:
        for k in ("R_per_A", "R_per_nq"):
            v = [x[k] for x in b.values()]
            S[k] = max(v) / min(v) - 1 if min(v) > 0 else None
    out["bands"][f"{lo}-{hi}"] = {"bins": b, "spread": S}
from qou_substrate.constants import q_at as _q_at_stamp
out["q0Anchor"] = "proton"
out["q0Value"] = str(_q_at_stamp(50))
def _str_f64(o):
    if isinstance(o, bool): return o
    if isinstance(o, float): return str(o)
    if isinstance(o, dict): return {k: _str_f64(v) for k, v in o.items()}
    if isinstance(o, list): return [_str_f64(v) for v in o]
    return o
json.dump(_str_f64(out), open(os.path.join(H, "quartet-count-shape.witness.json"), "w"), indent=1)
for k, v in out["bands"].items(): print(k, v)
