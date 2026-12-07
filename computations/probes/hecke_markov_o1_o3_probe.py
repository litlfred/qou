#!/usr/bin/env python3
"""Exact checks behind the owner-gated fixes O1-O3 (bean qou-fcsn, parent qou-jvlg).

Symbolic sympy only. No float is formed anywhere: every check is an exact
polynomial / rational-function identity, an exact kernel, or a formal series.

O1  The corpus stochastic crossing K_i = p+ id + p- s_i (prop:hecke-markov-transition)
    acts on S_3. Checks: it is doubly stochastic, its stationary law is uniform
    (not Mallows), and its braid defect K1K2K1 - K2K1K2 = p+^2 p- (S1 - S2) != 0.
    The braiding reading sigma/q (bond move 'create inversion' with prob 1,
    'remove inversion' with prob q^-2) does satisfy the braid relation on S_3, and
    its continuous-time generator has stationary law proportional to q^(2 inv).
O2  The balanced corpus Hecke normalisation (sigma - q)(sigma + q^-1) = 0 becomes
    the unbalanced one (T - Q)(T + 1) = 0 under T = q sigma, with Q = q^2. The
    Mallows / ASEP parameter is Q. Convention C's z_C(q_C) = sqrt(q_C)/(q_C+1)
    equals the balanced q/(q^2+1) exactly when q_C = q^2. So 'q^inv' is the
    Q-variable (C-frame) spelling of the balanced q^(2 inv).
O3  beta_q = t_P = q/(q-1) (def:quantum-temperature) and beta = ln q
    (prop:beta-eq-ln-q-dictionary). With hbar = (q-1)/q, q = 1/(1-hbar):
    ln q * t_P = -ln(1-hbar)/hbar = sum_{k>=0} hbar^k/(k+1) = 1 + hbar/2 + hbar^2/3 + ...
    Every coefficient is positive, so the product is > 1 for every q > 1. It equals 1
    nowhere on q > 1. (Lean: QOU.QBeta.NucleonSplitGibbsEnergy.log_gt_one_sub_inv,
    1 - 1/q < log q, is the same inequality.)
Table  The eigenvalue -q^-1 is negative for q > 0, so it is not a Boltzmann weight.
    The channel probabilities are p+- = |lambda+-| / (q + q^-1).

Run: python3 computations/probes/hecke_markov_o1_o3_probe.py   (exit 0 = all PASS)
"""
import itertools
import sys

import sympy as sp

q = sp.symbols("q", positive=True)
hb = sp.symbols("hbar", positive=True)
results = []


def report(name, ok):
    results.append((name, bool(ok)))
    print(("PASS " if ok else "FAIL ") + name)


perms = list(itertools.permutations(range(3)))
idx = {p: k for k, p in enumerate(perms)}
N = len(perms)


def inv(p):
    return sum(1 for a in range(3) for b in range(a + 1, 3) if p[a] > p[b])


def swap(p, i):
    l = list(p)
    l[i], l[i + 1] = l[i + 1], l[i]
    return tuple(l)


def S(i):
    M = sp.zeros(N, N)
    for p in perms:
        M[idx[p], idx[swap(p, i)]] = 1
    return M


S1, S2 = S(0), S(1)
I = sp.eye(N)
pp = q**2 / (q**2 + 1)
pm = 1 / (q**2 + 1)

# ---------------------------------------------------------------- O1: corpus K_i
K1, K2 = pp * I + pm * S1, pp * I + pm * S2
ones = sp.Matrix([1] * N)
report("O1a K_i row- and column-stochastic on S_3",
       all(sp.simplify(x - 1) == 0 for K in (K1, K2) for x in list(K * ones) + list(K.T * ones)))
uni = ones.T
report("O1b uniform law is stationary for K_1 and K_2",
       all(sp.simplify(e) == 0 for K in (K1, K2) for e in (uni * K - uni)))
mallows = sp.Matrix([[q ** inv(p) for p in perms]])
report("O1c Mallows q^inv is NOT stationary for K_1 (q != 1)",
       sp.simplify((mallows * K1 - mallows)).applyfunc(sp.factor) != sp.zeros(1, N))
defect = (K1 * K2 * K1 - K2 * K1 * K2).applyfunc(sp.simplify)
target = (pp**2 * pm * (S1 - S2)).applyfunc(sp.simplify)
report("O1d braid defect K1K2K1 - K2K1K2 = p+^2 p- (S1 - S2)",
       (defect - target).applyfunc(sp.simplify) == sp.zeros(N, N))
report("O1e that defect is non-zero for every q > 0 (p+^2 p- = q^4/(q^2+1)^3 > 0, S1 != S2)",
       sp.simplify(pp**2 * pm - q**4 / (q**2 + 1) ** 3) == 0 and S1 != S2)


# ---------------------------------------------------------------- O1/O2: braiding reading sigma/q
def B(i):
    """Bond i stochastic update of T = sigma/q: create an inversion with prob 1,
    remove one with prob q^-2."""
    M = sp.zeros(N, N)
    for p in perms:
        t = swap(p, i)
        if inv(t) > inv(p):
            M[idx[p], idx[t]] = 1
        else:
            M[idx[p], idx[t]] = q**-2
            M[idx[p], idx[p]] = 1 - q**-2
    return M


B1, B2 = B(0), B(1)
report("O1f sigma/q bond updates are row-stochastic",
       all(sp.simplify(x - 1) == 0 for M in (B1, B2) for x in M * ones))
report("O1g sigma/q satisfies the braid relation on S_3: B1B2B1 = B2B1B2",
       (B1 * B2 * B1 - B2 * B1 * B2).applyfunc(sp.simplify) == sp.zeros(N, N))
L = (B1 - I) + (B2 - I)
m2 = sp.Matrix([[q ** (2 * inv(p)) for p in perms]])
report("O2a continuous-time sigma/q generator: q^(2 inv) is stationary",
       (m2 * L).applyfunc(sp.simplify) == sp.zeros(1, N))
report("O2b ... and q^inv is not (q != 1)",
       (mallows * L).applyfunc(sp.simplify) != sp.zeros(1, N))
ker = (L.T).nullspace()
report("O2c the stationary law of sigma/q is unique (1-dim kernel)", len(ker) == 1)

# ---------------------------------------------------------------- O2: C/D variable
s = sp.symbols("sigma")
T = q * s
report("O2d T = q sigma maps (sigma-q)(sigma+q^-1) to (T-q^2)(T+1)/q^2",
       sp.expand((T - q**2) * (T + 1) - q**2 * (s - q) * (s + 1 / q)) == 0)
qC = q**2
zC = sp.sqrt(qC) / (qC + 1)
report("O2e z_C(q_C = q^2) = q/(q^2+1): the C-frame variable is the square of the balanced q",
       sp.simplify(zC - q / (q**2 + 1)) == 0)

# ---------------------------------------------------------------- O3: two inverse temperatures
q_of_h = 1 / (1 - hb)
tP = sp.simplify((q / (q - 1)).subs(q, q_of_h))
report("O3a t_P = 1/hbar under q = 1/(1-hbar)", sp.simplify(tP - 1 / hb) == 0)
report("O3b ln q = -ln(1-hbar) under q = 1/(1-hbar)",
       sp.simplify(sp.expand_log(sp.log(q_of_h), force=True) + sp.log(1 - hb)) == 0)
prod = -sp.log(1 - hb) / hb
ser = sp.series(prod, hb, 0, 6).removeO()
report("O3c ln q * t_P = 1 + hbar/2 + hbar^2/3 + hbar^3/4 + hbar^4/5 + hbar^5/6 + O(hbar^6)",
       sp.expand(ser - sum(hb**k / (k + 1) for k in range(6))) == 0)
#  d/dh [h * prod] = d/dh [-ln(1-h)] = 1/(1-h) = sum_k h^k, and h*prod vanishes at h = 0,
#  so h*prod = sum_k h^(k+1)/(k+1): coefficient of h^k in prod is 1/(k+1) > 0 for all k.
ser12 = sp.series(prod, hb, 0, 12).removeO()
report("O3d d/dh[-ln(1-h)] = 1/(1-h) and coefficients 1/(k+1) through h^11 (all > 0 => product > 1 on 0<h<1)",
       sp.simplify(sp.diff(-sp.log(1 - hb), hb) - 1 / (1 - hb)) == 0
       and sp.expand(ser12 - sum(hb**j / (j + 1) for j in range(12))) == 0)

# ---------------------------------------------------------------- table rows
lam_p, lam_m = q, -1 / q
report("T1 eigenvalue -q^-1 < 0 for q > 0 (not a Boltzmann weight)", sp.ask(sp.Q.negative(lam_m)))
report("T2 p+- = |lambda+-| / (q + q^-1)",
       sp.simplify(pp - lam_p / (q + 1 / q)) == 0 and sp.simplify(pm - (-lam_m) / (q + 1 / q)) == 0)

bad = [n for n, ok in results if not ok]
print(f"\n{len(results) - len(bad)}/{len(results)} PASS")
sys.exit(1 if bad else 0)
