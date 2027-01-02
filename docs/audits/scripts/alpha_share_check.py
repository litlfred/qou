#!/usr/bin/env python3
"""Audit 2027-01-02 (alpha share check): exact/high-precision checks.

1. Exact (sympy): sum_{k=1}^n [2k] = [n][n+1] and the share cancellation, n <= 12.
2. Exact (sympy): bar (q -> 1/q) fixes [n] and swaps the two letter shares.
3. 60-digit (mpmath): q0[9][10] at the registered proton pin, its bar image, and the
   symmetric reading. The CODATA value is printed as a comparison only; nothing is chosen by it.
"""
import sympy as sp
import mpmath as mp

q = sp.symbols('q', positive=True)
def qn(n, x=q):
    return sp.simplify((x**n - x**-n) / (x - 1/x))

ok = 0; tot = 0
for n in range(1, 13):
    N = qn(n) * qn(n + 1)
    tot += 1; ok += sp.simplify(sum(qn(2 * k) for k in range(1, n + 1)) - N) == 0
    pV = qn(2) / N; pl = (1/q) / qn(2)
    tot += 1; ok += sp.simplify(pV * pl - 1 / (q * N)) == 0
    tot += 1; ok += sp.simplify(qn(n).subs(q, 1/q) - qn(n)) == 0
    tot += 1; ok += sp.simplify((1 / (q * N)).subs(q, 1/q) - q / N) == 0
print(f"exact checks: {ok}/{tot}")

mp.mp.dps = 60
Q0 = mp.mpf("1.1099785827513808075916690956107688798744991218736")  # registered proton pin
def qf(n, x):
    return (x**n - x**-n) / (x - 1/x)
P = qf(9, Q0) * qf(10, Q0)
T_qi = Q0 * P          # 1/alpha for the qi-letter reading, 1/(q[9][10])
T_q = P / Q0           # 1/alpha for the q-letter reading, q/([9][10])
T_sym = P              # 1/alpha for the whole V with no letter, or sqrt(ab) reading
two3pi = 2 / (3 * mp.pi)
CODATA = mp.mpf("137.035999177")  # CODATA 2022, comparison only
print("[9][10] at q0          =", mp.nstr(P, 20))
print("q0[9][10]  (qi letter) =", mp.nstr(T_qi, 20))
print("[9][10]/q0 (q letter)  =", mp.nstr(T_q, 20))
print("alpha (qi letter)      =", mp.nstr(1 / T_qi, 20))
print("2/(3 pi)               =", mp.nstr(two3pi, 20))
print("q0[9][10] + 2/(3 pi)   =", mp.nstr(T_qi + two3pi, 20))
print("-- comparison only --")
print("CODATA 2022 minus q0[9][10]          =", mp.nstr(CODATA - T_qi, 15))
print("relative                             =", mp.nstr((T_qi - CODATA) / CODATA, 6))
print("CODATA minus (q0[9][10] + 2/(3 pi))  =", mp.nstr(CODATA - T_qi - two3pi, 15))
print("CODATA minus [9][10]/q0              =", mp.nstr(CODATA - T_q, 15))
