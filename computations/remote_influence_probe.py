#!/usr/bin/env python3
"""Influence of a remote strand on a local braid observable (owner 2026-11-30:
"i think we may have extensive... like a very remote thing can have impact (pilto wave qou
style). just maybe not in observable or very neglible. rapid decay").

Exact (sympy rationals / rational functions), no float. Same Hecke algebra and Ocneanu/Markov
trace as computations/thermal_action_probe.py: (sigma - q)(sigma + q^-1) = 0, z = q^3/(q^2+1),
tr(1) = 1 (normalised); the unnormalised categorical trace is Tr = [2]_q^n tr.

R1  Unlinked remote component: tr(a (x) 1) = tr(a) (normalised: no effect);
    Tr(a (x) 1_1) = [2]_q Tr(a) (unnormalised: multiplicative factor [2]_q, i.e. additive
    ln[2]_q in ln Z).  Every normalised ratio <O> is unchanged.
R2  Remote but connected: local a = T_1 on strands (1,2), remote b = T_{d+1} on strands
    (d+1, d+2), joined by the chain c = T_2 T_3 ... T_d.  Connected influence
        G(d) = tr(a c b) - tr(a c) tr(c b) / tr(c)        (tr(c) != 0)
    and the normalised influence g(d) = G(d) / tr(a c b).  Report the sequence and the
    ratio g(d+1)/g(d).
"""
import sys
import sympy as sp

q = sp.Symbol("q", positive=True)


class Hecke:
    def __init__(self, qv):
        self.qv = qv
        self.z = qv**3 / (qv**2 + 1)
        self.h = qv - 1 / qv
        self.cache = {}

    @staticmethod
    def length(w):
        return sum(1 for i in range(len(w)) for j in range(i + 1, len(w)) if w[i] > w[j])

    def times_T(self, elem, i):
        out = {}
        for w, c in elem.items():
            l = list(w); l[i], l[i + 1] = l[i + 1], l[i]; ws = tuple(l)
            if self.length(ws) > self.length(w):
                out[ws] = out.get(ws, 0) + c
            else:
                out[w] = out.get(w, 0) + c * self.h
                out[ws] = out.get(ws, 0) + c
        return {k: sp.cancel(v) for k, v in out.items() if sp.cancel(v) != 0}

    @staticmethod
    def reduced_word(w):
        w = list(w); seq = []; changed = True
        while changed:
            changed = False
            for i in range(len(w) - 1):
                if w[i] > w[i + 1]:
                    w[i], w[i + 1] = w[i + 1], w[i]; seq.append(i); changed = True
        return list(reversed(seq))

    def tr_basis(self, w):
        w = tuple(w)
        if w in self.cache:
            return self.cache[w]
        n = len(w)
        if n == 1:
            return sp.Integer(1)
        if w[-1] == n - 1:
            val = self.tr_basis(w[:-1])
        else:
            word = self.reduced_word(w)
            k = word.index(n - 2)
            a = {tuple(range(n - 1)): sp.Integer(1)}
            for i in word[:k] + word[k + 1:]:
                a = self.times_T(a, i)
            val = self.z * sum(c * self.tr_basis(u) for u, c in a.items())
        val = sp.cancel(val)
        self.cache[w] = val
        return val

    def tr_word(self, n, gens):
        e = {tuple(range(n)): sp.Integer(1)}
        for i in gens:
            e = self.times_T(e, i)
        return sp.cancel(sum(c * self.tr_basis(w) for w, c in e.items()))


fails = 0


def report(name, ok, detail=""):
    global fails
    print(f"{'PASS' if ok else 'FAIL'}  {name}  {detail}")
    fails += 0 if ok else 1


H = Hecke(q)
two_q = q + 1 / q
# R1: a = T_1^2 on 2 strands, plus an unlinked third strand.
a2 = H.tr_word(2, [0, 0])
a3 = H.tr_word(3, [0, 0])
report("R1 normalised: tr(a (x) 1) = tr(a)", sp.simplify(a2 - a3) == 0)
report("R1 unnormalised: Tr gains exactly a factor [2]_q per unlinked strand",
       sp.simplify((two_q**3 * a3) / (two_q**2 * a2) - two_q) == 0)


def G(Hk, d):
    n = d + 2
    chain = list(range(1, d))           # T_2..T_d (0-based generators 1..d-1)
    a, b = [0], [d]
    tc = Hk.tr_word(n, chain)
    tacb = Hk.tr_word(n, a + chain + b)
    tac = Hk.tr_word(n, a + chain)
    tcb = Hk.tr_word(n, chain + b)
    Gd = sp.cancel(tacb - tac * tcb / tc)
    return Gd, sp.cancel(Gd / tacb)


print("R2 symbolic:")
for d in (1, 2, 3):
    Gd, gd = G(H, d)
    print(f"  d={d}: G = {sp.factor(Gd)}   g = {sp.factor(gd)}")

print("R2 at exact q = 111/100 (rational, no float):")
H0 = Hecke(sp.Rational(111, 100))
prev = None
for d in range(1, 6):
    Gd, gd = G(H0, d)
    ratio = (gd / prev) if (prev not in (None, 0)) else None
    print(f"  d={d}: g = {gd}  (~{sp.N(gd, 12)})" + (f"   g(d)/g(d-1) = {sp.N(ratio, 12)}" if ratio is not None else ""))
    prev = gd

# R3 Causal-cone sharing (owner: "remote and uncomnnected but they share >= 1 strand in their
# respoecive affine light cones" / "causal-light cone").  Strand k is touched by generator
# T_{k-1} and T_k.  x on strands 1..j (gens 0..j-2), y on strands j..n (gens j-1..n-2) share
# exactly strand j.  Operator level: [T_{j-2}, T_{j-1}] != 0 (influence exists).  Trace level:
# tr(x y) = tr(x) tr(y) for every such pair and every interleaving tested (exact, q = 111/100).
import random
random.seed(1)
Hr = Hecke(sp.Rational(111, 100))
n = 5
def elem(nn, w):
    e = {tuple(range(nn)): sp.Integer(1)}
    for i in w:
        e = Hr.times_T(e, i)
    return e
c12 = elem(3, [0, 1]); c21 = elem(3, [1, 0])
report("R3a operator level: [T_1,T_2] != 0, [T_1,T_3] = 0",
       any(sp.cancel(c12.get(k, 0) - c21.get(k, 0)) != 0 for k in set(c12) | set(c21))
       and elem(4, [0, 2]) == elem(4, [2, 0]))
okf = True
for _ in range(30):
    j = random.randint(2, n - 1)
    x = [random.randint(0, j - 2) for _ in range(random.randint(1, 4))]
    y = [random.randint(j - 1, n - 2) for _ in range(random.randint(1, 4))]
    x2 = [random.randint(0, j - 2) for _ in range(random.randint(0, 3))]
    for w in (x + y, y + x, x + y + x2):
        xs = [g for g in w if g <= j - 2]; ys = [g for g in w if g >= j - 1]
        okf &= sp.cancel(Hr.tr_word(n, w) - Hr.tr_word(n, xs) * Hr.tr_word(n, ys)) == 0
report("R3b one shared strand: trace correlation exactly 0 (90 words, all interleavings)", okf)
# R4 Two shared strands: correlation is generically nonzero.
Gs = []
for d in range(3, 6):
    nn = d + 2
    fwd = list(range(1, d))
    a, c, b = [1, 0, 1], fwd + fwd, [d - 1, d, d - 1]
    tc = Hr.tr_word(nn, c); tacb = Hr.tr_word(nn, a + c + b)
    Gs.append(sp.cancel((tacb - Hr.tr_word(nn, a + c) * Hr.tr_word(nn, c + b) / tc) / tacb))
report("R4 overlap >= 2 strands (two-layer chain): correlation nonzero", all(g != 0 for g in Gs),
       str([sp.N(g, 6) for g in Gs]))

# R5 Owner: "one of the photons used in their gamma-gamma generation for each are in entangled /
# result of prior interaction state".  Corpus photon gamma(phi) = 1 + phi0 T_i + phi1 T_{i+1}
# + phi01 T_i T_{i+1}^{-1} (3 strands); a prior entangling crossing p on the shared pair.
# Symbolic in q and phi.  (i) photon supports share 1 strand: correlation exactly 0.
# (ii) share 2 strands: G = -(q^4+q^2+1)(q(q^2+1)phi0 + phi01)(q^3 phi01 + (q^2+1)phi1)/(q(q^2+1)^4).
# With the Borromean two-photon factorisation (prop:borromean-photon-factorisations:
# phi0 = phi1 = 0, phi01 in {q h, -h/q}), G = -(q^4+q^2+1) q^2 phi01^2/(q^2+1)^4 = O(h^2).
f0, f1, f01 = sp.symbols("phi0 phi1 phi01")
Hs = Hecke(q); hh = Hs.h
def lin(nn, terms):
    out = {}
    for c, w in terms:
        e = {tuple(range(nn)): sp.Integer(1)}
        for i in w:
            e = Hs.times_T(e, i)
        for k, v in e.items():
            out[k] = sp.expand(out.get(k, 0) + c * v)
    return out
def prod(A, B):
    return [(a * b, wa + wb) for a, wa in A for b, wb in B]
def photon(i):
    return [(1, []), (f0, [i]), (f1, [i + 1]), (f01, [i, i + 1]), (-f01 * hh, [i])]
def trT(nn, terms):
    return sp.expand(sum(c * Hs.tr_basis(w) for w, c in lin(nn, terms).items()))
def Gc(nn, A, P, B):
    return sp.simplify(trT(nn, prod(prod(P, A), B)) * trT(nn, P) - trT(nn, prod(P, A)) * trT(nn, prod(P, B)))
g1 = Gc(5, photon(0), [(1, [2])], photon(2))
g2 = Gc(4, photon(0), [(1, [1])], photon(1))
expect = -(q**4 + q**2 + 1) * (q * (q**2 + 1) * f0 + f01) * (q**3 * f01 + (q**2 + 1) * f1) / (q * (q**2 + 1) ** 4)
report("R5(i) photons sharing 1 strand + prior crossing: correlation = 0", g1 == 0)
report("R5(ii) photons sharing 2 strands: closed form", sp.simplify(g2 - expect) == 0)
for val in (q * hh, -hh / q):
    gb = sp.simplify(expect.subs({f0: 0, f1: 0, f01: val}))
    report(f"R5(iii) Borromean photons phi01={val}: G = -(q^4+q^2+1) q^2 phi01^2/(q^2+1)^4",
           sp.simplify(gb + (q**4 + q**2 + 1) * q**2 * val**2 / (q**2 + 1) ** 4) == 0, f"(q->1 order: {sp.series(gb, q, 1, 3).removeO()})")

sys.exit(1 if fails else 0)
