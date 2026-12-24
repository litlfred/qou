#!/usr/bin/env python3
"""Exact ħ-jet of the Form C two-loop defect Δ_B3(q) = ζ(3) − Li₃(q⁻²), and the
certified cut it gives on α_EM's two-loop term.  NUMERICAL PROBE, NOT A PROOF.

Lean companions:
  QOU/Core/BlochDefectJet.lean                         exact coefficients (divided powers), parity
  QOU/Transcendental/Core/BlochDefectJet.lean          Taylor coefficients e_k = a_k / k!
  QOU/Transcendental/MassTheory/BlochDefectExactJet.lean  the cut (on the cited expansion)

x = 2ħ = 2 log q.  Δ(x) = ζ(2)x + (x²/2)(log x − 3/2) + Σ_{k≥3} e_k x^k,
e_k = B_{k−2}/((k−2)·k!), e_k = 0 for odd k ≥ 5.
Cut (Lean deltaB3_jet_cut):  |Δ − main − Σ_{m<M} e_{2m+4}x^{2m+4}| ≤ (π²x²/72) r^{M+1}/(1−r),
r = (x/2π)².

The α comparison at the end uses CODATA only as a comparison, never as an input.
Usage:  python3 jet_cut_table.py [q]      (default: the proton pin q₀)
"""
import sys
import sys as _sx; from pathlib import Path as _Px  # noqa: E401
_sx.path.insert(0, str(_Px(__file__).resolve().parents[2]))
from exact_algebraic import schwinger_branch  # certified cut of the perturbative branch (qou-sdx8)
from fractions import Fraction
from mpmath import mp, mpf, zeta, polylog, log, pi, bernoulli, factorial
from qou_substrate.precision import set_compute_dps  # noqa: E402

set_compute_dps(60)
Q0 = "1.109978582751380807591669"   # proton pin (Carl, Nov 28); see q_parameter.py
q = mpf(sys.argv[1]) if len(sys.argv) > 1 else mpf(Q0)


def e_exact(k):
    """e_k as an exact rational, from sympy-free Bernoulli numbers (B_1 = −1/2)."""
    from sympy import bernoulli as sb, factorial as sf, Rational
    n = k - 2
    B = Rational(-1, 2) if n == 1 else sb(n)
    return Fraction(int((B / (n * sf(k))).p), int((B / (n * sf(k))).q))


hb = log(q)
x = 2 * hb
D_true = zeta(3) - polylog(3, q ** -2)
main = pi ** 2 / 6 * x + x ** 2 / 2 * (log(x) - mpf(3) / 2) + mpf(-1) / 12 * x ** 3
r = (x / (2 * pi)) ** 2

print(f"q = {mp.nstr(q, 25)}   ħ = log q = {mp.nstr(hb, 20)}   r = (ħ/π)² = {mp.nstr(r, 6)}")
print(f"Δ_B3(q) (mpmath polylog)      = {mp.nstr(D_true, 40)}\n")
print("exact coefficients (x-jet e_k, ħ-jet 2^k e_k):")
for k in range(3, 15):
    e = e_exact(k)
    print(f"  k={k:2d}  e_k = {str(e):>22s}   ħ^k coeff = {str(e * 2 ** k):>18s}")
print()
print(" M   jet value                                    true − jet      certified bound")
S = main
for M in range(0, 9):
    if M > 0:
        k = 2 * (M - 1) + 4
        e = e_exact(k)
        S += mpf(e.numerator) / e.denominator * x ** k
    bound = pi ** 2 * x ** 2 / 72 * r ** (M + 1) / (1 - r)
    err = D_true - S
    ok = abs(err) <= bound
    print(f"{M:2d}  {mp.nstr(S, 40):44s} {mp.nstr(err, 4):>14s}  {mp.nstr(bound, 4):>12s}  {'ok' if ok else 'FAIL'}")

# Impact on α_EM (Form C).  c₂ = [2]_q Δ / (64π²) is the conditional normalisation μ₁ = 1/(8π).
s2 = q + 1 / q
qi = lambda n: (q ** n - q ** -n) / (q - 1 / q)
T = q * qi(9) * qi(10)
Z = 2 / (3 * pi)
H = s2 / (8 * pi)
h2 = (q - 1 / q) ** 2


def inv_alpha(c2):
    # f(a) = 1/a - (T + Z + a*H*(1 - h2*a) + c2*a^2) = 0 is the cubic
    #   (H*h2 - c2) a^3 - H a^2 - (T + Z) a + 1 = 0, i.e. schwinger_branch's cubic with
    #   T -> T + Z and c*H = H*h2 - c2. The branch continuing a = 1/(T+Z) is the one the
    #   former findroot(f, 1/137) converged to.
    return 1 / schwinger_branch(T + Z, H, h2 - c2 / H)


A_true = inv_alpha(s2 * D_true / (64 * pi ** 2))
print("\nForm C 1/α at this q, two-loop defect from the jet truncated at order M:")
print(" M   1/α                                   |shift| from exact   first-order bound 2·δc₂·α²")
S = main
for M in range(0, 7):
    if M > 0:
        k = 2 * (M - 1) + 4
        e = e_exact(k)
        S += mpf(e.numerator) / e.denominator * x ** k
    A = inv_alpha(s2 * S / (64 * pi ** 2))
    bound = pi ** 2 * x ** 2 / 72 * r ** (M + 1) / (1 - r)
    # first-order propagation δ(1/α) ≈ δc₂·α², doubled for slack; not a proof
    cert = s2 / (64 * pi ** 2) * bound * (1 / mpf(137)) ** 2 * 2
    print(f"{M:2d}  {mp.nstr(A, 30):38s} {mp.nstr(abs(A - A_true), 4):>12s}  {mp.nstr(cert, 4):>14s}")
print(f"\nrelative: M = 1 already ≤ {mp.nstr(s2/(64*pi**2)*pi**2*x**2/72*r**2/(1-r)*2/mpf(137)**3, 3)} in 1/α (1 ppQ = 1e-15).")
print("\nLeading term: c₂ = [2]_q·ħ/192 + O(ħ² log ħ): the π² of μ₁² cancels against ζ(2).")
print(f"  [2]_q ħ/192 = {mp.nstr(s2*hb/192, 15)}   c₂ = {mp.nstr(s2*D_true/(64*pi**2), 15)}")
