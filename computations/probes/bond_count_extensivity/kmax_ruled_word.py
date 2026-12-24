"""k_max (parabolic-support reading) of the ruled nucleus word (issue #12639, gap G5).

Preregistration: PREREGISTRATION-kmax.md. Exact arithmetic only: integers modulo p = 2^31 - 1 at q = 11
(a nonzero residue certifies a nonzero Laurent polynomial), and Fractions at q = 11/10 for A <= 2."""
from fractions import Fraction as Fr
import json, sys

P = 2**31 - 1

def V(s):
    return [(s, 1), (s + 1, -1)]

def ruled_word(A):
    w = []
    for k in range(A):
        w += V(3 * k) * 3
    for k in range(A - 1):
        w += V(3 * k + 2) * 3
    return w

class Field:
    def __init__(self, mod=None, q=None):
        self.mod = mod
        self.q = q
        if mod:
            self.qi = pow(q, mod - 2, mod)
            self.d = (q - self.qi) % mod
        else:
            self.qi = 1 / q
            self.d = q - self.qi
    def red(self, x):
        return x % self.mod if self.mod else x

def right_mul(x, i, e, F):
    """x * T_i^e, e = +1 or -1, on a dict {perm tuple: coeff}."""
    out = {}
    def add(k, c):
        c = F.red(out.get(k, 0) + c)
        if c:
            out[k] = c
        else:
            out.pop(k, None)
    for w, c in x.items():
        ws = list(w); ws[i], ws[i + 1] = ws[i + 1], ws[i]; ws = tuple(ws)
        if w[i] < w[i + 1]:
            add(ws, c)
        else:
            add(w, F.red(F.d * c)); add(ws, c)
        if e == -1:
            add(w, F.red(-F.d * c))
    return out

def support(w):
    n = len(w); S = set(); m = -1
    for i in range(n - 1):
        m = max(m, w[i])
        if m != i:
            S.add(i)
    return S

def components(J):
    J = sorted(J); comps = []; cur = []
    for i in J:
        if cur and i != cur[-1] + 1:
            comps.append(cur); cur = []
        cur.append(i)
    if cur: comps.append(cur)
    return comps

def demazure(word, n):
    w = list(range(n))
    for i, _ in word:
        if w[i] < w[i + 1]:
            w[i], w[i + 1] = w[i + 1], w[i]
    return tuple(w)

def analyse(A, F):
    n = 3 * A
    word = ruled_word(A)
    x = {tuple(range(n)): 1}
    for i, e in word:
        x = right_mul(x, i, e, F)
    J = set()
    for w in x:
        J |= support(w)
    comps = components(J)
    kpar = max((len(c) + 1 for c in comps), default=1)
    dem = demazure(word, n)
    return {"A": A, "n": n, "letters": len(word), "terms": len(x), "k_par": kpar,
            "support_components": [[c[0], c[-1]] for c in comps],
            "demazure_coeff_nonzero": dem in x, "demazure_support_all_letters":
            support(dem) == {i for i, _ in word}}

res = {"mod_p": [analyse(A, Field(P, 11)) for A in (1, 2, 3)],
       "rational_q_11_10": [analyse(A, Field(None, Fr(11, 10))) for A in (1, 2)]}
mp = res["mod_p"]
res["K1"] = mp[0]["k_par"] == 3
res["K2"] = all(r["k_par"] == 3 * r["A"] for r in mp[1:])
res["K3"] = all(r["demazure_coeff_nonzero"] and r["demazure_support_all_letters"] for r in mp)
res["crosscheck_rational_matches"] = all(
    a["k_par"] == b["k_par"] and a["terms"] == b["terms"] for a, b in zip(mp, res["rational_q_11_10"]))
print(json.dumps(res, indent=1))
