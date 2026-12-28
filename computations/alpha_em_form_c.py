"""Canonical Form C fine-structure cubic, one shared copy for the compute layer.

    (c_2 - H h^2) a^3 + H a^2 + T a - 1 = 0,   a = alpha_EM(q),
    T = q [9]_q [10]_q + 2/(3 pi),  H = [2]_q / (8 pi),  h = q - 1/q,
    c_2 = H (zeta(3) - Li_3(q^-2)) / (8 pi).

Form B is the c_2 = 0 case. Form C is the canonical form (owner card 2026-12-15) and is
Conditional on the two-loop Bloch-B_3 slot (AlphaEmTwoLoopBlochSchwingerClass,
conj:alpha-em-two-loop-bloch-schwinger). The compute layer moved from Form B to this
form on the owner tap "Move them all to Form C" (2026-12-27); probes that exist to
compare the forms keep their own Form B arm.

All arithmetic is mpmath at the caller's precision plus a guard of 20 digits.
"""
from __future__ import annotations

import mpmath as mp

_GUARD = 20


def _coefficients(q: mp.mpf) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
    one = mp.mpf(1)
    h = q - one / q
    q9 = (q ** 9 - q ** (-9)) / h
    q10 = (q ** 10 - q ** (-10)) / h
    t_term = q * q9 * q10 + mp.mpf(2) / (mp.mpf(3) * mp.pi)
    h_term = (q + one / q) / (mp.mpf(8) * mp.pi)
    c2 = h_term * (mp.zeta(3) - mp.polylog(3, q ** (-2))) / (mp.mpf(8) * mp.pi)
    return t_term, h_term, c2 - h_term * h * h


def _root(q: mp.mpf) -> mp.mpf:
    t_term, h_term, c3 = _coefficients(q)
    one = mp.mpf(1)
    a = (-t_term + mp.sqrt(t_term * t_term + 4 * h_term)) / (2 * h_term)
    tol = mp.mpf(10) ** (-(mp.mp.dps - 5))
    for _ in range(200):
        fa = c3 * a ** 3 + h_term * a ** 2 + t_term * a - one
        dfa = 3 * c3 * a ** 2 + 2 * h_term * a + t_term
        step = fa / dfa
        a -= step
        if abs(step) < tol * abs(a):
            break
    else:
        raise RuntimeError("Form C Newton did not converge")
    return a


def alpha_form_c(q) -> mp.mpf:
    """alpha_EM(q) on the Form C cubic, at the caller's mp.dps."""
    dps = mp.mp.dps
    with mp.workdps(dps + _GUARD):
        a = _root(mp.mpf(q))
    return +a


def alpha_inv_form_c(q) -> mp.mpf:
    """1/alpha_EM(q) on the Form C cubic, at the caller's mp.dps."""
    dps = mp.mp.dps
    with mp.workdps(dps + _GUARD):
        a = _root(mp.mpf(q))
        r = mp.mpf(1) / a
    return +r


def alpha_inv_form_c_and_slope(q) -> tuple[mp.mpf, mp.mpf]:
    """(1/alpha, d(1/alpha)/dq) on the Form C cubic, the slope by exact implicit
    differentiation of the cubic in q (coefficients differentiated with mp.diff)."""
    dps = mp.mp.dps
    with mp.workdps(dps + _GUARD):
        q = mp.mpf(q)
        a = _root(q)
        t_term, h_term, c3 = _coefficients(q)
        dt = mp.diff(lambda x: _coefficients(x)[0], q)
        dh = mp.diff(lambda x: _coefficients(x)[1], q)
        dc3 = mp.diff(lambda x: _coefficients(x)[2], q)
        df_dq = dc3 * a ** 3 + dh * a ** 2 + dt * a
        df_da = 3 * c3 * a ** 2 + 2 * h_term * a + t_term
        da_dq = -df_dq / df_da
        inv = mp.mpf(1) / a
        dinv = -da_dq / (a * a)
    return +inv, +dinv


def alpha_inv_form_c_and_residual(q) -> tuple[mp.mpf, mp.mpf]:
    """(1/alpha, |cubic residual at alpha|) on the Form C cubic."""
    dps = mp.mp.dps
    with mp.workdps(dps + _GUARD):
        q = mp.mpf(q)
        a = _root(q)
        t_term, h_term, c3 = _coefficients(q)
        resid = abs(c3 * a ** 3 + h_term * a ** 2 + t_term * a - 1)
        inv = mp.mpf(1) / a
    return +inv, +resid
