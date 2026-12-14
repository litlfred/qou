"""Classical count 4: candidates K1–K4. Preregistration: PREREGISTRATION.md (commit f9c1a70ea).
Exact arithmetic: sympy for the cell, python-flint rationals for the rank-4 q-antisymmetriser.
Numbers at the proton pin with set_compute_dps(). CODATA: comparison only."""
import json
import pathlib
import sys

import flint
import mpmath as mp
import sympy as sp

HERE = pathlib.Path(__file__).resolve().parent
COMP = next(p for p in HERE.parents if p.name == "computations")
sys.path.insert(0, str(COMP))
import derived_masses as dm  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402

set_compute_dps()
out = {}

# ---------- K4: exact check of A4 T4 A4 = c4 A4 on (C^4)^{⊗5} at q = 11/10 ----------
Q = flint.fmpq(11, 10)


def R_entries(N):
    """Nonzero entries of the Jimbo braid matrix on C^N⊗C^N (eigenvalues q, -1/q)."""
    ent = {}
    for i in range(N):
        for j in range(N):
            a = i * N + j
            if i == j:
                ent[(a, a)] = Q
            elif i < j:
                ent[(j * N + i, a)] = flint.fmpq(1)
            else:
                ent[(j * N + i, a)] = flint.fmpq(1)
                ent[(a, a)] = Q - 1 / Q
    return ent


def gen(N, n, k):
    d = N**n
    M = flint.fmpq_mat(d, d)
    ent = R_entries(N)
    left, right = N**k, N ** (n - k - 2)
    for l in range(left):
        for r in range(right):
            for (row, col), v in ent.items():
                M[(l * N * N + row) * right + r, (l * N * N + col) * right + r] = v
    return M


def qanti(N, n, m, gens):
    """A_m = Σ_{w∈S_m} (−q⁻¹)^{ℓ(w)} T_w / Σ_w q^{−2ℓ(w)}, on the first m strands."""
    d = N**n
    ident = flint.fmpq_mat(d, d)
    for i in range(d):
        ident[i, i] = 1
    seen = {tuple(range(m)): (0, ident)}
    frontier = [tuple(range(m))]
    while frontier:
        nxt = []
        for perm in frontier:
            length, Tw = seen[perm]
            for i in range(m - 1):
                p2 = list(perm)
                p2[i], p2[i + 1] = p2[i + 1], p2[i]
                p2 = tuple(p2)
                if p2 not in seen:
                    seen[p2] = (length + 1, gens[i] * Tw)
                    nxt.append(p2)
        frontier = nxt
    S = flint.fmpq_mat(d, d)
    norm = flint.fmpq(0)
    for length, Tw in seen.values():
        S += Tw * ((-1 / Q) ** length)
        norm += Q ** (-2 * length)
    return S * (1 / norm)


k4 = {}
for N in (2, 3, 4):
    n, m = N + 1, N
    gens = [gen(N, n, i) for i in range(n - 1)]
    A = qanti(N, n, m, gens)
    X = A * gens[m - 1] * A
    qn = (Q**N - Q**-N) / (Q - 1 / Q)
    c = Q**N / qn
    k4[f"N={N}"] = {"A_idempotent": A * A == A, "A_T_A_eq_qN_over_[N]_A": X == A * c,
                    "c": str(c)}
out["K4_exact_q=11/10"] = k4

# ---------- cells ----------
q = sp.symbols("q", positive=True)
P = q**12 - 3 * q**10 + 3 * q**8 - 5 * q**6 + 3 * q**4 - 3 * q**2 + 1
t = -P / q**6
two = q + 1 / q
four = (q**8 - 1) / (q**3 * (q**2 - 1))
cov = (t / 3) * q**3 / (q**2 + 1) * q**2 / (2 * q - 1)  # ε̂/m_rw · tower
cands = {"K1_4": sp.Integer(4), "K2_[2]^2": two**2, "K3_8": sp.Integer(8),
         "K4_[4]/q^4": four / q**4, "K4_mirror_[4]q^4": four * q**4, "P4_control_[4]": four}
q0 = dm._q_0()
me = dm.M_E_MEV
TARGET = mp.mpf("1.29333205")


def handed(e):
    for k in range(-10, 11):
        g = sp.simplify(e * q**-k)
        if sp.simplify(g - g.subs(q, 1 / q)) == 0 or sp.simplify(g + g.subs(q, 1 / q)) == 0:
            return k
    return None


cells = {}
for name, c in cands.items():
    cell = c * cov
    v = me * sp.lambdify(q, cell, "mpmath")(q0)
    cells[name] = {"at_q1": str(sp.limit(cell, q, 1)), "k_without_tower": handed(c * cov * (2 * q - 1) / q**2),
                   "MeV": mp.nstr(v, 10), "rel": mp.nstr(v / TARGET - 1, 5)}
out["cells"] = cells
for k, v in out.items():
    print(k, v)
(HERE / "result.json").write_text(json.dumps(out, indent=1, default=str) + "\n")
