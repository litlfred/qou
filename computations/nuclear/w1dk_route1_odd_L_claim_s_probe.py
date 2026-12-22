"""w1dk route 1, Claim S (see PREREGISTRATION_w1dk_route1_odd_L_channels.md), exact version.

Claim S: for n = 2, 3, 4 nucleons, 16 * sum_pairs P_{S,T} lies in span{1, S2, T2, G2} (S2 = 4S(S+1) etc.).
Exact method (replaces the float64 residual version): every operator is a Gaussian-integer matrix, stored as
a pair (Re, Im) of int64 arrays and multiplied exactly in integer arithmetic (overflow asserted absent).
The coefficient vector is SOLVED exactly (normal equations of the integer basis, over Q) and then CERTIFIED by
the exact integer identity  2*M == sum_k (2 c_k) * basis_k  with integer 2c_k. The certificate has no tolerance.
"""
import json
from fractions import Fraction
from pathlib import Path
import numpy as np

HERE = Path(__file__).resolve().parent
LIM = 2 ** 62


class G:
    """Gaussian-integer matrix (re, im int64)."""
    def __init__(self, re, im=None):
        self.re = np.asarray(re, dtype=np.int64)
        self.im = np.zeros_like(self.re) if im is None else np.asarray(im, dtype=np.int64)
    def __add__(s, o): return G(s.re + o.re, s.im + o.im)
    def __sub__(s, o): return G(s.re - o.re, s.im - o.im)
    def __rmul__(s, k): return G(k * s.re, k * s.im)
    def __matmul__(s, o):
        a = s.re @ o.re - s.im @ o.im
        b = s.re @ o.im + s.im @ o.re
        assert max(np.abs(a).max(), np.abs(b).max()) < LIM
        return G(a, b)
    def kron(s, o):
        return G(np.kron(s.re, o.re) - np.kron(s.im, o.im), np.kron(s.re, o.im) + np.kron(s.im, o.re))


s0 = G([[1, 0], [0, 1]]); sx = G([[0, 1], [1, 0]]); sy = G([[0, 0], [0, 0]], [[0, -1], [1, 0]]); sz = G([[1, 0], [0, -1]])
PA = [sx, sy, sz]


def op(n, i, spin=None, iso=None):
    m = G([[1]])
    for k in range(n):
        a = spin if (k == i and spin is not None) else s0
        b = iso if (k == i and iso is not None) else s0
        m = m.kron(a.kron(b))
    return m



def solve_exact(A, b):
    """Solve A x = b over Q by Gauss-Jordan elimination (A square, invertible)."""
    n = len(A); M = [row[:] + [b[i]] for i, row in enumerate(A)]
    for i in range(n):
        p = next(r for r in range(i, n) if M[r][i] != 0); M[i], M[p] = M[p], M[i]
        for r in range(n):
            if r != i and M[r][i] != 0:
                f = M[r][i] / M[i][i]; M[r] = [x - f * y for x, y in zip(M[r], M[i])]
    return [M[i][n] / M[i][i] for i in range(n)]

def zero(d): return G(np.zeros((d, d), dtype=np.int64))


def total(terms, d):
    t = zero(d)
    for x in terms: t = t + x
    return t


def run(n):
    d = 4 ** n
    I = G(np.eye(d, dtype=np.int64))
    sig = lambda i, a: op(n, i, spin=PA[a]); tau = lambda i, b: op(n, i, iso=PA[b])
    pairs = [(i, j) for i in range(n) for j in range(i + 1, n)]
    SS = {p: total([sig(p[0], a) @ sig(p[1], a) for a in range(3)], d) for p in pairs}
    TT = {p: total([tau(p[0], a) @ tau(p[1], a) for a in range(3)], d) for p in pairs}
    chan = {(S, T): zero(d) for S in (0, 1) for T in (0, 1)}
    for p in pairs:
        ps = {1: 3 * I + SS[p], 0: I - SS[p]}; pt = {1: 3 * I + TT[p], 0: I - TT[p]}   # 4 P_S, 4 P_T
        for S in (0, 1):
            for T in (0, 1):
                chan[(S, T)] = chan[(S, T)] + ps[S] @ pt[T]                              # 16 P_S P_T
    Sg = [total([sig(i, a) for i in range(n)], d) for a in range(3)]
    Tg = [total([tau(i, b) for i in range(n)], d) for b in range(3)]
    S2 = total([g @ g for g in Sg], d); T2 = total([g @ g for g in Tg], d)
    Gab = [[total([sig(i, a) @ tau(i, b) for i in range(n)], d) for b in range(3)] for a in range(3)]
    G2 = total([Gab[a][b] @ Gab[a][b] for a in range(3) for b in range(3)], d)
    basis = [I, S2, T2, G2]
    assert all(not b.im.any() for b in basis)
    Bm = np.stack([b.re.reshape(-1) for b in basis], 1)          # int64, exact
    BtB = [[Fraction(int(x)) for x in row] for row in (Bm.T @ Bm)]   # integer Gram matrix
    out = {}
    for key, M in chan.items():
        assert not M.im.any()
        Btm = [Fraction(int(x)) for x in (Bm.T @ M.re.reshape(-1))]
        c = solve_exact(BtB, Btm)                                                 # exact normal equations over Q
        c2 = [int(2 * x) if (2 * x).denominator == 1 else None for x in c]        # 2c_k must be integers
        if None in c2:
            out[str(key)] = dict(twice_coeffs=None, coeffs=[str(x) for x in c], exact_integer_identity=False)
            continue
        diff = 2 * M.re - sum(k * b.re for k, b in zip(c2, basis))
        exact_zero = bool(not diff.any())                                          # exact integer certificate
        out[str(key)] = dict(twice_coeffs=c2, coeffs=[k / 2 for k in c2], exact_integer_identity=exact_zero)
    return out


res = {n: run(n) for n in (2, 3, 4)}
for n, r in res.items():
    for k, v in r.items(): print(n, k, v)
holds = all(v["exact_integer_identity"] for r in res.values() for v in r.values())
print("Claim S", "holds (exact integer certificates)" if holds else "FAILS")
(HERE / "w1dk-route1-odd-L-claim-s.result.json").write_text(json.dumps(dict(results=res, claim_S_holds=holds, method="exact Gaussian-integer arithmetic; coefficients from an exact rational solve", selected="none"), indent=1))
