"""Re-run one LP producer with every operator-selection LP on the exact simplex.

Bean qou-augu; audit docs/audits/2026-12-26-zero-net-dual-witnesses.md.

For each call of pyhecke's solve_operator_selection_lp it forces
backend="exact" (rational simplex with a KKT certificate) and records, in
exact rationals read from the inputs: the size d, whether the cost t is
row 0 of G, symmetry, the rank of G, and for each radical vector v of G its
coordinate sum and t.v. Then it records the exact y0 and y.

y0 = 0 is forced whenever some radical v has sum(v) != 0 and t.v = 0
(Lean: QOU.ParticleInteractions.y_0_eq_zero_of_cost_perp_radical).

Usage, in a scratch worktree, because the producer rewrites its witness:
  PYTHONPATH=computations:tools/pyhecke/python:tools/qou-substrate/python:computations/substrate \
    python3 scripts/zero-net-dual-exact-audit.py computations/<producer>.py out.json
"""
import sys, runpy, functools, json, os
from fractions import Fraction
import pyhecke.lp_dual_solver as L
from pyhecke.exact_simplex import to_fraction
_orig = L.solve_operator_selection_lp
CALLS = []
def rows(t, G):
    t_l = t.tolist() if hasattr(t, "tolist") else list(t)
    G_l = G.tolist() if hasattr(G, "tolist") else [list(r) for r in G]
    return [to_fraction(x) for x in t_l], [[to_fraction(x) for x in r] for r in G_l]
def classify(t, G):
    d = len(t)
    row0 = t == G[0]
    col0 = t == [G[i][0] for i in range(d)]
    sym = all(G[i][j] == G[j][i] for i in range(d) for j in range(d))
    # exact rank and a null vector by fraction Gaussian elimination
    M = [r[:] for r in G]; piv = []; r = 0
    for c in range(d):
        p = next((i for i in range(r, d) if M[i][c] != 0), None)
        if p is None: continue
        M[r], M[p] = M[p], M[r]
        inv = 1 / M[r][c]; M[r] = [x * inv for x in M[r]]
        for i in range(d):
            if i != r and M[i][c] != 0:
                f = M[i][c]; M[i] = [a - f * b for a, b in zip(M[i], M[r])]
        piv.append(c); r += 1
    rank = r
    nulls = []
    for fc in [c for c in range(d) if c not in piv]:
        v = [Fraction(0)] * d; v[fc] = Fraction(1)
        for i, pc in enumerate(piv): v[pc] = -M[i][fc]
        nulls.append(v)
    rad = [{"sum": str(sum(v)), "t_dot": str(sum(a*b for a, b in zip(t, v)))} for v in nulls]
    return {"d": d, "t_eq_G_row0": row0, "t_eq_G_col0": col0, "symmetric": sym, "rank": rank, "radical": rad}
@functools.wraps(_orig)
def exact(t, G, n_target, *a, **k):
    k["backend"] = "exact"
    res = _orig(t, G, n_target, *a, **k)
    try:
        tf, Gf = rows(t, G)
        info = classify(tf, Gf)
        dd = res.to_dict() if hasattr(res, "to_dict") else {}
        info["y0_star_str"] = dd.get("y0_star_str", str(dd.get("y0_star")))
        info["y_star_str"] = dd.get("y_star_str", [str(x) for x in dd.get("y_star", [])])
        info["active_set"] = dd.get("active_set")
        info["n_target"] = str(n_target)
        CALLS.append(info)
    except Exception as e:
        CALLS.append({"error": repr(e)})
    return res
L.solve_operator_selection_lp = exact
import lp_dual_solver as S
S.solve_operator_selection_lp = exact
out = sys.argv[2]; sys.argv = [sys.argv[1]] + sys.argv[3:]
try:
    runpy.run_path(sys.argv[0], run_name="__main__")
finally:
    json.dump(CALLS, open(out, "w"), indent=1)
