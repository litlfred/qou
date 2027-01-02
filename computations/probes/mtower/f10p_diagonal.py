"""F10p: the one-colour sequence y_k = J_{k,k} / Delta_k^2 of a lift word, generated from the guessed bivariate
recursion of C_{n,m}, and a recursion guess in k (z = A^{4k}). Exact, GF(P).

CONDITIONAL: everything printed here beyond k = (largest b in the table) rests on the guessed recursion.
The generated values are compared with the engine values for every k in the table.
Usage: python3 f10p_diagonal.py OMEGA.json WORD K [RMAX]
"""
import json
import sys
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from f10n_guess import guess  # noqa: E402
from f10p_biguess import try_shape  # noqa: E402
from f10p_binewton import binewton  # noqa: E402

S7 = [(0, 0), (0, 1), (0, 2), (1, 0), (1, 1), (1, 2), (2, 2)]
D = 7


def generate(T, nm, K):
    P, A = T["P"], T["A"]
    C, bmax, nmax = binewton(T, nm)
    nul, nr, ncol, v = try_shape(C, bmax, A, P, S7, D)
    assert nul == 1, "the recursion is not there"
    v = [int(x) % P for x in v]
    co = {s: np.array(v[si * (D + 1) ** 2:(si + 1) * (D + 1) ** 2], dtype=np.int64).reshape(D + 1, D + 1) for si, s in enumerate(S7)}
    Wd = K + 4
    zm = np.array([pow(A, 4 * m, P) for m in range(Wd)], dtype=np.int64)

    def peval(s, n):
        zn = pow(A, 4 * n, P)
        # coefficients in zm: c_dm = sum_dn co[dn, dm] zn^dn
        pn = 1
        cdm = np.zeros(D + 1, dtype=np.int64)
        for dn in range(D + 1):
            cdm = (cdm + co[s][dn] * pn) % P
            pn = pn * zn % P
        out = np.zeros(Wd, dtype=np.int64)
        for dm in range(D, -1, -1):
            out = (out * zm + cdm[dm]) % P
        return out

    rows = [np.zeros(Wd, dtype=np.int64) for _ in range(2)]
    for n in (0, 1):
        for m in range(0, min(Wd, bmax + 1)):
            rows[n][m] = C[(n, m)]
    for n in range(0, K - 1):
        acc = np.zeros(Wd, dtype=np.int64)
        for (i, j) in S7[:-1]:
            p = peval((i, j), n)
            src = rows[n + i]
            sh = np.zeros(Wd, dtype=np.int64)
            sh[:Wd - j] = src[j:]
            acc = (acc + p * sh) % P
        p22 = peval((2, 2), n)
        new = np.zeros(Wd, dtype=np.int64)
        # C[n+2][m+2] for m = 0 .. Wd-3 ; only the support n+2 <= m+2 <= 2(n+2) is needed
        lo, hi = n, min(2 * n + 2, Wd - 3)
        for m in range(lo, hi + 1):
            d = int(p22[m])
            if d == 0:
                raise SystemExit(f"p_22 vanishes at (n, m) = ({n}, {m})")
            new[m + 2] = (-int(acc[m]) * pow(d, P - 2, P)) % P
        rows.append(new)
    bad = sum(1 for n in range(0, min(bmax, K) + 1) for m in range(0, bmax + 1) if int(rows[n][m]) != C[(n, m)])
    return rows, bad, bmax


def diagonal(T, rows, K):
    P, A = T["P"], T["A"]
    Ai = pow(A, P - 2, P)
    X = [pow((pow(A, 2 * (a + 1), P) + pow(Ai, 2 * (a + 1), P)) % P, 2, P) for a in range(K + 1)]
    ys = []
    for k in range(0, K + 1):
        h = np.ones(k + 2, dtype=np.int64)
        for i in range(k + 1):
            h[i + 1] = h[i] * ((X[k] - X[i]) % P) % P
        tot = 0
        for n in range(0, k + 1):
            hi = min(2 * n, k)
            inner = int(np.sum((rows[n][n:hi + 1] * h[n:hi + 1]) % P) % P)
            tot = (tot + int(h[n]) * inner) % P
        ys.append(tot)
    return ys


if __name__ == "__main__":
    T = json.loads(Path(sys.argv[1]).read_text())
    nm, K = sys.argv[2], int(sys.argv[3])
    rmax = int(sys.argv[4]) if len(sys.argv) > 4 else 6
    P, A = T["P"], T["A"]
    rows, bad, bmax = generate(T, nm, K)
    print(f"word {nm}, A = {A}: C generated for n <= {K} from rows 0, 1; mismatches against the table (m <= {bmax}): {bad}")
    ys = diagonal(T, rows, K)
    # engine values of y_k for k in the beta table
    B = json.loads(Path(sys.argv[1].replace("omega", "beta")).read_text())["beta"][nm]
    Ai = pow(A, P - 2, P)
    hi = pow((A * A - Ai * Ai) % P, P - 2, P)
    qint = lambda n: (pow(A, 2 * n, P) - pow(Ai, 2 * n, P)) * hi % P  # noqa: E731
    mism = 0
    for k in range(0, bmax + 1):
        cs = list(range(0, 2 * k + 1, 2))
        J = sum(bc * qint((k + 1) * (c + 1)) * (-1) ** (k + c) for bc, c in zip(B[str(k)], cs)) % P
        y = J * pow(qint(k + 1) ** 2 % P, P - 2, P) % P
        mism += (y != ys[k])
    print(f"y_k against the engine for k <= {bmax}: mismatches {mism}")
    (HERE / f"f10p_diag_{nm}_A{A}_K{K}.txt").write_text("\n".join(f"{k} {y}" for k, y in enumerate(ys)) + "\n")
    res = guess(ys[1:], pow(A, 4, P), P, rmax=rmax)
    if res is None:
        print(f"y_k: no recursion of order <= {rmax} within K = {K} (none with (r+1)(D+1) <= K - r - 10), z = A^(4k)")
    else:
        r, Dd, coeffs, nullity, spare = res
        print(f"y_k: order {r}, z-degree {Dd} (z = A^(4k)), nullity {nullity}, held-out rows {spare}, K = {K}")
