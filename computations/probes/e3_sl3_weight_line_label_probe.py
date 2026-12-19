"""E3 weight-line label probe (exact Fraction arithmetic, no measured values).

PREREGISTRATION (written before the first evaluation):
Rule R1. Give each quark strand its U_q(sl3) Cartan weight on the fundamental W
(u,d,s = eps1,eps2,eps3), antiquark the negative weight. The pivotal trace on a
weight line is q^{(wt,2rho)}, 2rho = (2,0,-2). The sector mass of a meson
weight mu is mult(mu) * q^{(mu,2rho)}, mult = weight-space dimension in W (x) W*.
Prediction P1: for every pair of meson weights (K-type, pi-type) the ratio of
sector masses is mult-ratio * q^m, so at q=1 it is at most 3 and never
[3][4] = 12. Prediction P2: at q=2 no ratio equals [3]_q[4]_q = 55.78125.
Multiplicity: 9 pairs of weights (K-type vs pi-type) tested; no hit expected.
Scope: (b) for weight-line labels, by the bound max mult ratio = 3 < 12.
"""
from fractions import Fraction as F
from itertools import product

def qint(n, q):
    return sum(q ** (n - 1 - 2 * k) for k in range(n))

TWO_RHO = (2, 0, -2)
quark = {"u": (1, 0, 0), "d": (0, 1, 0), "s": (0, 0, 1)}

def weight(a, b):  # quark a, antiquark b
    return tuple(x - y for x, y in zip(quark[a], quark[b]))

mult = {}
for a, b in product("uds", repeat=2):
    w = weight(a, b)
    mult[w] = mult.get(w, 0) + 1

def sector(w, q):
    e = sum(x * y for x, y in zip(w, TWO_RHO))
    return mult[w] * q ** e

kaons = [weight(*p) for p in ("us", "ds", "su", "sd")]
pions = [weight(*p) for p in ("ud", "du")]
hits = 0
for q in (F(1), F(2)):
    target = qint(3, q) * qint(4, q)
    print("q =", q, " [3][4] =", target)
    for k in kaons:
        for p in pions:
            r = sector(k, q) / sector(p, q)
            hit = r == target
            hits += hit
            print("  K", k, "pi", p, "ratio", r, "HIT" if hit else "")
print("max mult ratio:", max(mult.values()) / min(mult.values()), "< 12")
print("hits:", hits)
assert hits == 0 and max(mult.values()) / min(mult.values()) < 12

# ---- Route 2 (preregistered before evaluation): E2-type vertex on W, operators fixed ----
# V_s := F2 (d->s matrix unit with K-factors), partner E2. Rule R2a: single vertex.
# Weight conservation: beta acts weight-preservingly, so tau(beta F2) = 0 (trace of a
# weight-lowering operator against a Cartan-commuting word). R2b: weight-zero pair E2F2.
# On W: E2F2 e_d = e_d, else 0, so pivotal tr(K^{2rho} E2F2) = q^0 = 1 against
# tr(K^{2rho}) = [3]; ratio 1/[3] (1/3 at q=1), never [3][4].
for q in (F(1), F(2)):
    ratio = F(1) / qint(3, q)
    print("route2 E2F2 / plain at q =", q, "=", ratio, " target", qint(3, q) * qint(4, q))
    assert ratio != qint(3, q) * qint(4, q)
# Route 1 (backup): rank-3 generation factor with invertible (one-dim) lines g1,g2,g3:
# label trace is a monomial q^m, i.e. the weight-line case above (ratio 1 at q=1).
