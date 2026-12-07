"""F10n: fast exact recursion guesser over GF(P) (numpy int64, P < 2^30; no floating point).

Same acceptance rule as f12f_guess.py: smallest order r, then smallest z-degree D, with nullity 1 and
>= `extra` held-out rows; Newton slopes from f12f_guess.newton. Register: briefs/f10n_recursions_register.md.

Usage: python3 f10n_guess.py TABLE Q P [names...] [--rmax R]
TABLE: lines "k J_1 J_2 ..." (f10n_jk_engine output), column names given by --cols (default a..f for lift words,
p = (a+b+c+d)/4 and n = (b+d+e+f)/4 are added).
"""
import argparse
import sys
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from f12f_guess import newton  # noqa: E402


def nullspace_modp(A, P):
    """Exact nullspace basis of A (rows x cols) over GF(P), P < 2^30; A int64 entries in [0, P)."""
    M = A.copy() % P
    rows, cols = M.shape
    piv = []
    r = 0
    for c in range(cols):
        if r == rows:
            break
        nz = np.nonzero(M[r:, c])[0]
        if nz.size == 0:
            continue
        p = r + nz[0]
        if p != r:
            M[[r, p]] = M[[p, r]]
        inv = pow(int(M[r, c]), P - 2, P)
        M[r] = (M[r] * inv) % P
        f = M[:, c].copy()
        f[r] = 0
        nzr = np.nonzero(f)[0]
        if nzr.size:
            M[nzr] = (M[nzr] - (f[nzr, None] * M[r][None, :]) % P) % P
        piv.append(c)
        r += 1
    free = [c for c in range(cols) if c not in set(piv)]
    basis = []
    for fc in free:
        v = np.zeros(cols, dtype=np.int64)
        v[fc] = 1
        for i, pc in enumerate(piv):
            v[pc] = (-M[i, fc]) % P
        basis.append(v)
    return basis


def guess(seq, q, P, rmax=8, extra=10, rmin=1):
    K = len(seq)
    y = np.array(seq, dtype=np.int64) % P
    zs = np.array([pow(q, i + 1, P) for i in range(K)], dtype=np.int64)
    for r in range(rmin, rmax + 1):
        Dmax = (K - r - extra) // (r + 1) - 1
        nrow = K - r
        # z^d columns
        zp = np.ones((nrow, max(Dmax + 1, 1)), dtype=np.int64)
        for d in range(1, Dmax + 1):
            zp[:, d] = (zp[:, d - 1] * zs[:nrow]) % P
        def solve(D):
            blocks = [(zp[:, :D + 1] * y[j:j + nrow, None]) % P for j in range(r + 1)]
            return nullspace_modp(np.concatenate(blocks, axis=1), P)
        if Dmax < 0 or not solve(Dmax):
            continue   # a degree-D recursion is also one of degree Dmax: none at Dmax => none for this r
        lo, hi = -1, Dmax   # smallest D with a nonzero nullspace (monotone in D)
        while hi - lo > 1:
            mid = (lo + hi) // 2
            if solve(mid):
                hi = mid
            else:
                lo = mid
        ns = solve(hi)
        v = ns[0]
        coeffs = [[int(v[j * (hi + 1) + d]) for d in range(hi + 1)] for j in range(r + 1)]
        return r, hi, coeffs, len(ns), nrow - (r + 1) * (hi + 1)
    return None


def load(path, P, cols):
    T = {}
    for line in open(path):
        a = line.split()
        if a:
            T[int(a[0])] = [int(x) for x in a[1:]]
    ks = sorted(T)
    assert ks == list(range(1, len(ks) + 1)), "table must start at k = 1 and be contiguous"
    seqs = {c: [T[k][i] for k in ks] for i, c in enumerate(cols)}
    if set("abcdef") <= set(cols):
        inv4 = pow(4, P - 2, P)
        L = len(ks)
        seqs["p"] = [sum(seqs[c][i] for c in "abcd") * inv4 % P for i in range(L)]
        seqs["n"] = [sum(seqs[c][i] for c in "bdef") * inv4 % P for i in range(L)]
    return seqs


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("table"); ap.add_argument("q", type=int); ap.add_argument("P", type=int)
    ap.add_argument("names", nargs="*")
    ap.add_argument("--cols", default="abcdef")
    ap.add_argument("--rmax", type=int, default=8)
    ap.add_argument("--rmin", type=int, default=1)
    ap.add_argument("--K", type=int, default=0)
    a = ap.parse_args()
    cols = a.cols.split(",") if "," in a.cols else list(a.cols)
    seqs = load(a.table, a.P, cols)
    for nm in a.names or sorted(seqs):
        s = seqs[nm][:a.K] if a.K else seqs[nm]
        g = guess(s, a.q, a.P, rmax=a.rmax, rmin=a.rmin)
        if g is None:
            print(f"{nm}: no recursion with order in [{a.rmin}, {a.rmax}] within K = {len(s)} "
                  f"(lower bound: none with (r+1)(D+1) <= K - r - 10)", flush=True)
            continue
        r, D, co, nullity, slack = g
        inf, zero = newton(co)
        print(f"{nm}: order {r}, z-degree {D}, nullity {nullity}, held-out rows {slack}; slopes at inf "
              f"{[(str(s_), m) for s_, m in inf]}; slopes at 0 {[(str(s_), m) for s_, m in zero]}", flush=True)


if __name__ == "__main__":
    main()
