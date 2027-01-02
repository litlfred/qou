"""Potts/bracket exponent D3 on production contact graphs, A=3..8. mpf only, scope (a), nothing wired."""
from qou_substrate.witness import q0_stamped  # noqa: E402
import os, sys, json
H = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(H, "..", "edge_share_triangle_count"))
from tl_core import *   # mp, zD, ev, set_compute_dps(30)
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)  # same N tl_core/common set at import; explicit and above the constants
from qou_substrate.constants import q_at
from collections import Counter
q = q_at(30); d2 = q + 1 / q; Q = d2 ** 2; w = -q * d2; lz = mp.log(zD)
rows = json.load(open(os.path.join(H, "..", "binding_error_budget", "rows_cache.json")))["rows"]
F = lambda x: mp.mpf(str(x))
def comps(A, E, mask):
    p = list(range(A))
    def f(x):
        while p[x] != x: p[x] = p[p[x]]; x = p[x]
        return x
    k = A
    for i, (u, v) in enumerate(E):
        if mask >> i & 1:
            a, b = f(u), f(v)
            if a != b: p[a] = b; k -= 1
    return k
X = {}; out = {"graphs": {}}
for A in range(3, 9):
    comp = ev.complex_for_a(A)
    E = sorted({(min(u, v), max(u, v)) for u, v, _ in comp["edge_caps"]}, key=lambda e: (e[1], e[0]))
    ne = len(E); cnt = Counter()
    for m in range(1 << ne): cnt[(comps(A, E, m), bin(m).count("1"))] += 1
    Z = mp.fsum(n * Q ** k * w ** s for (k, s), n in cnt.items())
    D = abs(d2 ** (A - 1) * q ** (-mp.mpf(ne) / 2) * Z)
    X[A] = mp.log(D) / (ne * lz)
    out["graphs"][A] = {"n_e": ne, "Z_sign": int(mp.sign(Z)), "ln_absD": mp.nstr(mp.log(D), 8), "x3": mp.nstr(X[A], 8)}
    print(A, out["graphs"][A], flush=True)
e = []
for r in rows:
    A = r["Z"] + r["N"]
    if 3 <= A <= 8:
        b = zD ** X[A] * F(r["edge_unc"]) + F(r["face"]) + F(r["tet"]) + F(r["hinge"]) - F(r["Cc"]) + F(r["shell"])
        Ba = F(r["Bame"]); e.append((A, (b - Ba) / Ba))
out["mean_abs_pct"] = mp.nstr(100 * mp.fsum(abs(v) for _, v in e) / len(e), 4); out["n"] = len(e)
out["by_A_signed_pct"] = {str(A): mp.nstr(100 * mp.fsum(v for a, v in e if a == A) / sum(1 for a, _ in e if a == A), 4) for A in range(3, 9) if any(a == A for a, _ in e)}
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped(out, "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
json.dump(_payload, open(os.path.join(H, "potts.witness.json"), "w"), indent=1); print(out["mean_abs_pct"], out["by_A_signed_pct"])
