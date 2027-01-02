"""qou-qcov scale stage: comparison column for the magnetic n-p energy (not wired).

Preregistered in docs/audits/2026-12-19-qcov-charge-diagonal-insertions-are-scalar.md
section "Scale preregistration". The scale c_em is NOT derived (S1). This probe only rescales the
2026-12-03 labelled-reading magnetic energy (np_em_unit_magnetic, +0.01011222612 MeV at factor -1/3)
by the q0 charge-spin factors of stages 2 and 3. Exact Fractions; square roots by math.isqrt.
"""
import sys, pathlib
from fractions import Fraction as Fr

def isqrt(n: int) -> int:
    if n < 0:
        raise ValueError("isqrt() argument must be nonnegative")
    if n < 2:
        return n
    x = 1 << ((n.bit_length() + 1) >> 1)
    while True:
        y = (x + n // x) >> 1
        if y >= x:
            return x
        x = y
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[2] / "tools/qou-substrate/python"))
from qou_substrate.constants import Q_50_DIGIT_STR

D = 40
def sqrtfr(x):
    return Fr(isqrt(x.numerator * 10**(2*D) // x.denominator), 10**D)
def dec(x, d=12):
    n = abs(x.numerator) * 10**d // x.denominator
    return ('-' if x < 0 else '') + str(n // 10**d) + '.' + str(n % 10**d).zfill(d)

def f_swap(q):  # stage 2, classical flavour swap, J=1/2 branch, n - p
    disc = 13*q**4 - 16*q**3 + 42*q**2 - 16*q + 13
    return Fr(7*q*q + 4*q + 7) / (9*(q*q + 1)) - 2*(q*q + 4*q + 1 + sqrtfr(disc)) / (9*(q*q + 1)) \
        if isinstance(q, Fr) else None

q0 = Fr(Q_50_DIGIT_STR)
E_reading = Fr("0.01011222612")   # MeV, np_em_unit_magnetic M4 arm, at factor -1/3
f_qexch = Fr("-0.335097589155")   # stage 3 probe output at q0 (12 digits)
checks = []
def check(name, ok, val=""):
    checks.append(ok); print(("PASS " if ok else "FAIL ") + name, val)

check("q=1 swap factor is -1/3", f_swap(Fr(1)) == Fr(-1, 3), dec(f_swap(Fr(1))))
fs = f_swap(q0)
E_swap = E_reading * fs / Fr(-1, 3)
E_qex = E_reading * f_qexch / Fr(-1, 3)
print("q0 swap factor", dec(fs), " q-exchange factor", dec(f_qexch))
print("Delta E_M (reading) swap  =", dec(E_swap), "MeV")
print("Delta E_M (reading) q-exch=", dec(E_qex), "MeV")
check("prediction: swap within 1e-4 MeV of reading", abs(E_swap - E_reading) < Fr(1, 10**4), dec(E_swap - E_reading))
check("prediction: q-exch within 1e-4 MeV of reading", abs(E_qex - E_reading) < Fr(1, 10**4), dec(E_qex - E_reading))
check("sign kept: both > 0 (magnetic opposes Coulomb)", E_swap > 0 and E_qex > 0)
print(f"{sum(checks)}/{len(checks)} checks pass")
sys.exit(0 if all(checks) else 1)
