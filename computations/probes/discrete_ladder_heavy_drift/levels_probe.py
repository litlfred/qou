"""Step 1 of PREREGISTRATION.md: single-particle levels of the contact graph, A = 2..270, both operators. mpmath + arb only (no float64).
Writes /tmp/ddhd_levels.json (cache, not committed; 30-digit strings). Usage: python3 levels_probe.py"""
from qou_substrate.witness import _mpf_strict_json_default
import os, sys, json, time
H = os.path.dirname(os.path.abspath(__file__)); COMP = os.path.abspath(os.path.join(H, "..", ".."))
sys.path[:0] = [COMP, os.path.join(COMP, "substrate")]
import mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
import flint
flint.ctx.prec = 140
import tetrahedral_3d_simplicial_binding as T
rows = json.load(open(os.path.join(COMP, "probes", "binding_error_budget", "rows_cache.json")))["rows"]
As = sorted({r["Z"] + r["N"] for r in rows}); pts = T.build_fcc_shell_ordering(max(As))
cache = "/tmp/ddhd_levels.json"; LV = json.load(open(cache)) if os.path.exists(cache) else {}
def levels(A, kind):
    P = pts[:A]; adj = [[0] * A for _ in range(A)]; ne = 0
    for i in range(A):
        for j in range(i + 1, A):
            if sum((a - b) ** 2 for a, b in zip(P[i], P[j])) == 2: adj[i][j] = adj[j][i] = 1; ne += 1
    deg = [sum(r) for r in adj]
    M = [[(12 if kind == "GD" else deg[i]) * (i == j) - adj[i][j] for j in range(A)] for i in range(A)]
    ev = flint.acb_mat(A, A, [M[i][j] for i in range(A) for j in range(A)]).eig(algorithm="approx")
    return ne, deg, sorted(mp.mpf(e.real.mid().str(40, radius=False)) for e in ev)
t0 = time.time()
for A in As:
    if str(A) in LV: continue
    LV[str(A)] = {}
    for kind in ("GD", "GN"):
        ne, deg, lv = levels(A, kind); LV[str(A)][kind] = [mp.nstr(x, 32) for x in lv]; LV[str(A)]["ne"] = ne
        LV[str(A)]["exposed"] = sum(12 - x for x in deg)
    if A % 10 == 0: print("A", A, round(time.time() - t0), flush=True); json.dump(LV, open(cache, "w"), default=_mpf_strict_json_default)
json.dump(LV, open(cache, "w"), default=_mpf_strict_json_default); print("done", round(time.time() - t0))
