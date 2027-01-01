"""F10p: bivariate recursion guess for C_{n,m}: sum_{(i,j) in S} p_ij(zn, zm) C_{n+i,m+j} = 0,
zn = A^{4n}, zm = A^{4m}, p_ij of degree <= D in each variable. Exact nullspace over GF(P).
Acceptance (register): nullity 1, >= 10 spare nontrivial rows, same (S, D) at a second A.
"""
import json
import sys
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from f10n_guess import nullspace_modp  # noqa: E402
from f10p_binewton import binewton  # noqa: E402


def try_shape(C, bmax, A, P, S, D, e=4, Dm=None, nmax=None):
    Dn = D
    Dm = D if Dm is None else Dm
    imax = max(i for i, _ in S)
    jmax = max(j for _, j in S)
    rows = []
    zp = [pow(A, e * t, P) for t in range(max(bmax, nmax or 0) + 1)]
    nlim = bmax if nmax is None else nmax
    for n in range(0, nlim - imax + 1):
        for m in range(0, bmax - jmax + 1):
            vals = [C[(n + i, m + j)] for i, j in S]
            if not any(vals):
                continue
            mono = []
            pn = 1
            for dn in range(Dn + 1):
                pm = 1
                for dm in range(Dm + 1):
                    mono.append(pn * pm % P)
                    pm = pm * zp[m] % P
                pn = pn * zp[n] % P
            rows.append([v * mo % P for v in vals for mo in mono])
    M = np.array(rows, dtype=np.int64)
    ns = nullspace_modp(M, P)
    return len(ns), M.shape[0], M.shape[1], (ns[0] if ns else None)


if __name__ == "__main__":
    T = json.loads(Path(sys.argv[1]).read_text())
    nm = sys.argv[2]
    P, A = T["P"], T["A"]
    C, bmax, nmax = binewton(T, nm)
    shapes = {
        "S6 = {0,1} x {0,1,2}": [(i, j) for i in (0, 1) for j in (0, 1, 2)],
        "S4 = {(0,0),(0,1),(1,1),(1,2)}": [(0, 0), (0, 1), (1, 1), (1, 2)],
        "S9 = {0,1,2} x {0,1,2}": [(i, j) for i in (0, 1, 2) for j in (0, 1, 2)],
    }
    for name, S in shapes.items():
        for D in range(0, 8):
            if len(S) * (D + 1) ** 2 > 700:
                break
            nul, nr, ncol, v = try_shape(C, bmax, A, P, S, D)
            print(f"{name}, D = {D}: {nr} nontrivial rows, {ncol} unknowns, nullity {nul}", flush=True)
            if nul:
                break
