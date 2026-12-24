"""Round-2 probe for eightfold gaps E6 and E1 (preregistered in
docs/audits/2026-12-13-eightfold-e1-e2-e6-census.md, Round 2, committed 4f3c2f956
before this file existed). Exact arithmetic only (Fraction / sympy); no measured input.

P-E6c twist patterns per handedness = 15, charge multiset = SM LH multiset
P-E6d multiset invariant under Q -> -Q; mirror LH multiset = generation LH multiset
P-E6e one neutral pattern per handedness (room argument)
P-E6f ribbon twist q^<l,l+2rho> equal on an sl3 weight and its dual
P-E1b [N][N-1]/[2] == [N] iff N == 3 (generic q > 1)
"""
from collections import Counter
from fractions import Fraction as F
from itertools import product
import sympy as sp

results = {}

# P-E6c
pats = [t for t in product((-1, 0, 1), repeat=3) if not (1 in t and -1 in t)]
twist_Q = Counter(F(sum(t), 3) for t in pats)
sm_LH = Counter()
for Q, mult in [(F(2, 3), 3), (F(-1, 3), 3),   # Q_L doublet: u, d (3 colours)
                (F(-2, 3), 3), (F(1, 3), 3),   # u^c, d^c
                (F(0), 1), (F(-1), 1),         # L doublet: nu, e
                (F(1), 1)]:                    # e^c
    sm_LH[Q] += mult
results["P-E6c"] = (len(pats) == 15 and twist_Q == sm_LH)
print("P-E6c patterns:", len(pats), "| twist charges == SM LH charges:", twist_Q == sm_LH)

# P-E6d
neg = lambda c: Counter({-k: v for k, v in c.items()})
results["P-E6d"] = (neg(twist_Q) == twist_Q and neg(sm_LH) == sm_LH)
print("P-E6d twist multiset symmetric:", neg(twist_Q) == twist_Q,
      "| mirror LH multiset == generation LH multiset:", neg(sm_LH) == sm_LH)

# P-E6e
neutral = sum(1 for t in pats if sum(t) == 0 and t == (0, 0, 0))
neutral_any = sum(1 for t in pats if sum(t) == 0)
gen_plus_mirror_neutral = 2 * sm_LH[F(0)]
vectorlike_5_5bar_neutral = sm_LH[F(0)] + 2   # 5bar=(d^c,L) and 5=(d,Lbar) each carry one neutral
results["P-E6e"] = (neutral_any == 1)
print("P-E6e neutral patterns per handedness:", neutral_any,
      "| needed: generation+mirror", gen_plus_mirror_neutral,
      "| generation+vector-like 5+5bar", vectorlike_5_5bar_neutral)

# P-E6f  sl3: weights in fundamental-weight basis (a,b); <l,m> via inverse Cartan /3 form
G = sp.Matrix([[2, 1], [1, 2]]) / 3      # Gram of fundamental weights for sl3
rho = sp.Matrix([1, 1])
def C(a, b):
    l = sp.Matrix([a, b]); return (l.T * G * (l + 2 * rho))[0]
pairs = {"fundamental 3 vs 3bar": ((1, 0), (0, 1)), "adjoint (self-dual)": ((1, 1), (1, 1)),
         "Sym^2 6 vs 6bar": ((2, 0), (0, 2)), "Lambda^2 3 = 3bar vs 3": ((0, 1), (1, 0))}
ok = True
for name, (l, m) in pairs.items():
    eq = sp.simplify(C(*l) - C(*m)) == 0
    ok &= eq
    print(f"P-E6f {name}: C = {C(*l)}, {C(*m)}, equal: {eq}")
results["P-E6f"] = ok

# P-E1b
q = sp.symbols("q", positive=True)
qi = lambda n: sum(q ** (n - 1 - 2 * k) for k in range(n))   # [n]_q, symmetric
zeros = []
for N in range(2, 13):
    d = sp.simplify(qi(N) * qi(N - 1) / qi(2) - qi(N))
    if d == 0:
        zeros.append(N)
    # also at a rational q > 1, exactly
    assert (d.subs(q, sp.Rational(11, 10)) == 0) == (d == 0)
results["P-E1b"] = (zeros == [3])
print("P-E1b N in 2..12 with dim_q Lambda^2 V == dim_q V*:", zeros)

print("ALL PREREGISTERED PREDICTIONS HELD:", all(results.values()), results)
