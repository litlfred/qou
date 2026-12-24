#!/usr/bin/env python3
"""Probe D: C1's [E,F] insertion as the exclusion process's own U_q(sl2) symmetry.

Preregistration: PREREGISTRATION.md, "Round 2" (committed before this ran). Exact sympy.
Photon: gamma = 1 + p0*s0 + p1*s1 + p01*s0*s1^{-1}; pair words gens[a]*gens[b].
"""
import itertools
import json
import os

import sympy as sp

q = sp.Symbol("q", positive=True)
Q, h, qd2 = q**2, q - 1 / q, q + 1 / q
U = sp.zeros(4, 4)
U[2, 2] = 1; U[1, 2] = -1; U[1, 1] = q**-2; U[2, 1] = -q**-2
SIG = sp.simplify((Q * sp.eye(4) - (Q + 1) / (1 + q**-2) * U) / q)  # asep_hecke_probe.py SIG
kp, I2 = sp.kronecker_product, sp.eye(2)
s0, s1 = kp(SIG, I2), kp(I2, SIG)
s1i = s1 - h * sp.eye(8)
C = list(itertools.product((0, 1), repeat=3))
N = [sum(c) for c in C]
rho = Q / (1 + Q)
mu = [rho**n * (1 - rho)**(3 - n) for n in N]


def qint(m):
    return sp.cancel((q**m - q**-m) / (q - 1 / q))


def st(M, n):
    return sp.cancel(sum(M[j, j] for j in range(8) if N[j] == n))


def eps(M):
    return sp.cancel((st(M, 1) / q - q * st(M, 2)) / qd2**3)


def F(M):
    return sp.cancel(sum(mu[j] * qint(2 * N[j] - 3) * M[j, j] for j in range(8)))


gens = [sp.eye(8), s0, s1, (s0 * s1i).applyfunc(sp.cancel)]
words = {f"pair{a}{b}": (gens[a] * gens[b]).applyfunc(sp.cancel) for a in range(4) for b in range(4)}
V = s0 * s1i
words["V3"] = (V * V * V).applyfunc(sp.cancel)

checks = []


def report(name, ok, detail=""):
    checks.append({"check": name, "pass": bool(ok), "detail": detail})
    print(("PASS " if ok else "FAIL ") + name + (("  " + detail) if detail else ""))


# Bernoulli(rho_D) is the K-twist on every sector: mu(N) = q^(2N-3)/[2]^3
report("D0 mu_rhoD(N) = q^(2N-3)/[2]^3 on all four sectors",
       all(sp.cancel(mu[j] - q**(2 * N[j] - 3) / qd2**3) == 0 for j in range(8)))

ok1 = True
for W in words.values():
    chi3 = W[0, 0]
    ok1 &= sp.cancel(W[7, 7] - chi3) == 0 and sp.cancel(st(W, 1) - st(W, 2)) == 0
report("D1 tr_{N=0} = tr_{N=3} = chi_(3), tr_{N=1} = tr_{N=2} on V^3 and 16 pair words", ok1)

kV = sp.factor(sp.cancel(F(words["V3"]) / eps(words["V3"])))
same = sp.cancel(sp.diff(kV, q)) == 0 and all(
    sp.cancel(F(W) - kV * eps(W)) == 0 for W in words.values())
report("D2 [prereg verdict] F = k*eps with constant k (positive iff true)", same, f"k(V3) = {kV}")

c3 = (q**3 - q**-3) * qint(3) / qd2**3
ok3 = all(sp.cancel(F(W) - (-eps(W) + c3 * W[0, 0])) == 0 for W in words.values())
report("D3 F = -eps + (q^3 - q^-3)[3]_q chi_(3)/[2]^3 on V^3 and 16 pair words", ok3)

# Hecke-character form of eps: eps = -h (chi_(3) + chi_(2,1))/[2]^3
ok4 = all(sp.cancel(eps(W) + h * st(W, 1) / qd2**3) == 0 for W in words.values())
report("D4 eps = -h * tr_{N=1}/[2]^3 = -h (chi_(3) + chi_(2,1))/[2]^3", ok4)

out = {"probe": "markov_lens_symmetry_probe", "preregistration": "PREREGISTRATION.md Round 2",
       "k_V3": str(kV), "chi3_V3": str(words["V3"][0, 0]), "checks": checks}
with open(os.path.join(os.path.dirname(os.path.abspath(__file__)),
                       "markov_lens_symmetry_probe.result.json"), "w") as fh:
    json.dump(out, fh, indent=1)
