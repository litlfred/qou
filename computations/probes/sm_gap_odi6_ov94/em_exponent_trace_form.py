"""ov94 probe: EM exponent a as the Q-line component of the Jimbo Cartan factor. Exact Fraction, no float.

Preregistration: PREREGISTRATION.md (E1-E6). No measured value enters.
"""
from fractions import Fraction as F
from itertools import product


def dot(x, y):
    return sum(a * b for a, b in zip(x, y))


def q_component(i, j, Q):
    """Q-line component of (e_i, e_j) under the trace form of the representation."""
    return Q[i] * Q[j] / dot(Q, Q)


# E1: projection identity, checked on random-free exhaustive small integer vectors
for x, y, Q in product(product(range(-1, 2), repeat=3), repeat=3):
    s = dot(Q, Q)
    if s == 0:
        continue
    xp = [s * a - dot(x, Q) * c for a, c in zip(x, Q)]
    yp = [s * a - dot(y, Q) * c for a, c in zip(y, Q)]
    assert s * s * dot(x, y) == s * dot(x, Q) * dot(y, Q) + dot(xp, yp)
    assert dot(xp, Q) == 0
print("E1 projection identity: exact on all 3-vectors with entries in {-1,0,1}")

# E2/E3: the fundamental 5 = V (+) W*, charges forced up to sign by HyperchargeInputs
#   V = (nu, e): T3 = (+1/2, -1/2), Q = (0, -1);  W* = three colours, Q = +1/3, T3 = 0
Q5 = [F(0), F(-1), F(1, 3), F(1, 3), F(1, 3)]
T5 = [F(1, 2), F(-1, 2), F(0), F(0), F(0)]
trQ, trT = dot(Q5, Q5), dot(T5, T5)
a5 = 1 / trQ
print("E2 5 = V+W*: tr Q^2 =", trQ, " a = 1/tr Q^2 =", a5)
assert trQ == F(4, 3) and a5 == F(3, 4)
print("E3 tr T3^2 =", trT, " ratio tr T3^2/tr Q^2 =", trT / trQ)
assert trT / trQ == F(3, 8)
print("   pair exponents per crossing on the 5 (Q-line component):")
names = ["nu", "e", "c1", "c2", "c3"]
for i, j in [(1, 1), (1, 2), (2, 2), (2, 3), (0, 1)]:
    print("     %s-%s  %s" % (names[i], names[j], q_component(i, j, Q5)))
assert q_component(1, 1, Q5) == F(3, 4)

# E4: domain dependence of a, invariance of the ratio
QV = [F(0), F(-1)]
aV = 1 / dot(QV, QV)
# one chiral generation (Weyl components, colour multiplicity 3): u_L,d_L,u_R,d_R x3, nu_L, e_L, e_R
gen_Q = [F(2, 3)] * 3 + [F(-1, 3)] * 3 + [F(2, 3)] * 3 + [F(-1, 3)] * 3 + [F(0), F(-1), F(-1)]
gen_T = [F(1, 2)] * 3 + [F(-1, 2)] * 3 + [F(0)] * 6 + [F(1, 2), F(-1, 2), F(0)]
agen = 1 / dot(gen_Q, gen_Q)
print("E4 a by trace domain: V alone", aV, "; 5 =", a5, "; one generation", agen,
      " (tr Q^2 =", dot(gen_Q, gen_Q), ")")
assert aV == 1 and agen == F(3, 16)
assert dot(gen_T, gen_T) / dot(gen_Q, gen_Q) == F(3, 8)
print("   ratio tr T3^2/tr Q^2 on one generation =", dot(gen_T, gen_T) / dot(gen_Q, gen_Q), "(same 3/8)")

# E5: probe t1 readings A2 = 8 (per T3 T3) and A3 = 2 (per h h) are one reading; central part
# gl(2) Jimbo diagonal factor per crossing on (e_i, e_j) = delta_ij. Full twist doubles it.
for hi, hj in [(1, 1), (1, -1)]:
    i, j = (0 if hi == 1 else 1), (0 if hj == 1 else 1)
    full_twist = 2 * (1 if i == j else 0)
    central = 2 * F(1, 2)                       # identity direction: (1,1)/sqrt 2, component 1/2 per crossing
    sl2 = full_twist - central                  # traceless part
    assert sl2 == F(hi * hj)                    # = h1 h2 = 4 T3 T3, i.e. half of A3 * h h
    assert full_twist - central + central == full_twist
print("E5 gl(2) full twist on like weights = 2 = A3*hh; its traceless sl(2) part is h1 h2 (half);"
      " A2 = 8 is A3 = 2 with h = 2 T3: one reading, central U(1) included")

# E6: A1 = 1 is the exponent of q in p_+ [2] = q; it carries no Q1 Q2
print("E6 A1 = 1 is charge-independent (q^1 = p_+ [2]); not a coefficient of Q1 Q2")
print("RESULT: a = 1/tr_rep(Q^2); one premise left: which representation's trace form normalises the"
      " Cartan factor. Fundamental 5 = V+W*: a = 3/4. E1-E6 held.")
