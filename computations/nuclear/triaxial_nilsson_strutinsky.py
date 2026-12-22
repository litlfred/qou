#!/usr/bin/env python3
# polynomial_q_not_applicable: single-j triaxial Nilsson spectrum and Strutinsky shell correction in hbar*omega units; q0 enters only through the arm_4 spin-orbit coupling passed in by the caller.
"""
triaxial_nilsson_strutinsky.py — library for the C1 arm (qou-9t44).

Preregistered in `computations/nuclear/PREREGISTRATION_c1_qalpha_b2b4gamma_energy_min.md`.

Two pieces, both in units of the oscillator quantum hbar*omega_0(A), so that one
table per deformation grid point serves every nucleus:

1. `unit_spectrum(...)`: the Kramers-doublet single-particle spectrum of the
   arm_4 Mayer-Jensen centroids (the Lean-proved `(1, C_K(q_0), 11/500)`
   centroid formula `twice_nilsson_centroid`, full oscillator shells
   N = 0..N_MAX, N_MAX = 12) deformed by the single-j projection of the stretched
   deformed-oscillator coupling

       h_def = -4 (N + 3/2) [ beta2 (cos(gamma) Y20 + sin(gamma)/sqrt(2) (Y22 + Y2-2))
                              + beta4 Y40 ]

   The factor 4 (N + 3/2) is the arm_4 producer's own `q_split_unit`
   normalisation: at gamma = 0, beta4 = 0 the diagonal element is
   sqrt(5/4pi)(N+3/2) beta2 (3K^2 - j(j+1)) / (j(j+1)), which is the
   trace-zero part of the arm_4 law (3(2K)^2 - 4 Omega^2) / (4 Omega^2 - 1).
   Matrix elements by Wigner-Eckart with exact Racah 3j symbols. The
   time-reversal blocks m = 1/2, -3/2, 5/2, ... (size Omega) are diagonalised
   with `mp.eigsy`; each eigenvalue is one Kramers doublet.

2. `strutinsky_shell_correction_units(levels, M)`: delta E = sum_occ e - E_tilde
   with Gaussian smoothing width gamma_s = 1 (hbar*omega) and curvature-correction
   order p = 2 (Brack et al. 1972), smoothed Fermi level by a fixed number of
   dyadic bisection steps followed by a fixed number of tangent steps.
   Closed forms (x = (lambda - e_k)/gamma_s):
       n_k(x) = 1/2 (1 + erf x) + x exp(-x^2) / (2 sqrt(pi))
       E_tilde = sum_k 2 [ e_k n_k + gamma_s exp(-x^2)/sqrt(pi) (x^2/2 - 1/4) ]

No measured quantity enters this module.
"""
from __future__ import annotations

import mpmath as mp

N_MAX = 12  # full oscillator shells N = 0..12 (preregistered; N = 13 re-run is the truncation diagnostic)
WINDOW_GAMMA = 12  # levels with |e - lambda| > 12 gamma_s contribute < exp(-144)
BISECT_STEPS = 14
TANGENT_STEPS_LOW = 5
TANGENT_STEPS = 3


def _fact(n2: int) -> mp.mpf:
    """factorial of the integer n2/2 (n2 even)."""
    assert n2 % 2 == 0 and n2 >= 0
    return mp.factorial(n2 // 2)


def wigner3j_doubled(j1: int, j2: int, j3: int, m1: int, m2: int, m3: int) -> mp.mpf:
    """Wigner 3j symbol with all arguments doubled (integers). Racah formula."""
    if m1 + m2 + m3 != 0:
        return mp.mpf(0)
    if abs(m1) > j1 or abs(m2) > j2 or abs(m3) > j3:
        return mp.mpf(0)
    if (j1 + m1) % 2 or (j2 + m2) % 2 or (j3 + m3) % 2:
        return mp.mpf(0)
    if j3 > j1 + j2 or j3 < abs(j1 - j2) or (j1 + j2 + j3) % 2:
        return mp.mpf(0)
    tri = _fact(j1 + j2 - j3) * _fact(j1 - j2 + j3) * _fact(-j1 + j2 + j3) / _fact(j1 + j2 + j3 + 2)
    pre = mp.sqrt(
        tri
        * _fact(j1 + m1) * _fact(j1 - m1)
        * _fact(j2 + m2) * _fact(j2 - m2)
        * _fact(j3 + m3) * _fact(j3 - m3)
    )
    s = mp.mpf(0)
    tmin = max(0, (j2 - j3 - m1) // 2, (j1 - j3 + m2) // 2)
    tmax = min((j1 + j2 - j3) // 2, (j1 - m1) // 2, (j2 + m2) // 2)
    for t in range(tmin, tmax + 1):
        den = (
            mp.factorial(t)
            * mp.factorial((j3 - j2 + m1) // 2 + t)
            * mp.factorial((j3 - j1 - m2) // 2 + t)
            * mp.factorial((j1 + j2 - j3) // 2 - t)
            * mp.factorial((j1 - m1) // 2 - t)
            * mp.factorial((j2 + m2) // 2 - t)
        )
        s += (-1) ** t / den
    phase = (-1) ** ((j1 - j2 - m3) // 2)
    return phase * pre * s


def y_lambda_mu_single_j(j2: int, lam: int, mu: int, m2a: int, m2b: int) -> mp.mpf:
    """<l 1/2 j m_a | Y_lam,mu | l 1/2 j m_b> inside one (l, j) subshell (even lam)."""
    # Wigner-Eckart: (-1)^(j - m_a) (j lam j; -m_a mu m_b) <j||Y_lam||j>
    w = wigner3j_doubled(j2, 2 * lam, j2, -m2a, 2 * mu, m2b)
    if w == 0:
        return mp.mpf(0)
    red = (
        (-1) ** ((j2 - 1) // 2)
        * mp.mpf(j2 + 1)
        * mp.sqrt(mp.mpf(2 * lam + 1) / (4 * mp.pi))
        * wigner3j_doubled(j2, 2 * lam, j2, -1, 0, 1)
    )
    return (-1) ** ((j2 - m2a) // 2) * w * red


def spherical_subshells(n_max: int = N_MAX) -> list[tuple[int, int, bool]]:
    out: list[tuple[int, int, bool]] = []
    for n_osc in range(n_max + 1):
        for ell in range(n_osc, -1, -2):
            out.append((n_osc, ell, True))
            if ell > 0:
                out.append((n_osc, ell, False))
    return out


def unit_spectrum(
    beta2: mp.mpf,
    gamma_deg: mp.mpf,
    beta4: mp.mpf,
    e0_unit_of: dict[tuple[int, int, bool], mp.mpf],
) -> list[mp.mpf]:
    """Sorted Kramers-doublet energies (units hbar*omega_0) at (beta2, gamma, beta4)."""
    g = mp.radians(gamma_deg)
    a20 = beta2 * mp.cos(g)
    a22 = beta2 * mp.sin(g) / mp.sqrt(2)
    levels: list[mp.mpf] = []
    for sub, e0 in e0_unit_of.items():
        n_osc, ell, aligned = sub
        j2 = 2 * ell + 1 if aligned else 2 * ell - 1
        c_rad = -4 * (mp.mpf(n_osc) + mp.mpf(3) / 2)
        # time-reversal block: m = 1/2, -3/2, 5/2, -7/2, ... (doubled: 1, -3, 5, -7, ...)
        ms = [(1 if k % 2 == 0 else -1) * (2 * k + 1) for k in range((j2 + 1) // 2)]
        dim = len(ms)
        h = mp.matrix(dim, dim)
        for a, ma in enumerate(ms):
            for b, mb in enumerate(ms):
                v = mp.mpf(0)
                if ma == mb:
                    v += a20 * y_lambda_mu_single_j(j2, 2, 0, ma, mb)
                    v += beta4 * y_lambda_mu_single_j(j2, 4, 0, ma, mb)
                if abs(ma - mb) == 4 and a22 != 0:
                    mu = (ma - mb) // 4 * 2  # bra m - ket m = mu  (doubled diff / 2)
                    v += a22 * y_lambda_mu_single_j(j2, 2, mu // 1, ma, mb)
                h[a, b] = c_rad * v
        if dim == 1:
            levels.append(e0 + h[0, 0])
            continue
        ev = mp.eigsy(h, eigvals_only=True)
        for k in range(dim):
            levels.append(e0 + ev[k])
    levels.sort()
    return levels


def strutinsky_shell_correction_units(
    levels: list[mp.mpf], m_part: int, lam_start: mp.mpf | None = None
) -> tuple[mp.mpf, mp.mpf]:
    """(delta E, smoothed Fermi level) in units hbar*omega_0 for m_part particles on Kramers doublets.

    The smoothed Fermi level is found by `BISECT_STEPS` dyadic steps (only when no start is
    given) and `TANGENT_STEPS_LOW` tangent steps at 30 digits, then `TANGENT_STEPS` tangent
    steps at the working precision (fixed counts; no root-finder call).
    """
    one, two, half = mp.mpf(1), mp.mpf(2), mp.mpf(1) / 2
    sqpi = mp.sqrt(mp.pi)
    # sharp sum
    full, rem = divmod(m_part, 2)
    e_sharp = two * mp.fsum(levels[:full]) + (levels[full] if rem else 0)
    lam0 = half * (levels[full - 1] + levels[full]) if full >= 1 else levels[0]
    win = [e for e in levels if abs(e - lam0) < WINDOW_GAMMA + 4]
    n_below = sum(1 for e in levels if e <= lam0 - (WINDOW_GAMMA + 4))
    target = mp.mpf(m_part)

    def n_of(lam: mp.mpf) -> tuple[mp.mpf, mp.mpf]:
        n = two * n_below
        dn = mp.mpf(0)
        for e in win:
            x = lam - e
            ex = mp.exp(-x * x)
            n += two * (half * (one + mp.erf(x)) + x * ex / (two * sqpi))
            dn += two * ex * (mp.mpf(3) / 2 - x * x) / sqpi
        return n, dn

    if lam_start is None:
        lo, hi = lam0 - 4, lam0 + 4
        with mp.workdps(30):
            for _ in range(BISECT_STEPS):
                mid = half * (lo + hi)
                if n_of(mid)[0] < target:
                    lo = mid
                else:
                    hi = mid
        lam = half * (lo + hi)
    else:
        lam = mp.mpf(lam_start)
    with mp.workdps(30):
        for _ in range(TANGENT_STEPS_LOW):
            n, dn = n_of(lam)
            if dn > 0:
                lam += (target - n) / dn
    for _ in range(TANGENT_STEPS):
        n, dn = n_of(lam)
        if dn > 0:
            lam += (target - n) / dn
    e_tilde = mp.mpf(0)
    for e in levels:
        if e <= lam0 - (WINDOW_GAMMA + 4):
            e_tilde += two * e
            continue
        if e >= lam0 + (WINDOW_GAMMA + 4):
            continue
        x = lam - e
        ex = mp.exp(-x * x)
        n_k = half * (one + mp.erf(x)) + x * ex / (two * sqpi)
        e_tilde += two * (e * n_k + ex / sqpi * (x * x / 2 - mp.mpf(1) / 4))
    return e_sharp - e_tilde, lam
