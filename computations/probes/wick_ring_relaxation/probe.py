"""Inward ring walk on the 2-division pentagon: exact elimination vs local correction. Fraction only."""
from fractions import Fraction as F
import itertools, json, pathlib

outer = [f"o{i}" for i in range(10)]; ring = [f"r{i}" for i in range(5)]; C = "c"
E = set()
def e(u, v): E.add(tuple(sorted((u, v))))
for i in range(10): e(outer[i], outer[(i + 1) % 10])
for i in range(5): e(ring[i], ring[(i + 1) % 5]); e(ring[i], C)
for i in range(5): e(ring[i], outer[2 * i]); e(ring[i], outer[(2 * i + 1) % 10]); e(ring[i], outer[(2 * i - 1) % 10])
bnd = {o: (F(1) if i < 5 else F(0)) for i, o in enumerate(outer)}
nb = {}
for u, v in E: nb.setdefault(u, []).append(v); nb.setdefault(v, []).append(u)
def energy(x): return sum((x[u] - x[v]) ** 2 for u, v in E)

def solve(vars_, x):
    """Exact Gaussian elimination of the harmonic equations for vars_, others fixed in x."""
    n = len(vars_); idx = {v: i for i, v in enumerate(vars_)}
    A = [[F(0)] * (n + 1) for _ in range(n)]
    for v in vars_:
        i = idx[v]; A[i][i] = F(len(nb[v]))
        for w in nb[v]:
            if w in idx: A[i][idx[w]] -= 1
            else: A[i][n] += x[w]
    for c in range(n):
        p = next(r for r in range(c, n) if A[r][c] != 0); A[c], A[p] = A[p], A[c]
        for r in range(n):
            if r != c and A[r][c] != 0:
                f = A[r][c] / A[c][c]; A[r] = [a - f * b for a, b in zip(A[r], A[c])]
    return {v: A[idx[v]][n] / A[idx[v]][idx[v]] for v in vars_}

exact = dict(bnd); exact.update(solve(ring + [C], exact)); E_min = energy(exact)
# R1 down-up: step 1 eliminate ring (Schur onto centre), step 2 centre; up: back-substitute ring.
# Down: centre value from the reduced network equals the joint solve (Kron is exact Gaussian elimination).
x0 = dict(bnd); x0[C] = F(0); s0 = solve(ring, x0)   # step 1: ring as an affine function of the centre
x1 = dict(bnd); x1[C] = F(1); s1 = solve(ring, x1)
# step 2: centre equation on the reduced (Kron) network: deg*c = sum over ring of (s0 + c*(s1-s0))
cC = sum(s0[r] for r in ring) / (len(nb[C]) - sum(s1[r] - s0[r] for r in ring))
down = dict(bnd); down[C] = cC; up = dict(down); up.update(solve(ring, up)); r1 = (cC == exact[C]) and energy(up) == E_min
# R2/R3 Gauss-Seidel inward
x = dict(bnd); x.update({v: F(0) for v in ring + [C]}); hist = [energy(x)]
for s in range(20):
    for v in ring + [C]: x[v] = sum(x[w] for w in nb[v]) / len(nb[v])
    hist.append(energy(x))
mono = all(hist[i + 1] <= hist[i] for i in range(20))
out = {"E_min": str(E_min), "centre_exact": str(exact[C]), "R1_down_up_exact": r1,
       "GS_energy_after_steps": [str(h) for h in hist[:3]], "R2_exact_after_2": hist[2] == E_min,
       "R3_monotone": mono, "GS_gap_after_20_lt_1e-15": (hist[20] - E_min) < F(1, 10**15)}
print(json.dumps(out, indent=1))
pathlib.Path(__file__).with_name("results.json").write_text(json.dumps(out, indent=1))
