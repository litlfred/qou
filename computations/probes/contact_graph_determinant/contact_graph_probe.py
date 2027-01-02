"""Per-nucleus contact-graph determinant candidates (A=3..8). mpf only, scope (a), nothing wired."""
from qou_substrate.witness import _mpf_strict_json_default
from qou_substrate.witness import q0_stamped  # noqa: E402
import os, sys, json, random
H = os.path.dirname(os.path.abspath(__file__)); TL = os.path.join(H, "..", "edge_share_triangle_count")
sys.path.insert(0, TL)
from tl_core import *   # brings mp, zD, ev, run, letter, tau, ident (tl_core sets precision)
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)  # same N tl_core/common set at import; explicit and above the constants
from mpmath import matrix, det
MY = H
lz = mp.log(zD)
def word_tau(E, n): return run([(u, v) for u, v in E], n)
rows = json.load(open(os.path.join(MY, "..", "binding_error_budget", "rows_cache.json")))["rows"]
F = lambda x: mp.mpf(str(x))
out = {"graphs": {}, "errors": {}}
X = {"T": {}, "D1": {}, "D2": {}}
for A in range(3, 9):
    comp = ev.complex_for_a(A)
    E = sorted({(min(u, v), max(u, v)) for u, v, _ in comp["edge_caps"]}, key=lambda e: (e[1], e[0]))
    ne = len(E); nt = len({tuple(sorted(t[:3])) for t in comp["tri_caps"]})
    t0 = word_tau(E, A); x1 = mp.log(abs(t0)) / (ne * lz)
    xs = []
    for name, order in [("rev", list(reversed(E)))] + [(f"rnd{s}", random.Random(s).sample(E, ne)) for s in range(6)]:
        xs.append(mp.log(abs(word_tau(order, A))) / (ne * lz))
    L = matrix(A, A)
    for u, v in E:
        L[u, u] += 1; L[v, v] += 1; L[u, v] -= 1; L[v, u] -= 1
    kappa = det(L[1:A, 1:A]) if A > 1 else 1
    x2 = (mp.mpf(A - 1) * lz + mp.log(kappa)) / (ne * lz)
    X["T"][A] = mp.mpf(nt) / ne; X["D1"][A] = x1; X["D2"][A] = x2
    spread = (max(xs + [x1]) - min(xs + [x1]))
    out["graphs"][A] = {"n_e": ne, "n_t": nt, "kappa": mp.nstr(kappa, 8), "x_T": mp.nstr(X["T"][A], 8), "x1_default": mp.nstr(x1, 8),
        "x1_orders": [mp.nstr(v, 6) for v in xs], "x1_spread_rel": mp.nstr(spread / abs(x1), 4) if x1 != 0 else None, "x2": mp.nstr(x2, 8)}
    print(A, out["graphs"][A], flush=True)
def err(arm):
    e = []
    for r in rows:
        A = r["Z"] + r["N"]
        if A < 3 or A > 8: continue
        x = X[arm][A]
        b = zD ** x * F(r["edge_unc"]) + F(r["face"]) + F(r["tet"]) + F(r["hinge"]) - F(r["Cc"]) + F(r["shell"])
        Ba = F(r["Bame"]); e.append((A, (b - Ba) / Ba))
    return e
for arm in X:
    e = err(arm)
    out["errors"][arm] = {"n": len(e), "mean_abs_pct": mp.nstr(100 * mp.fsum(abs(v) for _, v in e) / len(e), 4),
        "by_A_signed_pct": {str(A): mp.nstr(100 * mp.fsum(v for a, v in e if a == A) / sum(1 for a, _ in e if a == A), 4) for A in range(3, 9) if any(a == A for a, _ in e)}}
    print(arm, out["errors"][arm])
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped(out, "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
json.dump(_payload, open(os.path.join(MY, "contact-graph.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
