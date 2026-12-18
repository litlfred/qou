#!/usr/bin/env python3
"""Post-hoc diagnostics for attack A1 (written AFTER g_factor_probe.py ran; explanatory only).

1. Is rho(e) = 1 and c(e) = 0 a property of the corpus trace, or of every trace on H_3?
   Use the generic trace t = a*chi_(3) + b*chi_(2,1) + c*chi_(1^3) with symbolic a, b, c.
2. Per-direction split of c(e) and c(mu).
3. Why c(l)|_{q=1} = 0 for every lepton (permutation cycle types).
Exact sympy only.
"""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sympy as sp
import g_factor_probe as P

q = P.q
a, b, c = sp.symbols('a b c')


def tgen(w):
    M = sp.eye(2)
    for g in w:
        M = M * P.S[g]
    wr = P.writhe(w)
    chi3 = q**wr
    # (1^3) block: sigma^{+1} -> -1/q, sigma^{-1} -> -q
    chi111 = sp.Integer(1)
    for _, s in w:
        chi111 *= (-1 / q) if s == 1 else (-q)
    return sp.cancel(a * chi3 + b * M.trace() + c * chi111)


def tg(x):
    return sp.cancel(sum(co * tgen(w) for w, co in x.items()))


E, MU, V = P.E, P.MU, P.V
print("generic trace: t(eV) - t(e) =", sp.simplify(tg(P.mul(E, V)) - tg(E)))
tot = 0
for name, X in P.PHOTON_DIRS.items():
    term = tg(P.mul(E, P.scal(sp.Rational(1, 2), P.dcomm(X, V))))
    tot += term
    print(f"generic trace: t(e * 1/2[X,[X,V]]), X={name}:", sp.factor(term))
print("generic trace: sum over X (numerator of c(e)) =", sp.factor(tot))

print("\ncorpus trace, per-direction numerators of c(mu) / m(muV):")
for name, X in P.PHOTON_DIRS.items():
    term = P.m(P.mul(MU, P.scal(sp.Rational(1, 2), P.dcomm(X, V))))
    print(f"  X={name}:", sp.factor(sp.cancel(term / P.m(P.mul(MU, V)))))

# 3. q = 1: the trace depends only on the permutation's cycle type
print("\nq=1 check: m at q=1 equals 2^{#cycles of the permutation}:")
import itertools
def perm(w):
    p = [0, 1, 2]
    for g, _ in w:
        i = g
        p[i], p[i + 1] = p[i + 1], p[i]
    return tuple(p)
def ncyc(p):
    seen, n = set(), 0
    for i in range(3):
        if i not in seen:
            n += 1
            j = i
            while j not in seen:
                seen.add(j); j = p[j]
    return n
ok = True
for L in range(0, 5):
    for w in itertools.product([(0, 1), (1, 1), (0, -1), (1, -1)], repeat=L):
        if P.mass_word(w).subs(q, 1) != 2**ncyc(perm(w)):
            ok = False
print("  all words of length <= 4:", ok)
