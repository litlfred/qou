#!/usr/bin/env python3
"""Compute impact of reading the heat factor 2 as [2]_q in Form C.  NUMERICAL PROBE, NOT A PROOF.

Baseline (as on main): μ₁ = 1/(8π) = 1/(2 · 2π · 2),  H = [2]_q μ₁,  c₂ = [2]_q μ₁² Δ_B3.
Variant  (not adopted): μ₁ = 1/(2 · 2π · [2]_q),     same H, c₂ formulas with that μ₁,
so H = 1/(4π) exactly and c₂ = Δ_B3/(16π² [2]_q).
CODATA appears only in the comparison column; it chooses nothing.
"""
from mpmath import mp, mpf, zeta, polylog, log, pi
import sys as _sx; from pathlib import Path as _Px  # noqa: E401
_sx.path.insert(0, str(_Px(__file__).resolve().parents[2]))
from exact_algebraic import schwinger_branch  # certified cut of the perturbative branch (qou-sdx8)
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: E402

set_compute_dps(50)
q = mpf(Q_50_DIGIT_STR)   # proton pin (Carl, Nov 28)
CODATA = mpf("137.035999177")           # comparison only

s2 = q + 1 / q
qi = lambda n: (q ** n - q ** -n) / (q - 1 / q)
T, Z, h2 = q * qi(9) * qi(10), 2 / (3 * pi), (q - 1 / q) ** 2
D = zeta(3) - polylog(3, q ** -2)


def inv_alpha(mu1):
    H, c2 = s2 * mu1, s2 * mu1 ** 2 * D
    # f(a) = 1/a - (T + Z + a*H*(1 - h2*a) + c2*a^2) = 0 is the cubic
    #   (H*h2 - c2) a^3 - H a^2 - (T + Z) a + 1 = 0, i.e. schwinger_branch's cubic with
    #   T -> T + Z and c*H = H*h2 - c2. The branch continuing a = 1/(T+Z) is the one the
    #   former findroot(f, 1/137) converged to.
    return 1 / schwinger_branch(T + Z, H, h2 - c2 / H), H, c2


rows = [("baseline  mu1 = 1/(8 pi)", 1 / (8 * pi)),
        ("variant   mu1 = 1/(4 pi [2]_q)", 1 / (4 * pi * s2)),
        ("corpus q-heat (dt = q^-2 Lap)  mu1 = q^2/(8 pi)", q ** 2 / (8 * pi)),
        ("mixed Reeb x horizontal plane  mu1 = q/(8 pi)", q / (8 * pi))]
base = None
print(f"q0 = {q}   [2]_q = {mp.nstr(s2, 20)}   [2]_q/2 - 1 = {mp.nstr(s2/2-1, 6)}\n")
for name, mu1 in rows:
    A, H, c2 = inv_alpha(mu1)
    base = base if base is not None else A
    print(f"{name}\n  H = {mp.nstr(H, 15)}  c2 = {mp.nstr(c2, 12)}\n  1/alpha = {mp.nstr(A, 25)}"
          f"\n  shift vs baseline = {mp.nstr(A - base, 6)} ({mp.nstr((A-base)/base*1e9, 5)} ppb)"
          f"\n  [comparison only] 1/alpha - CODATA = {mp.nstr(A - CODATA, 6)}"
          f" ({mp.nstr((A-CODATA)/CODATA*1e9, 5)} ppb)\n")
