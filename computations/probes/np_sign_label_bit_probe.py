#!/usr/bin/env python3
"""M6 probe: n-p sign = label bit of the K=q line (exact sympy, independent Jimbo R).

Checks: (1) only K (not K^-1) gives z_D with this R; (2) refined labelled n-p on V^3 for
both labels; (3) V^3 weight-space trace t and t(1).
Audit: docs/audits/2026-12-05-np-splitting-sign-is-one-label-bit.md. No measured value.
"""
import sympy as sp

q = sp.symbols('q', positive=True)
h = q - 1/q


def kron(*ms):
    out = ms[0]
    for m in ms[1:]:
        out = sp.kronecker_product(out, m)
    return out


R = sp.zeros(4)
R[0, 0] = q; R[3, 3] = q; R[1, 2] = 1; R[2, 1] = 1; R[2, 2] = h
d2 = q + 1/q
for name, k in (("K", sp.diag(q, 1/q)), ("K^-1", sp.diag(1/q, q))):
    full = sp.factor(sp.simplify((kron(k, k) * R).trace() / d2**2))
    # partial quantum trace over the second factor (right closure): Markov needs a scalar
    pt = sp.Matrix(2, 2, lambda a, c: sum(k[j, j] * R[2 * a + j, 2 * c + j] for j in range(2)))
    print(name, "full trace/[2]^2:", full, "; partial trace scalar:",
          sp.simplify(pt[0, 1]) == 0 and sp.simplify(pt[0, 0] - pt[1, 1]) == 0)

I2 = sp.eye(2)
V = kron(R, I2) * kron(I2, R).inv()
V3 = sp.simplify(V**3)


def bits(i):
    return [(i >> 2) & 1, (i >> 1) & 1, i & 1]


def sector(n1):
    return [i for i in range(8) if sum(bits(i)) == n1]


def K3(o):
    # o=+1: line 0 has K=q (corpus: u on line 0)
    return sp.diag(*[q ** (o * sum(1 if b == 0 else -1 for b in bits(i))) for i in range(8)])


for o in (1, -1):
    T = K3(o) * V3
    p = sum(T[i, i] for i in sector(1))   # one strand on line 1
    n = sum(T[i, i] for i in sector(2))   # two strands on line 1
    d = sp.factor(sp.simplify((n - p) / d2**3))
    print("label", "corpus" if o == 1 else "swapped", ": m_n - m_p =", d,
          " sign at q=111/100:", sp.sign(d.subs(q, sp.Rational(111, 100))))
t = sp.factor(sp.simplify(sum(V3[i, i] for i in sector(1))))
print("t = tr_{W_p} V^3 =", t, "; t(1) =", t.subs(q, 1))
# Whole-space Markov traces of V^3 agree for both labels (convention D is label-blind).
print("full trace equal under relabel:",
      sp.simplify((K3(1) * V3).trace() - (K3(-1) * V3).trace()) == 0)
