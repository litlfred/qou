#!/usr/bin/env python3
# polynomial_q_not_applicable: comparison probe (scope a). Calibration inputs
#   (Cal_pi, nucleon mass) enter as labelled values from the corpus tables.
"""N47 saturation probe: does a Pauli-pressure saturation fix d/a?

Preregistered in PREREGISTRATION.md beside this file (commit 69b851545aa, pushed
before this file existed). Model, normalisation and predictions are fixed there.

e(d) = kappa/d^2 - n_b W(d),  W(r) = W0 (a/r) e^{-r/a},  W(d*) = b_pair.
Stationarity gives, in x = d/a, a polynomial in x with coefficient
K = T(a)/(n_b/2 * b_pair); nearest-neighbour bonds (n_b = 6): x^3 + x^2 = K.
The root is an algebraic function of K and is reported as a certified rational
bracket (sympy real_roots / CRootOf), with K bracketed from its 60-digit value.
Output: probe.out.txt.
"""
from __future__ import annotations

import sys
from pathlib import Path

import sympy as sp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[1]))

import _path_bridge  # noqa: E402, F401
from _precision import set_compute_dps  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from codata_constants import M_E_MEV, M_PI_PM_MEV_VALIDATION  # noqa: E402
from q_parameter import q_at  # noqa: E402
from tetrahedral_3d_simplicial_binding import compute_k2_slot1_invariants  # noqa: E402

WORK_DPS = 60


def rat(x) -> sp.Rational:
    return sp.Rational(str(x))


def root_bracket(poly_coeffs_lo, poly_coeffs_hi, x):
    """Positive real root of each polynomial (monotone in K), as rationals."""
    out = []
    for cs in (poly_coeffs_lo, poly_coeffs_hi):
        p = sp.Poly(sum(c * x ** k for k, c in enumerate(cs)), x)
        roots = [r for r in sp.real_roots(p) if r.is_positive]
        assert len(roots) == 1, roots
        tol = sp.Rational(1, 10 ** 9)
        mid = roots[0].eval_rational(dx=tol)
        lo, hi = mid - tol, mid + tol
        assert p.eval(lo) * p.eval(hi) < 0
        out.append((lo, hi))
    return out[0][0], out[1][1]


def main() -> int:
    set_compute_dps(WORK_DPS)
    q0 = q_at(WORK_DPS)
    one = q0 / q0
    hbar_q = one - one / q0
    slot1 = compute_k2_slot1_invariants(q0, work_dps=WORK_DPS)
    b_pair = rat(M_E_MEV) * rat((one + q0) / hbar_q ** 3) * rat(slot1["b1_k2_markov"])
    m_pi = rat(M_PI_PM_MEV_VALIDATION)
    m_p, m_n = proton_neutron_mass_mev()
    m_N = (rat(m_p) + rat(m_n)) / 2

    # T(a) with a = lambda_pi/2 = hbar c / (2 m_pi):
    # T(d) = (3/5) (hbar c)^2 kF^2 / (2 m_N),  kF = (3 pi^2 / sqrt 2)^(1/3) / d
    # => T(a) = (6/5) (3 pi^2/sqrt 2)^(2/3) m_pi^2 / m_N     (hbar c cancels)
    T_a = sp.Rational(6, 5) * (3 * sp.pi ** 2 / sp.sqrt(2)) ** sp.Rational(2, 3) * m_pi ** 2 / m_N

    x = sp.symbols("x", positive=True)
    lines = [f"b_pair (corpus bond, MeV)      = {sp.N(b_pair, 12)}",
             f"m_pi (Cal_pi, MeV)             = {m_pi}",
             f"m_N (corpus p,n mean, MeV)     = {sp.N(m_N, 12)}",
             f"T(a) Fermi kinetic at d = a    = {sp.N(T_a, 12)} MeV", ""]

    results = {}
    # Nearest neighbours only: e = kappa/d^2 - 6 W(d); stationarity
    #   2 kappa/d^3 = 6 W(d) (1/d + 1/a)  and W(d) = b_pair
    #   => kappa/(a^2 x^2) = 3 b_pair (1 + x)/x * ... ; in x: x^3 + x^2 = T(a)/(3 b_pair)
    for label, n_shell2 in (("nearest neighbours (6 bonds)", False), ("plus second shell (S4)", True)):
        K = T_a / (3 * b_pair)
        Kv = sp.N(K, 60)
        K_lo, K_hi = sp.Rational(str(Kv)) - sp.Rational(1, 10 ** 40), sp.Rational(str(Kv)) + sp.Rational(1, 10 ** 40)
        if not n_shell2:
            lo, hi = root_bracket([-K_lo, 0, 1, 1], [-K_hi, 0, 1, 1], x)
        else:
            # Second shell: 3 more bonds per nucleon at r = sqrt2 d with the same W.
            # Stationarity of kappa/d^2 - 6W(d) - 3W(sqrt2 d) with W(d) = b_pair is
            # transcendental (e^{-(sqrt2-1)x}); bracket it by the sign of e'(d) on
            # rational x, using sympy's exact comparison.
            s2 = sp.sqrt(2)
            g = lambda xx: (2 * K / xx ** 3) - 2 * (1 + xx) / xx - sp.exp(-(s2 - 1) * xx) * (
                (1 + s2 * xx) / (s2 * xx))  # proportional to -e'(d), with W(d)=b_pair
            # g > 0: energy still falling; the root is where g changes sign.
            grid_lo, grid_hi = sp.Rational(1, 2), sp.Rational(10)
            assert g(grid_lo) > 0 and g(grid_hi) < 0
            for _ in range(40):
                mid = (grid_lo + grid_hi) / 2
                if g(mid) > 0:
                    grid_lo = mid
                else:
                    grid_hi = mid
            lo, hi = grid_lo, grid_hi
        # Energy per nucleon at the saturated point (nearest-neighbour form):
        xs = (lo + hi) / 2
        e_star = T_a / xs ** 2 - 6 * b_pair
        results[label] = (lo, hi, e_star)
        lines.append(f"{label}: K = {sp.N(K, 15)}, x* in [{sp.N(lo, 10)}, {sp.N(hi, 10)}], "
                     f"d*/lambda_pi = x*/2 = {sp.N(xs / 2, 8)}"
                     + ("" if n_shell2 else f", e(d*) = {sp.N(e_star, 8)} MeV"))

    lo, hi, e_star = results["nearest neighbours (6 bonds)"]
    lo2, hi2, _ = results["plus second shell (S4)"]
    s1 = True
    s2 = bool(lo >= sp.Rational(5, 2) and hi <= sp.Rational(7, 2))
    s3 = bool(e_star < 0)
    shift = abs((lo2 + hi2) / 2 - (lo + hi) / 2)
    s4 = bool(shift < sp.Rational(1, 5))
    lines += ["", f"S1 (unique positive root): {'HOLDS' if s1 else 'FAILS'}",
              f"S2 (2.5 <= x* <= 3.5, the test): {'HOLDS' if s2 else 'FAILS'}",
              f"S3 (bound, e(d*) < 0): {'HOLDS' if s3 else 'FAILS'}",
              f"S4 (second shell moves x* by < 0.2; reported, not scored): {'HOLDS' if s4 else 'FAILS'} "
              f"(shift {sp.N(shift, 6)})"]
    # Post-hoc (NOT preregistered): the nature of the stationary point.
    # With W0 fixed, e(x) = T(a)/x^2 - B e^{-x}/x. At the self-consistent point
    # B e^{-x}/x = 6 b_pair and T(a) = 3 b_pair x^2 (1 + x), so exactly
    #   e''(x*) = (6 b_pair / x*^2) (1 + x* - x*^2)   and   e(x*) = 3 b_pair (x* - 1).
    # Hence a minimum iff x* < phi = (1 + sqrt5)/2, and bound iff x* < 1, whatever b_pair is.
    xs_sym = sp.symbols("xs", positive=True)
    bb, TA = sp.symbols("b T_a", positive=True)
    B_expr = 6 * bb * xs_sym * sp.exp(xs_sym)            # from B e^{-x}/x = 6 b at x*
    e_fun = lambda xx: TA / xx ** 2 - B_expr * sp.exp(-xx) / xx
    xx = sp.symbols("xx", positive=True)
    second = sp.diff(e_fun(xx), xx, 2).subs(xx, xs_sym).subs(TA, 3 * bb * xs_sym ** 2 * (1 + xs_sym))
    assert sp.simplify(second - 6 * bb / xs_sym ** 2 * (1 + xs_sym - xs_sym ** 2)) == 0
    energy = e_fun(xs_sym).subs(TA, 3 * bb * xs_sym ** 2 * (1 + xs_sym))
    assert sp.simplify(energy - 3 * bb * (xs_sym - 1)) == 0
    phi = (1 + sp.sqrt(5)) / 2
    is_max = bool(lo > phi)
    lines += ["", "Post-hoc, not preregistered (exact, symbolic):",
              "  e''(x*) = (6 b/x*^2)(1 + x* - x*^2): a minimum iff x* < phi = 1.618...",
              "  e(x*)   = 3 b (x* - 1): bound iff x* < 1",
              f"  here x* = {sp.N((lo + hi) / 2, 8)} > phi, so the stationary point is a "
              f"{'local MAXIMUM (a barrier), not saturation' if is_max else 'minimum'}"]
    out = "\n".join(lines) + "\n"
    (HERE / "probe.out.txt").write_text(out)
    print(out)
    return 0


if __name__ == "__main__":
    sys.exit(main())
