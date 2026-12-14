"""Exact Markov trace (convention D) of Hecke slot projectors, q = 2."""
import json, itertools
from functools import lru_cache
from base import *
z = q**3 / (q**2 + 1)
@lru_cache(None)
def decomp(n):
    """map w in S_n \\ S_{n-1} -> (a, b) in S_{n-1} with T_w = T_a T_{n-1} T_b, lengths adding."""
    out = {}
    sub = [tuple(p) + (n - 1,) for p in itertools.permutations(range(n - 1))]
    for a in sub:
        xa = rmul(T(a, n), n - 2)
        ((wa, _),) = xa.items()
        for b in sub:
            x = {wa: F(1)}; ok = True; la = length(wa)
            for i in reduced_word(b):
                y = rmul(x, i)
                if len(y) != 1: ok = False; break
                x = y
            if ok:
                ((w, _),) = x.items()
                if w not in out: out[w] = (a, b)
    return out
@lru_cache(None)
def trbasis(w):
    n = len(w)
    if n == 1: return F(1)
    if w[n - 1] == n - 1: return trbasis(w[:n - 1])
    a, b = decomp(n)[w]
    prod = T(a, n)
    for i in reduced_word(b): prod = rmul(prod, i)
    return z * sum(c * trbasis(k[:n - 1]) for k, c in prod.items() if k[n - 1] == n - 1) if all(k[n-1] == n-1 for k in prod) else None
def tr(x): return sum(c * trbasis(w) for w, c in x.items())
e3, e21, e111 = blocks()
res = {"q": "2", "z_D": str(z)}
res["sanity_tr_e111"] = str(tr(e111)); res["tr_e3"] = str(tr(e3)); res["tr_e21"] = str(tr(e21))
slots = {"(3)": e3, "(2,1)": e21}
for na, a in slots.items():
    for nb, b in slots.items():
        x = tensor(a, b)
        res[f"tr[{na}x{nb}]"] = str(tr(x))
        res[f"tr[{na}x{nb} T3]"] = str(tr(rmul(x, 2)))
print(json.dumps(res, indent=1)); json.dump(res, open("h2_trace_results.json", "w"), indent=1)
