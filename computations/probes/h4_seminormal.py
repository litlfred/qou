"""Young seminormal Hecke reps, eigenvalues q and -1/q (preregistered: doc section 19)."""
import itertools
import numpy as np
def tableaux(shape):
    n = sum(shape); res = []
    def rec(t, k):
        if k > n: res.append(tuple(map(tuple, t))); return
        for r in range(len(shape)):
            if len(t[r]) < shape[r] and (r == 0 or len(t[r-1]) > len(t[r])):
                t[r].append(k); rec(t, k+1); t[r].pop()
    rec([[] for _ in shape], 1); return res
def pos(T, k):
    for r, row in enumerate(T):
        if k in row: return r, row.index(k)
def swap(T, i):
    return tuple(tuple(i+1 if x == i else i if x == i+1 else x for x in row) for row in T)
def rep(shape, q, flip=False):
    Ts = tableaux(shape); idx = {T: j for j, T in enumerate(Ts)}; d = len(Ts)
    a = lambda rho: (q - 1/q)/(1 - q**(-2*rho))
    gens = []
    for i in range(1, sum(shape)):
        M = np.zeros((d, d), dtype=object)
        for T in Ts:
            (r1, c1), (r2, c2) = pos(T, i), pos(T, i+1)
            rho = (c2 - r2) - (c1 - r1)
            j = idx[T]
            if abs(rho) == 1 and (r1 == r2 or c1 == c2):
                M[j, j] = q if rho == 1 else -1/q
            else:
                U = swap(T, i); k = idx[U]
                M[j, j] = a(rho)
                lo = (rho > 0) != flip
                M[j, k] = 1 if lo else a(rho)*a(-rho) + 1
        gens.append(M)
    return gens
