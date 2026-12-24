#!/usr/bin/env python3
"""m_K/m_pi strand route, round 2 (bean qou-mk34). Exact, no floats.

Pre-registered in PREREGISTRATION.md (same directory).

Item 2: at q = 1 the convention-D trace T_n = sum_{lambda <= 2 rows}
[lambda1 - lambda2 + 1]_q chi_lambda equals 2^{c(w)} on every class of S_3 and
S_4 (c = number of cycles). Every braid word maps at q = 1 to its permutation,
so T_K(1)/T_pi(1) is a power of 2 for ANY pair of words, never 12.
Item 1: under N26 both mesons carry the Hopf word sigma_0^{+-2}; its trace is
computed so the reader sees the two mesons get the same value.
"""
from fractions import Fraction
import sympy as sp

q = sp.symbols('q', positive=True)
def qint(n): return sp.cancel((q**n - q**-n) / (q - 1/q))

# Character tables (classes listed with cycle counts), standard.
S3 = {'classes': [('e', 3), ('(12)', 2), ('(123)', 1)],
      'chi': {(3,): [1, 1, 1], (2, 1): [2, 0, -1], (1, 1, 1): [1, -1, 1]}}
S4 = {'classes': [('e', 4), ('(12)', 3), ('(12)(34)', 2), ('(123)', 2), ('(1234)', 1)],
      'chi': {(4,): [1, 1, 1, 1, 1], (3, 1): [3, 1, -1, 0, -1], (2, 2): [2, 0, 2, -1, 0],
              (2, 1, 1): [3, -1, -1, 0, 1], (1, 1, 1, 1): [1, -1, 1, 1, -1]}}

ok = True
for name, G in [('S3', S3), ('S4', S4)]:
    for k, (cls, c) in enumerate(G['classes']):
        T1 = sum((lam[0] - (lam[1] if len(lam) > 1 else 0) + 1) * chi[k]
                 for lam, chi in G['chi'].items() if len(lam) <= 2)
        good = (T1 == 2 ** c)
        ok &= good
        print(f'{name} {cls:9s} cycles={c}  T_D(q=1)={T1:3d}  2^c={2**c:3d}  {"OK" if good else "FAIL"}')

# The corpus's own n=3 trace weights are [4]chi_(3) + [2]chi_(2,1): at q=1, 4 and 2.
assert qint(4).subs(q, 1) == 4 and qint(2).subs(q, 1) == 2
print('corpus n=3 weights at q=1: [4]=4, [2]=2  (match lambda1-lambda2+1)')

# 12 is not a ratio of powers of 2 (nor is 144; sqrt 12 is irrational).
ratios = {Fraction(2) ** e for e in range(-20, 21)}
for target in (12, 144, Fraction(1, 12), Fraction(1, 144)):
    assert Fraction(target) not in ratios
print('12, 144, 1/12, 1/144 are not powers of 2 (exponents -20..20 shown; Lean proves all)')
P34_at_1 = (qint(3) * qint(4)).subs(q, 1)
print('[3][4] at q=1 =', P34_at_1)

# Item 1: N26 Hopf word sigma_0^{+-2} in H_2(q): eigenvalue q^{+-2} on (2), q^{-+2} on (1,1).
for sgn in (+1, -1):
    T = sp.simplify(qint(3) * q ** (2 * sgn) + qint(1) * q ** (-2 * sgn))
    print(f'Hopf word sigma_0^{2*sgn:+d}: T_D = {sp.factor(T)},  T_D(1) = {T.subs(q, 1)}  (= 2^2, closure has 2 components)')
print('N26: pion and kaon both carry the Hopf class. A function of the word gives ratio 1 (same chirality); for this trace the mirror pair gives q^(+-2). Neither is [3][4].')
print('ALL CHECKS PASS' if ok else 'A CHECK FAILED')
raise SystemExit(0 if ok else 1)
