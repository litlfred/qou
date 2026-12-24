#!/usr/bin/env python3
"""P3 of B2: stabilisation weight of the k=2 cabled Markov trace. Exact Fractions; Young seminormal irreps of H_N(q)."""
import sys, json
from fractions import Fraction as F
from functools import lru_cache

def partitions(n, m=None):
    m = n if m is None else m
    if n == 0: yield (); return
    for k in range(min(n, m), 0, -1):
        for p in partitions(n - k, k): yield (k,) + p

def syts(lam):
    n = sum(lam); out = []
    def rec(shape, k, tab):
        if k > n: out.append(tuple(tab)); return   # tab[i] = (row,col) of entry i+1
        for r in range(len(lam)):
            c = shape[r]
            if c < lam[r] and (r == 0 or shape[r-1] > c):
                shape[r] += 1; tab.append((r, c)); rec(shape, k+1, tab); tab.pop(); shape[r] -= 1
    rec([0]*len(lam), 1, []); return out

class Irrep:
    def __init__(s, lam, q):
        s.lam = lam; s.T = syts(lam); s.idx = {t: i for i, t in enumerate(s.T)}; s.q = q; s.dim = len(s.T)
        s.n = sum(lam); s.h = q - 1/q
        s.gens = {}
        for i in range(1, s.n):   # sigma_i swaps entries i,i+1 (positions i-1,i)
            ent = []
            for t in s.T:
                (r1, c1), (r2, c2) = t[i-1], t[i]
                rr = (c2 - r2) - (c1 - r1)
                D = s.h / (1 - q**(-2*rr))
                t2 = list(t); t2[i-1], t2[i] = t2[i], t2[i-1]; t2 = tuple(t2)
                j = s.idx.get(t2)
                if j is None: ent.append((D, None, None, None))
                else:
                    Dp = s.h - D
                    ent.append((D, j, 1 if rr > 0 else D*Dp + 1, None))
            s.gens[i] = ent
    def apply(s, i, M, inv=False):
        """left-multiply dense matrix M (list of rows) by sigma_i or its inverse."""
        N = [[F(0)]*len(M[0]) for _ in M]
        for a, (D, j, b, _) in enumerate(s.gens[i]):
            Ma = M[a]
            for c, x in enumerate(Ma):
                if x: N[a][c] += D*x
            if j is not None:
                for c, x in enumerate(Ma):
                    if x: N[j][c] += b*x
        if inv:
            return [[N[a][c] - s.h*M[a][c] for c in range(len(M[0]))] for a in range(len(M))]
        return N
    def ident(s): return [[F(int(a == b)) for b in range(s.dim)] for a in range(s.dim)]

def qint(n, q): return sum(q**(n-1-2*j) for j in range(n))

def weights(N, q, u):
    """y_lambda = prod_box [N+c]/[h] / [N]^n, [N+c] via u=q^N symbolic."""
    def qn(c): return (u*q**c - 1/(u*q**c)) / (q - 1/q)
    ys = {}
    for lam in partitions(N):
        val = F(1)
        conj = [sum(1 for l in lam if l > j) for j in range(lam[0])] if lam else []
        for r, l in enumerate(lam):
            for c in range(l):
                hook = l - c + conj[c] - r - 1
                val *= qn(c - r) / qint(hook, q)
        ys[lam] = val / qn(0)**N
    return ys

def word_apply(irr, word, M):
    for g in word:
        M = irr.apply(abs(g), M, inv=(g < 0))
    return M

def trace(M): return sum(M[i][i] for i in range(len(M)))

def cable_word(i, k=2, sign=1):
    """cable of sigma_i^{sign} (cables i,i+1), k=2: strands 2i-1,2i over 2i+1,2i+2. Applied left-to-right as given."""
    a = 2*i - 1
    w = [a+1, a, a+2, a+1]
    if sign < 0: return [-g for g in reversed(w)]
    return w

def cabled_trace(word_cables, ncab, q, u, ys_cache={}):
    """tr(cable(beta) P^{n}) with Ocneanu trace on H_{2 ncab}. word_cables: list of signed cable generators (applied right-to-left product order = list order, left mult)."""
    N = 2*ncab
    if (N, q, u) not in ys_cache: ys_cache[(N, q, u)] = weights(N, q, u)
    ys = ys_cache[(N, q, u)]
    tot = F(0)
    for lam, y in ys.items():
        irr = Irrep(lam, q)
        M = irr.ident()
        # P^{n}: P_a = (sigma_{2a-1}+1/q)/[2]
        for a in range(1, ncab+1):
            S = irr.apply(2*a-1, M)
            M = [[(S[r][c] + M[r][c]/q) / qint(2, q) for c in range(irr.dim)] for r in range(irr.dim)]
        # cable(beta): word list is product beta = g1 g2 ... gm ; M <- cable(g1)...cable(gm) M, apply rightmost first
        for g in reversed(word_cables):
            M = word_apply(irr, cable_word(abs(g), 2, 1 if g > 0 else -1), M)   # apply generators of the block: block product = w[0]w[1]..., rightmost applied first
        tot += y * trace(M)
    return tot

if __name__ == "__main__":
    pass
