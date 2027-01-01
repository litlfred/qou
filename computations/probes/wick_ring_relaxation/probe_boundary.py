"""Values (Dirichlet) vs gradients (Neumann) boundary for the 2-division ring walk.

Preregistration: PREREGISTRATION.md, Addendum A (committed before this ran). Fraction only.
"""
from fractions import Fraction as F
import json, pathlib
import probe as R   # same network; importing re-runs the base probe's exact checks (unchanged)

V = R.outer + R.ring + [R.C]; I = R.ring + [R.C]

def lap(x):
    return {v: sum(x[v] - x[w] for w in R.nb[v]) for v in V}

def solve_lin(rows, n):
    """Exact Gauss-Jordan on an augmented n x (n+1) Fraction matrix."""
    A = [r[:] for r in rows]
    for c in range(n):
        p = next(r for r in range(c, n) if A[r][c] != 0); A[c], A[p] = A[p], A[c]
        for r in range(n):
            if r != c and A[r][c] != 0:
                f = A[r][c] / A[c][c]; A[r] = [a - f * b for a, b in zip(A[r], A[c])]
    return [A[i][n] / A[i][i] for i in range(n)]

def neumann_full(j):
    """L x = j on all vertices, pin o9 = 0, then shift to mean zero."""
    vs = [v for v in V if v != "o9"]; idx = {v: i for i, v in enumerate(vs)}; n = len(vs)
    rows = []
    for v in vs:
        r = [F(0)] * (n + 1); r[idx[v]] = F(len(R.nb[v]))
        for w in R.nb[v]:
            if w in idx: r[idx[w]] -= 1
        r[n] = j.get(v, F(0)); rows.append(r)
    sol = dict(zip(vs, solve_lin(rows, n))); sol["o9"] = F(0)
    m = sum(sol.values()) / len(V); return {v: sol[v] - m for v in V}

def neumann_elim(j):
    """Down: Kron-reduce the interior onto the outer ring (harmonic extension of unit data).
    Solve the reduced boundary system. Up: back-substitute the interior."""
    ext = {}
    for o in R.outer:
        x = {p: F(int(p == o)) for p in R.outer}; x.update(R.solve(I, x)); ext[o] = x
    Lred = {o: {p: lap(ext[p])[o] for p in R.outer} for o in R.outer}
    vs = R.outer[:-1]; n = len(vs)
    rows = [[Lred[o][p] for p in vs] + [j.get(o, F(0))] for o in vs]
    xb = dict(zip(vs, solve_lin(rows, n))); xb["o9"] = F(0)
    x = dict(xb); x.update(R.solve(I, x)); m = sum(x.values()) / len(V)
    return {v: x[v] - m for v in V}

xD = dict(R.exact)
jD = {o: lap(xD)[o] for o in R.outer}
nD_full, nD_elim = neumann_full(jD), neumann_elim(jD)
shift = {v: nD_full[v] - xD[v] for v in V}
B2 = len(set(shift.values())) == 1
ju = {o: (F(1, 5) if i < 5 else F(-1, 5)) for i, o in enumerate(R.outer)}
nU_full, nU_elim = neumann_full(ju), neumann_elim(ju)
B1 = (nD_full == nD_elim) and (nU_full == nU_elim) and R.out["R1_down_up_exact"]
dD = {v: xD[v] - xD[R.C] for v in V}; dU = {v: nU_full[v] - nU_full[R.C] for v in V}
ratios = {dU[v] / dD[v] for v in V if dD[v] != 0}
B3 = len(ratios) > 1 or any(dD[v] == 0 and dU[v] != 0 for v in V)
out = {"B1_elimination_exact_both": B1, "B2_DtN_consistent": B2,
       "B3_uniform_flux_differs_from_values": B3,
       "dirichlet_boundary_currents": {o: str(jD[o]) for o in R.outer},
       "uniform_neumann_potentials": {v: str(nU_full[v]) for v in V},
       "dirichlet_potentials": {v: str(xD[v]) for v in V},
       "distinct_ratios": sorted(str(r) for r in ratios)}
print(json.dumps({k: out[k] for k in ("B1_elimination_exact_both", "B2_DtN_consistent",
      "B3_uniform_flux_differs_from_values", "distinct_ratios", "dirichlet_boundary_currents")}, indent=1))
pathlib.Path(__file__).with_name("results_boundary.json").write_text(json.dumps(out, indent=1))
