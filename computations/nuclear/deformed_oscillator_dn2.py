#!/usr/bin/env python3
# polynomial_q_not_applicable: full deformed-oscillator (Delta N = 0, +-2) Nilsson spectrum and Strutinsky shell correction in hbar*omega_0 units; q0 enters only through arm_4's spin-orbit constant C_K passed in by the caller.
# float64_declared: stage-1 model diagnostic of qou-dn2m; matrix elements at 40 digits rounded once to binary64, LAPACK eigenvalues with an a-posteriori bound (PREREGISTRATION_dn2m_stage1_deformed_oscillator_convergence.md, section 1, "Precision").
"""
deformed_oscillator_dn2.py: library for bean qou-dn2m, stage 1.

Preregistered in
`computations/nuclear/PREREGISTRATION_dn2m_stage1_deformed_oscillator_convergence.md`.

    H(g) = s(g) H_osc(f_g) - 2 C_K l.s - D (l^2 - N(N+3)/2)
    H_osc(f) = 1/2 p^2 + 1/2 rho^2 f(Omega)
    f_g = 1 - 2 kappa [ beta2 (cos g Y20 + sin g/sqrt2 (Y22 + Y2-2)) + beta4 Y40 ]

in units hbar*omega_0 and b, on the spherical oscillator basis |N l j m>, N <= N_max.
Every coupling of rho^2 Y_lambda,mu is kept (Delta l = 0, +-2 with Delta N = 0, +-2; the Delta l = +-4
part of rho^2 Y40 couples every Delta N of equal parity; all
Delta j). Blocks: parity (-1)^N and the Kramers class m = 1/2 mod 2.

No measured quantity enters this module.
"""
from __future__ import annotations

import os
from functools import lru_cache

import mpmath as mp

import numpy as np
from scipy.special import erf, erfc

MP_DPS = 40
U64 = 2.0 ** -53


# ---------------------------------------------------------------- angular algebra (exact formulas, 40 digits)
def _fact(n2: int) -> mp.mpf:
    assert n2 % 2 == 0 and n2 >= 0
    return mp.factorial(n2 // 2)


@lru_cache(maxsize=None)
def w3j(j1: int, j2: int, j3: int, m1: int, m2: int, m3: int) -> mp.mpf:
    """Wigner 3j symbol, all arguments doubled. Racah formula."""
    with mp.workdps(MP_DPS):
        if m1 + m2 + m3 != 0 or abs(m1) > j1 or abs(m2) > j2 or abs(m3) > j3:
            return mp.mpf(0)
        if (j1 + m1) % 2 or (j2 + m2) % 2 or (j3 + m3) % 2:
            return mp.mpf(0)
        if j3 > j1 + j2 or j3 < abs(j1 - j2) or (j1 + j2 + j3) % 2:
            return mp.mpf(0)
        tri = _fact(j1 + j2 - j3) * _fact(j1 - j2 + j3) * _fact(-j1 + j2 + j3) / _fact(j1 + j2 + j3 + 2)
        pre = mp.sqrt(tri * _fact(j1 + m1) * _fact(j1 - m1) * _fact(j2 + m2) * _fact(j2 - m2) * _fact(j3 + m3) * _fact(j3 - m3))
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
        return (-1) ** ((j1 - j2 - m3) // 2) * pre * s


def cg(j1: int, m1: int, j2: int, m2: int, j: int, m: int) -> mp.mpf:
    """Clebsch-Gordan <j1 m1 j2 m2 | j m>, doubled arguments."""
    return (-1) ** ((j1 - j2 + m) // 2) * mp.sqrt(j + 1) * w3j(j1, j2, j, m1, m2, -m)


@lru_cache(maxsize=None)
def gaunt(lp: int, mlp: int, lam: int, mu: int, l: int, ml: int) -> mp.mpf:
    """<l' ml' | Y_lam,mu | l ml> (integer arguments, not doubled)."""
    with mp.workdps(MP_DPS):
        if mlp != mu + ml or (lp + lam + l) % 2:
            return mp.mpf(0)
        a = w3j(2 * lp, 2 * lam, 2 * l, 0, 0, 0)
        if a == 0:
            return mp.mpf(0)
        b = w3j(2 * lp, 2 * lam, 2 * l, -2 * mlp, 2 * mu, 2 * ml)
        return (-1) ** mlp * mp.sqrt(mp.mpf((2 * lp + 1) * (2 * lam + 1) * (2 * l + 1)) / (4 * mp.pi)) * a * b


@lru_cache(maxsize=None)
def ang(lp: int, jp2: int, mp2: int, lam: int, mu: int, l: int, j2: int, m2: int) -> mp.mpf:
    """<(l' 1/2) j' m' | Y_lam,mu | (l 1/2) j m>, j and m doubled."""
    with mp.workdps(MP_DPS):
        if mp2 != m2 + 2 * mu:
            return mp.mpf(0)
        s = mp.mpf(0)
        for ms2 in (1, -1):
            ml2, mlp2 = m2 - ms2, mp2 - ms2
            if abs(ml2) > 2 * l or abs(mlp2) > 2 * lp:
                continue
            c1 = cg(2 * l, ml2, 1, ms2, j2, m2)
            c2 = cg(2 * lp, mlp2, 1, ms2, jp2, mp2)
            if c1 == 0 or c2 == 0:
                continue
            s += c1 * c2 * gaunt(lp, mlp2 // 2, lam, mu, l, ml2 // 2)
        return s


# ---------------------------------------------------------------- radial rho^2 elements (exact Gamma sums)
@lru_cache(maxsize=None)
def radial_rho2(np_: int, lp: int, n: int, l: int) -> mp.mpf:
    """<n' l' | rho^2 | n l> with R_nl = N_nl rho^l exp(-rho^2/2) L_n^(l+1/2)(rho^2), N_nl > 0."""
    with mp.workdps(MP_DPS):
        def lag(nn: int, al: mp.mpf) -> list[mp.mpf]:
            return [(-1) ** k * mp.binomial(nn + al, nn - k) / mp.factorial(k) for k in range(nn + 1)]

        a1, a2 = lag(np_, lp + mp.mpf(1) / 2), lag(n, l + mp.mpf(1) / 2)
        nrm = mp.sqrt(2 * mp.factorial(np_) / mp.gamma(np_ + lp + mp.mpf(3) / 2)) * mp.sqrt(
            2 * mp.factorial(n) / mp.gamma(n + l + mp.mpf(3) / 2)
        )
        base = mp.mpf(lp + l + 3) / 2  # (1/2) int x^{base + k1 + k2} e^-x dx
        s = mp.mpf(0)
        for k1, c1 in enumerate(a1):
            for k2, c2 in enumerate(a2):
                s += c1 * c2 * mp.gamma(base + k1 + k2 + 1)
        return nrm * s / 2


# ---------------------------------------------------------------- basis and operators
def basis(n_max: int, parity: int) -> list[tuple[int, int, int, int]]:
    """States (N, l, j2, m2) with (-1)^N = parity and m2 = 1 mod 4 (Kramers class m = 1/2, -3/2, 5/2, ...).
    Ordered by N, so the basis for a smaller N_max is a leading segment."""
    out = []
    for nn in range(n_max + 1):
        if (-1) ** nn != parity:
            continue
        for l in range(nn % 2, nn + 1, 2):
            for j2 in ((2 * l + 1, 2 * l - 1) if l > 0 else (1,)):
                for m2 in range(-j2, j2 + 1, 2):
                    if m2 % 4 == 1:
                        out.append((nn, l, j2, m2))
    return out


def shell_offsets(states: list[tuple[int, int, int, int]], n_max: int) -> list[int]:
    """offs[N] = number of states with shell < N (leading-segment sizes)."""
    offs = [0] * (n_max + 2)
    for st in states:
        offs[st[0] + 1] += 1
    for k in range(1, n_max + 2):
        offs[k] += offs[k - 1]
    return offs


def operators(n_max: int, parity: int) -> dict[str, np.ndarray]:
    """Dense binary64 matrices on basis(n_max, parity): diag terms and the three rho^2 Y couplings.
    Each entry is computed at 40 digits and rounded once."""
    st = basis(n_max, parity)
    dim = len(st)
    hosc = np.zeros(dim)
    ls = np.zeros(dim)
    l2sub = np.zeros(dim)
    q20 = np.zeros((dim, dim))
    q22 = np.zeros((dim, dim))  # rho^2 (Y22 + Y2-2)/sqrt2
    q40 = np.zeros((dim, dim))
    inv_sqrt2 = 1 / mp.sqrt(2)
    for a, (nn, l, j2, m2) in enumerate(st):
        hosc[a] = nn + 1.5
        ls[a] = (l / 2.0) if j2 == 2 * l + 1 else (-(l + 1) / 2.0 if l > 0 else 0.0)
        l2sub[a] = l * (l + 1) - nn * (nn + 3) / 2.0
    for a, (n1, l1, j1, m1) in enumerate(st):
        r1 = (n1 - l1) // 2
        for b in range(a, dim):
            n2, l2, j2b, m2b = st[b]
            if abs(l1 - l2) > 4:
                continue
            if abs(l1 - l2) <= 2 and abs(n1 - n2) > 2:
                continue  # rho^2 between |Delta l| <= 2 states is a ladder polynomial: Delta N in {0, +-2}
            dm = (m1 - m2b) // 2
            r2 = (n2 - l2) // 2
            rad = radial_rho2(r1, l1, r2, l2)  # |Delta l| = 4 (rho^2 Y40 only) couples every Delta N of equal parity
            if rad == 0:
                continue
            if abs(l1 - l2) <= 2:
                if dm == 0:
                    q20[a, b] = q20[b, a] = float(rad * ang(l1, j1, m1, 2, 0, l2, j2b, m2b))
                if abs(dm) == 2:
                    q22[a, b] = q22[b, a] = float(rad * ang(l1, j1, m1, 2, dm, l2, j2b, m2b) * inv_sqrt2)
            if dm == 0:
                q40[a, b] = q40[b, a] = float(rad * ang(l1, j1, m1, 4, 0, l2, j2b, m2b))
    return {"states": st, "hosc": hosc, "ls": ls, "l2sub": l2sub, "q20": q20, "q22": q22, "q40": q40}


def f_coeffs(beta2: float, gamma_deg: float, beta4: float, kappa: float) -> tuple[float, float, float]:
    g = np.radians(gamma_deg)
    return (kappa * beta2 * np.cos(g), kappa * beta2 * np.sin(g), kappa * beta4)


def f_on_sphere(beta2: float, gamma_deg: float, beta4: float, kappa: float, th: np.ndarray, ph: np.ndarray) -> np.ndarray:
    c20, c22, c40 = f_coeffs(beta2, gamma_deg, beta4, kappa)
    ct = np.cos(th)
    y20 = np.sqrt(5 / (16 * np.pi)) * (3 * ct ** 2 - 1)
    y22s = 0.5 * np.sqrt(15 / (4 * np.pi)) * np.sin(th) ** 2 * np.cos(2 * ph)  # (Y22 + Y2-2)/sqrt2
    y40 = (3 / 16) * np.sqrt(1 / np.pi) * (35 * ct ** 4 - 30 * ct ** 2 + 3)
    return 1 - 2 * (c20 * y20 + c22 * y22s + c40 * y40)


def volume_scale(beta2: float, gamma_deg: float, beta4: float, kappa: float) -> float:
    """s = [ (1/4pi) oint f^(-3/2) dOmega ]^(1/3); Gauss-Legendre 96 (theta) x trapezoid 192 (phi)."""
    x, w = np.polynomial.legendre.leggauss(96)
    ph = np.arange(192) * (2 * np.pi / 192)
    th = np.arccos(x)
    T, P = np.meshgrid(th, ph, indexing="ij")
    f = f_on_sphere(beta2, gamma_deg, beta4, kappa, T, P)
    if np.min(f) <= 0:
        return float("nan")
    integ = np.sum(w[:, None] * f ** -1.5) * (2 * np.pi / 192)
    return float((integ / (4 * np.pi)) ** (1 / 3))


def hamiltonian(ops: dict, beta2: float, gamma_deg: float, beta4: float, kappa: float, c_k: float, d_l2: float,
                s_scale: float | None = None) -> np.ndarray:
    c20, c22, c40 = f_coeffs(beta2, gamma_deg, beta4, kappa)
    s = volume_scale(beta2, gamma_deg, beta4, kappa) if s_scale is None else s_scale
    h = -(c20 * ops["q20"] + c22 * ops["q22"] + c40 * ops["q40"])
    h[np.diag_indices_from(h)] += ops["hosc"]
    h *= s
    h[np.diag_indices_from(h)] += -2 * c_k * ops["ls"] - d_l2 * ops["l2sub"]
    return h


def eig_bound(h: np.ndarray, ev: np.ndarray) -> float:
    """A-posteriori bound on |lambda(H_exact) - lambda(eigvalsh(H_64))|: one rounding per entry
    (Frobenius, u ||H||_F) plus the backward-stable bound 10 n u ||H||_2, ||H||_2 = max |eigenvalue|."""
    n = h.shape[0]
    return float(np.linalg.norm(h)) * U64 + 10 * n * U64 * float(np.max(np.abs(ev)))


# ---------------------------------------------------------------- Strutinsky (orders 2, 4, 6)
def _hermite(n: int, x: np.ndarray) -> np.ndarray:
    h0, h1 = np.ones_like(x), 2 * x
    if n == 0:
        return h0
    for k in range(1, n):
        h0, h1 = h1, 2 * x * h1 - 2 * k * h0
    return h1


def _occ_and_energy(lam: float, e: np.ndarray, gs: float, order: int) -> tuple[float, float, float]:
    """(N(lam), dN/dlam, E_tilde) for doublet energies e, width gs, curvature order `order` (2, 4, 6)."""
    mbar = order // 2
    x = (lam - e) / gs
    ex = np.exp(-x * x) / np.sqrt(np.pi)
    a = [(-1) ** m / (4 ** m * np.prod(range(1, m + 1))) for m in range(mbar + 1)]
    n_k = 0.5 * (1 + erf(x))
    f_k = a[0] * ex
    t_int = a[0] * (-0.5 * ex)  # int_{-inf}^x t f(t) dt, m = 0 part
    for m in range(1, mbar + 1):
        n_k = n_k - a[m] * ex * _hermite(2 * m - 1, x)
        f_k = f_k + a[m] * ex * _hermite(2 * m, x)
        t_int = t_int + a[m] * (-0.5 * _hermite(2 * m, x) - 2 * m * _hermite(2 * m - 2, x)) * ex
    n_tot = 2 * float(np.sum(n_k))
    dn = 2 * float(np.sum(f_k)) / gs
    e_t = 2 * float(np.sum(e * n_k + gs * t_int))
    return n_tot, dn, e_t


def shell_correction(levels: np.ndarray, m_part: int, gs: float = 1.0, order: int = 2) -> tuple[float, float]:
    """(delta e, lambda) in hbar*omega_0 units; odd m_part singly occupies the last doublet (C1 rule).

    Levels more than 25 hbar*omega_0 below or above the sharp Fermi gap are treated as exactly full or
    empty: for widths <= 1.6 their smoothing weights are below exp(-244) times a degree-6 polynomial."""
    e = np.sort(levels)
    full, rem = divmod(m_part, 2)
    e_sharp = 2 * float(np.sum(e[:full])) + (float(e[full]) if rem else 0.0)
    ef = float(e[full])
    core = e[e < ef - 25.0]
    win = e[(e >= ef - 25.0) & (e <= ef + 25.0)]
    n_core = 2 * len(core)
    e_core = 2 * float(np.sum(core))
    target = float(m_part)
    lo, hi = ef - 12 * gs, ef + 12 * gs
    for _ in range(50):
        mid = 0.5 * (lo + hi)
        if n_core + _occ_and_energy(mid, win, gs, order)[0] < target:
            lo = mid
        else:
            hi = mid
    lam = 0.5 * (lo + hi)
    for _ in range(4):
        n, dn, _et = _occ_and_energy(lam, win, gs, order)
        if dn > 0:
            lam += (target - n_core - n) / dn
    n, _dn, e_t = _occ_and_energy(lam, win, gs, order)
    if abs(n_core + n - target) > 1e-12 * max(1.0, target):
        raise ValueError(f"Fermi level not solved: N={n_core + n} target={target}")
    return e_sharp - (e_core + e_t), lam


def shell_corrections(levels: np.ndarray, m_parts: list[int], gs: float = 1.0, order: int = 2) -> dict[int, float]:
    """Vectorised `shell_correction` over particle numbers (same rules, same window)."""
    e = np.sort(levels)
    ms = np.array(m_parts)
    full, rem = ms // 2, ms % 2
    csum = np.concatenate([[0.0], np.cumsum(e)])
    e_sharp = 2 * csum[full] + np.where(rem == 1, e[full], 0.0)
    ef = e[full]
    lo_e, hi_e = float(ef.min()) - 25.0, float(ef.max()) + 25.0
    core = e[e < lo_e]
    win = e[(e >= lo_e) & (e <= hi_e)]
    # per-M treatment of window levels that are below its own ef - 25 is identical in effect (full occupancy
    # within exp(-244)), so one shared core/window is used
    n_core, e_core = 2 * len(core), 2 * float(np.sum(core))
    mbar = order // 2
    a = [(-1) ** m / (4 ** m * np.prod(range(1, m + 1))) for m in range(mbar + 1)]
    sqpi = np.sqrt(np.pi)

    def occ(lam: np.ndarray):
        x = (lam[:, None] - win[None, :]) / gs
        ex = np.exp(-x * x) / sqpi
        n_k = 0.5 * (1 + erf(x))
        f_k = a[0] * ex
        t_int = a[0] * (-0.5 * ex)
        for m in range(1, mbar + 1):
            n_k = n_k - a[m] * ex * _hermite(2 * m - 1, x)
            f_k = f_k + a[m] * ex * _hermite(2 * m, x)
            t_int = t_int + a[m] * (-0.5 * _hermite(2 * m, x) - 2 * m * _hermite(2 * m - 2, x)) * ex
        n = n_core + 2 * n_k.sum(axis=1)
        dn = 2 * f_k.sum(axis=1) / gs
        et = e_core + 2 * (win[None, :] * n_k + gs * t_int).sum(axis=1)
        return n, dn, et

    tgt = ms.astype(float)
    lo, hi = ef - 12 * gs, ef + 12 * gs
    for _ in range(50):
        mid = 0.5 * (lo + hi)
        below = occ(mid)[0] < tgt
        lo, hi = np.where(below, mid, lo), np.where(below, hi, mid)
    lam = 0.5 * (lo + hi)
    for _ in range(4):
        n, dn, _ = occ(lam)
        lam = lam + np.where(dn > 0, (tgt - n) / np.where(dn > 0, dn, 1.0), 0.0)
    n, _, et = occ(lam)
    if np.max(np.abs(n - tgt) / np.maximum(1.0, tgt)) > 1e-12:
        raise ValueError("Fermi level not solved")
    return {int(m): float(v) for m, v in zip(ms, e_sharp - et)}


# ── dn2m stage 4: Lipkin-Nogami pairing correction on the deformed levels (production arm_4 rule) ──
# Every step below copies the spherical LN table of lipkin_nogami_shared_core_qbeta_qalpha_probe.py /
# dn2m_stage3prime_full_range_certified_probe.py (`ln_unit_even_tbl`), batched over B problems in binary64.

_LN_MW = int(os.environ.get("DN2M_LN_MW", "10"))
_LN_TOL_DEN = 1e-65
# Stage 20 (PREREGISTRATION_dn2m_stage20_ln_fixed_point.md): DN2M_LN_FP=1 iterates the same damped steps to the
# fixed point (change in Delta and lambda_2 below 1e-12 dbar, cap 20000) instead of the fixed 10/8 step counts.
_LN_FP = os.environ.get("DN2M_LN_FP", "") == "1"
_LN_FP_TOL = 1e-12
_LN_FP_CAP = 20000
# Stage 22 (PREREGISTRATION_dn2m_stage22_ln_smooth_reference.md): DN2M_LN_REF=quantile replaces the uniform ladder by
# the quantiles of the smoothed doublet-counting function (same Gaussian and width as g_tilde) and renormalises G on it.
_LN_REF_Q = os.environ.get("DN2M_LN_REF", "") in ("quantile", "quantile6")
# Stage 25 (PREREGISTRATION_dn2m_stage25_ln_far_reference.md): DN2M_LN_REF=quantile6 inverts the order-6
# curvature-corrected counting function (same Hermite terms as _occ_and_energy) instead of the order-0 one.
_LN_REF_ORDER = 6 if os.environ.get("DN2M_LN_REF", "") == "quantile6" else 0
# Stage 24 (PREREGISTRATION_dn2m_stage24_ln_smooth_cutoff.md): DN2M_LN_CUT=smooth weights each level's gap by
# f = erfc((|xi| - mw d_tilde)/width)/2 (state-dependent gap f Delta) instead of the sharp +-mw window.
_LN_CUT_S = os.environ.get("DN2M_LN_CUT", "") == "smooth"


def ln_quantile_levels(eps_all: np.ndarray, j_max: int, width: float) -> np.ndarray:
    """e_j with N(e_j) = j + 1/2, N(e) = sum_k (1 + erf((e - eps_k)/width))/2, for j = 0..j_max-1."""
    tgt = np.arange(j_max) + 0.5
    lo = np.full(j_max, float(eps_all.min()) - 40.0 * width)
    hi = np.full(j_max, float(eps_all.max()) + 40.0 * width)
    a = [(-1) ** m / (4 ** m * np.prod(range(1, m + 1))) for m in range(_LN_REF_ORDER // 2 + 1)]

    def count(e_pts: np.ndarray) -> np.ndarray:
        x = (e_pts[:, None] - eps_all[None, :]) / width
        n_k = 0.5 * (1.0 + erf(x))
        if _LN_REF_ORDER:
            ex = np.exp(-x * x) / np.sqrt(np.pi)
            for m in range(1, len(a)):
                n_k = n_k - a[m] * ex * _hermite(2 * m - 1, x)
        return n_k.sum(axis=1)

    def dens(e_pts: np.ndarray) -> np.ndarray:
        x = (e_pts[:, None] - eps_all[None, :]) / width
        ex = np.exp(-x * x) / np.sqrt(np.pi)
        poly = np.full_like(x, a[0])
        for m in range(1, len(a)):
            poly = poly + a[m] * _hermite(2 * m, x)
        return (ex * poly).sum(axis=1) / width

    for it in range(200):
        mid = 0.5 * (lo + hi)
        n = count(mid)
        below = n < tgt
        lo, hi = np.where(below, mid, lo), np.where(below, hi, mid)
        if np.max(hi - lo) < 1e-15 * max(1.0, float(np.max(np.abs(mid)))):
            break
        if _LN_REF_ORDER and it >= 17:
            # Stage 25 speed-up (same equation, same tolerance): once every bracket is below ~1e-3 width, finish
            # with Newton steps on N6 kept inside the bracket; falls back to bisection if a step leaves it.
            x_n = 0.5 * (lo + hi)
            for _ in range(12):
                step = (count(x_n) - tgt) / dens(x_n)
                x_new = np.clip(x_n - step, lo, hi)
                if np.max(np.abs(x_new - x_n)) < 1e-15 * max(1.0, float(np.max(np.abs(x_n)))):
                    x_n = x_new
                    break
                x_n = x_new
            n_x = count(x_n)
            ok = np.abs(n_x - tgt) < 1e-11
            if ok.all():
                lo = hi = x_n
                break
    if _LN_REF_ORDER:
        # Stage 25 void rule: every quantile bracket must straddle its target, and N6 must increase along the
        # quantiles (a non-monotone count would make the bisection meaningless).
        q = 0.5 * (lo + hi)
        n_q = count(q)
        assert (np.abs(n_q - tgt) < 1e-9).all(), "stage 25 void: N6 bracket"
        # Amendment A2: N6 must increase on the whole energy range of the solved targets, from the first quantile
        # (N6 = 1/2) to the last (N6 = j_max - 1/2). Below the lowest level and above the top of the truncated
        # spectrum N6 wobbles by about 0.04, where no target lies.
        grid = np.linspace(float(q.min()), float(q.max()), 40 * j_max + 1)
        n_grid = np.concatenate([count(grid[i:i + 2000]) for i in range(0, grid.shape[0], 2000)])
        assert (np.diff(n_grid) > 0).all(), "stage 25 void: N6 not increasing"
    return 0.5 * (lo + hi)


def ln_strength_ref(eps_ref: np.ndarray, dbar: np.ndarray, f_ref: np.ndarray | None = None) -> np.ndarray:
    """G from 1/G = 1/2 sum_j 1/sqrt(eps_ref_j^2 + dbar^2) on the reference spectrum (eps_ref relative to lambda).
    Stage 24: with weights f_ref, 1/G = 1/2 sum_j f_j^2/sqrt(eps_ref_j^2 + f_j^2 dbar^2)."""
    if f_ref is None:
        return 1.0 / (0.5 * (1.0 / np.sqrt(eps_ref[None, :] ** 2 + dbar[:, None] ** 2)).sum(axis=1))
    fd2 = (f_ref[None, :] * dbar[:, None]) ** 2
    return 1.0 / (0.5 * (f_ref[None, :] ** 2 / np.sqrt(eps_ref[None, :] ** 2 + fd2)).sum(axis=1))


def ln_cut_weights(xi: np.ndarray, cut: float, width: float) -> np.ndarray:
    """Stage 24 smooth cutoff f(xi) = erfc((|xi| - cut)/width)/2."""
    return 0.5 * erfc((np.abs(xi) - cut) / width)


def ln_strength(eps_all: np.ndarray, ef_mid: np.ndarray, width: float, dbar: np.ndarray) -> tuple[np.ndarray, np.ndarray]:
    """(G, d_tilde): order-0 Gaussian doublet density at ef_mid (width `width`), G = 1/sum_m 1/sqrt(((m-1/2)d)^2+dbar^2)."""
    x = (ef_mid[:, None] - eps_all[None, :]) / width
    g_t = np.exp(-x * x).sum(axis=1) / (np.sqrt(np.pi) * width)
    d_t = 1.0 / g_t
    m = np.arange(1, _LN_MW + 1) - 0.5
    inv_g = (1.0 / np.sqrt((m[None, :] * d_t[:, None]) ** 2 + dbar[:, None] ** 2)).sum(axis=1)
    return 1.0 / inv_g, d_t


def ln_discrete(eps_w: np.ndarray, n_occ: int, ef_mid: np.ndarray, g: np.ndarray, dbar: np.ndarray,
                f_w: np.ndarray | None = None) -> dict[str, np.ndarray]:
    """Production's discrete-window LN (10 damped outer steps, 24 bisections at step 0, 4 Newton steps).
    Stage 24: f_w (b, k) gives each level a gap f Delta."""
    b, k = eps_w.shape
    fw = np.ones((b, k)) if f_w is None else f_w
    floor = dbar * 1e-6
    delta = dbar.copy()
    lam2 = g / 8.0
    v2 = np.zeros((b, k))
    v2[:, :n_occ] = 1.0
    lam1 = ef_mid.copy()
    target = 2.0 * n_occ
    n_steps = _LN_FP_CAP if _LN_FP else 10
    steps_used = np.full(b, n_steps)
    for outer in range(n_steps):
        te = eps_w + 4.0 * lam2[:, None] * v2
        if outer == 0:
            lo = te[:, 0] - 30.0 * dbar
            hi = te[:, -1] + 30.0 * dbar
            for _ in range(24):
                mid = 0.5 * (lo + hi)
                d_e = te - mid[:, None]
                n_sum = (1.0 - d_e / np.sqrt(d_e ** 2 + (fw * delta[:, None]) ** 2)).sum(axis=1)
                below = n_sum < target
                lo = np.where(below, mid, lo)
                hi = np.where(below, hi, mid)
            lam1 = 0.5 * (lo + hi)
        for _ in range(4):
            d_e = te - lam1[:, None]
            d2 = (fw * delta[:, None]) ** 2
            ek = np.sqrt(d_e ** 2 + d2)
            n_sum = (1.0 - d_e / ek).sum(axis=1)
            dn = (d2 / ek ** 3).sum(axis=1)
            ok = dn > _LN_TOL_DEN
            step = np.clip((target - n_sum) / np.where(ok, dn, 1.0), -4.0 * dbar, 4.0 * dbar)
            lam1 = lam1 + np.where(ok, step, 0.0)
        d_e = te - lam1[:, None]
        ek = np.sqrt(d_e ** 2 + (fw * delta[:, None]) ** 2)
        v2 = 0.5 * (1.0 - d_e / ek)
        u2 = 0.5 * (1.0 + d_e / ek)
        uv = fw * delta[:, None] / (2.0 * ek)
        u2v2 = u2 * v2
        uv_sum = (fw * uv).sum(axis=1)
        s2 = u2v2.sum(axis=1)
        s4 = (u2v2 * u2v2).sum(axis=1)
        s1 = (u2 * uv).sum(axis=1)
        s3 = (v2 * uv).sum(axis=1)
        den = s2 ** 2 - s4
        okd = den > _LN_TOL_DEN
        lam2_new = np.where(okd, np.clip((g / 4.0) * (s1 * s3 - s4) / np.where(okd, den, 1.0), 0.0, g / 4.0), 0.0)
        delta_new = np.maximum(floor, g * uv_sum)
        resid = np.abs(delta_new - delta) / dbar
        resid_l2 = np.abs(lam2_new - lam2) / dbar
        delta = 0.5 * (delta + delta_new)
        lam2 = 0.5 * (lam2 + lam2_new)
        if _LN_FP:
            done = (resid < _LN_FP_TOL) & (resid_l2 < _LN_FP_TOL)
            steps_used = np.where(done & (steps_used == n_steps), outer + 1, steps_used)
            if done.all():
                break
    e_hf = 2.0 * eps_w[:, :n_occ].sum(axis=1)
    e_bcs = (2.0 * eps_w * v2).sum(axis=1) - delta ** 2 / g
    e_ln = e_bcs - lam2 * 4.0 * s2
    return {"e_corr": np.maximum(0.0, e_hf - e_ln), "delta": delta, "lam2": lam2, "resid": resid,
            "resid_l2": resid_l2, "steps": steps_used}


def ln_uniform(d_t: np.ndarray, k: int, n_occ: int, g: np.ndarray, dbar: np.ndarray,
               eps_ref: np.ndarray | None = None, f_ref: np.ndarray | None = None) -> dict[str, np.ndarray]:
    """Production's uniform Strutinsky ladder LN (8 damped steps) at spacing d_t; adds its correlation energy.
    Stage 22: eps_ref (k reference energies relative to lambda) replaces the ladder when given."""
    b = d_t.shape[0]
    if eps_ref is None:
        eps = (np.arange(k) - n_occ + 0.5)[None, :] * d_t[:, None]
    else:
        eps = np.broadcast_to(eps_ref, (b, k)).copy()
    fr = np.ones((b, k)) if f_ref is None else np.broadcast_to(f_ref, (b, k))
    dc = dbar.copy()
    l2 = g / 8.0
    v2 = np.zeros((b, k))
    v2[:, :n_occ] = 1.0
    n_steps = _LN_FP_CAP if _LN_FP else 8
    for _ in range(n_steps):
        te = eps + 4.0 * l2[:, None] * v2
        l1 = 0.5 * (te[:, n_occ - 1] + te[:, n_occ])
        d_e = te - l1[:, None]
        ek = np.sqrt(d_e ** 2 + (fr * dc[:, None]) ** 2)
        v2 = 0.5 * (1.0 - d_e / ek)
        u2 = 0.5 * (1.0 + d_e / ek)
        uv = fr * dc[:, None] / (2.0 * ek)
        u2v2 = u2 * v2
        uvs = (fr * uv).sum(axis=1)
        s2 = u2v2.sum(axis=1)
        s4 = (u2v2 * u2v2).sum(axis=1)
        s1 = (u2 * uv).sum(axis=1)
        s3 = (v2 * uv).sum(axis=1)
        den = s2 ** 2 - s4
        okd = den > _LN_TOL_DEN
        l2n = np.where(okd, np.clip((g / 4.0) * (s1 * s3 - s4) / np.where(okd, den, 1.0), 0.0, g / 4.0), 0.0)
        dcn = g * uvs
        if _LN_FP and (np.abs(l2n - l2) / dbar < _LN_FP_TOL).all() and (np.abs(dcn - dc) / dbar < _LN_FP_TOL).all():
            break
        l2 = 0.5 * (l2 + l2n)
        dc = 0.5 * (dc + dcn)
    e_hf = 2.0 * eps[:, :n_occ].sum(axis=1)
    e_bcs = (2.0 * eps * v2).sum(axis=1) - dc ** 2 / g
    e_ln = e_bcs - l2 * 4.0 * s2
    return {"e_corr": np.maximum(0.0, e_hf - e_ln), "deff": dc + 2.0 * l2}


def ln_window(levels_sorted: np.ndarray, m_even: np.ndarray) -> tuple[np.ndarray, np.ndarray, int]:
    """Production's +-10 doublet window around jf = M/2 (requires M >= 20 and enough levels above)."""
    jf = m_even // 2
    lo = jf - _LN_MW
    idx = lo[:, None] + np.arange(2 * _LN_MW)[None, :]
    eps_w = levels_sorted[idx]
    ef_mid = 0.5 * (levels_sorted[jf - 1] + levels_sorted[jf])
    return eps_w, ef_mid, _LN_MW


def pairing_corrections(levels: np.ndarray, m_even: np.ndarray, dbar: np.ndarray, width: float = 1.0) -> dict[str, np.ndarray]:
    """delta P = -(E_corr(discrete) - E_corr(uniform ladder)) per (M even, dbar), levels/dbar in hw0 units."""
    e = np.sort(levels)
    jf_all = m_even // 2
    if _LN_REF_Q or (jf_all - _LN_MW).min() < 0 or (jf_all + _LN_MW).max() > e.shape[0]:
        # Stage 21 (PREREGISTRATION_dn2m_stage21_ln_window.md): a window wider than the spectrum on either side is
        # clipped at the ends, as production's spherical table does; rows are grouped by particle number.
        out = {k_: np.zeros(m_even.shape) for k_ in ("dP", "e_corr", "e_corr_unif", "resid", "delta", "G", "resid_l2")}
        out["steps"] = np.zeros(m_even.shape, dtype=int)
        j_need = min(e.shape[0], int(jf_all.max()) + _LN_MW)
        if _LN_CUT_S:
            # Quantiles are independent per j, so only those that can fall inside cut + 5 width are computed: every
            # j past the first level above (largest Fermi midpoint + largest cut + 7 width) is outside (asserted below).
            ef_all = 0.5 * (e[jf_all - 1] + e[jf_all])
            _, d_all = ln_strength(e, ef_all, width, dbar)
            j_need = min(e.shape[0], int(np.searchsorted(e, float((ef_all + _LN_MW * d_all).max()) + 7.0 * width)) + 1)
        q_lv = ln_quantile_levels(e, j_need, width) if _LN_REF_Q else None
        for m_val in np.unique(m_even):
            sel = m_even == m_val
            jf = int(m_val) // 2
            lo, hi = max(0, jf - _LN_MW), min(e.shape[0], jf + _LN_MW)
            ef0 = 0.5 * (e[jf - 1] + e[jf])
            f_w = f_ref = None
            if _LN_CUT_S:
                # Stage 24: every level within cut + 5 width of either spectrum's Fermi midpoint, same index range.
                _, d_t0 = ln_strength(e, np.array([ef0]), width, dbar[sel][:1])
                cut = _LN_MW * float(d_t0[0])
                qf = 0.5 * (q_lv[jf - 1] + q_lv[jf])
                nq = q_lv.shape[0]
                inside = (np.abs(e[:nq] - ef0) < cut + 5.0 * width) | (np.abs(q_lv - qf) < cut + 5.0 * width)
                idx = np.nonzero(inside)[0]
                lo, hi = int(idx.min()), int(idx.max()) + 1
                assert hi < nq or nq == e.shape[0], "stage 24: quantile range too short"
            eps_w = np.broadcast_to(e[lo:hi], (int(sel.sum()), hi - lo)).copy()
            ef_mid = np.full(int(sel.sum()), ef0)
            g, d_t = ln_strength(e, ef_mid, width, dbar[sel])
            eps_ref = None
            if _LN_REF_Q:
                eps_ref = q_lv[lo:hi] - 0.5 * (q_lv[jf - 1] + q_lv[jf])
                if _LN_CUT_S:
                    f_w = np.broadcast_to(ln_cut_weights(e[lo:hi] - ef0, cut, width), eps_w.shape).copy()
                    f_ref = ln_cut_weights(eps_ref, cut, width)
                g = ln_strength_ref(eps_ref, dbar[sel], f_ref)
            dis = ln_discrete(eps_w, jf - lo, ef_mid, g, dbar[sel], f_w)
            uni = ln_uniform(d_t, hi - lo, jf - lo, g, dbar[sel], eps_ref, f_ref)
            out["dP"][sel] = -(dis["e_corr"] - uni["e_corr"])
            out["e_corr"][sel], out["e_corr_unif"][sel] = dis["e_corr"], uni["e_corr"]
            out["resid"][sel], out["delta"][sel], out["G"][sel] = dis["resid"], dis["delta"], g
            out["resid_l2"][sel], out["steps"][sel] = dis["resid_l2"], dis["steps"]
        return out
    eps_w, ef_mid, n_occ = ln_window(e, m_even)
    g, d_t = ln_strength(e, ef_mid, width, dbar)
    dis = ln_discrete(eps_w, n_occ, ef_mid, g, dbar)
    uni = ln_uniform(d_t, eps_w.shape[1], n_occ, g, dbar)
    return {"dP": -(dis["e_corr"] - uni["e_corr"]), "e_corr": dis["e_corr"], "e_corr_unif": uni["e_corr"],
            "resid": dis["resid"], "delta": dis["delta"], "G": g, "resid_l2": dis["resid_l2"], "steps": dis["steps"]}
