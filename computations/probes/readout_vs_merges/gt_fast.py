"""gt_fast.py — (copy of computations/probes/bond_word_positive_basis/gt_fast.py, PR 11703) float64 Young seminormal (Gelfand–Tsetlin) engine for two-row Hecke/TL irreps (exploration only).

sigma_i acts on the GT basis v_T of the two-row irrep lambda by the seminormal 2x2 blocks with diagonal
q^d/[d], d = content(i+1) - content(i) (axial distance); off-diagonal product 1 - 1/[d]^2. Diagonals of
products are invariant under the choice of off-diagonal normalisation, so level characters agree with the
corpus helpers (checked in the probe against binding_ceiling_q0_probe). Results used in the PR are re-checked
with the corpus mpmath path; this module only searches.
"""
from __future__ import annotations
import numpy as np


def two_row(n):
    return [(n - k, k) for k in range(n // 2 + 1)]


def paths(lam):
    """standard tableaux of two-row lam as row sequences (0 = top row, 1 = bottom row)."""
    a, b = lam
    out = []

    def rec(seq, r0, r1):
        if r0 == a and r1 == b:
            out.append(tuple(seq)); return
        if r0 < a:
            rec(seq + [0], r0 + 1, r1)
        if r1 < r0 and r1 < b:
            rec(seq + [1], r0, r1 + 1)
    rec([], 0, 0)
    return out


def contents(seq):
    c, r0, r1 = [], 0, 0
    for r in seq:
        if r == 0:
            c.append(r0); r0 += 1
        else:
            c.append(r1 - 1); r1 += 1
    return c


def qint(n, q):
    return (q ** n - q ** -n) / (q - 1 / q)


class Irrep:
    def __init__(self, lam, q):
        self.lam, self.q = lam, q
        self.T = paths(lam)
        self.idx = {t: k for k, t in enumerate(self.T)}
        n = len(self.T)
        N = sum(lam)
        self.gen = []
        for i in range(N - 1):
            M = np.zeros((n, n))
            for k, t in enumerate(self.T):
                c = contents(t)
                d = c[i + 1] - c[i]
                M[k, k] = q ** d / qint(d, q)
                if t[i] != t[i + 1]:
                    s = list(t); s[i], s[i + 1] = s[i + 1], s[i]; s = tuple(s)
                    if s in self.idx:
                        j = self.idx[s]
                        # rational normalisation: upper (t[i]==0) gets 1, other gets 1-1/[d]^2
                        M[j, k] = 1.0 if t[i] == 0 else 1 - 1 / qint(d, q) ** 2
            self.gen.append(M)
        self.inv = [np.linalg.inv(M) for M in self.gen]

    def word(self, w):
        n = len(self.T)
        X = np.eye(n)
        for (s, inv) in w:
            X = (self.inv[s] if inv else self.gen[s]) @ X
        return X


def y(lam, q):
    a, b = (tuple(lam) + (0,))[:2]
    return qint(a - b + 1, q) / qint(2, q) ** (a + b)


class Engine:
    def __init__(self, N, q):
        self.N, self.q = N, q
        self.irr = {lam: Irrep(lam, q) for lam in two_row(N)}
        # restriction masks
        self.masks = {}
        for lam, R in self.irr.items():
            for m in range(1, N + 1):
                for k, t in enumerate(R.T):
                    pre = t[:m]
                    mu = (pre.count(0), pre.count(1))
                    self.masks.setdefault((m, mu), {}).setdefault(lam, []).append(k)

    def diags(self, w, prefix=None):
        return {lam: np.diag(R.word(w)) for lam, R in self.irr.items()}

    def trace(self, d):
        return sum(y(l, self.q) * d[l].sum() for l in d)

    def level_chars(self, d):
        q = self.q
        out = {}
        for (m, mu), per in self.masks.items():
            out[(m, mu)] = sum(y(l, q) / y(mu, q) * d[l][ks].sum() for l, ks in per.items())
        return out

    def level_matrix(self):
        """Per lambda a (keys x dim) weight matrix W_l with level_chars = sum_l W_l @ diag_l."""
        if not hasattr(self, "_LM"):
            keys = sorted(self.masks)
            self._keys = keys
            self._LM = {}
            for lam, R in self.irr.items():
                W = np.zeros((len(keys), len(R.T)))
                for a, (m, mu) in enumerate(keys):
                    for k in self.masks[(m, mu)].get(lam, []):
                        W[a, k] = y(lam, self.q) / y(mu, self.q)
                self._LM[lam] = W
        return self._keys, self._LM

    def level_min(self, d):
        keys, LM = self.level_matrix()
        v = sum(LM[l] @ d[l] for l in d)
        return float(v.min())


def V(s):
    return [(s, False), (s + 1, True)]


def perm(word, N):
    p = list(range(N))
    for (s, _) in word:
        p[s], p[s + 1] = p[s + 1], p[s]
    return p


def n_cycles(p):
    seen, c = set(), 0
    for i in range(len(p)):
        if i not in seen:
            c += 1; j = i
            while j not in seen:
                seen.add(j); j = p[j]
    return c
