#!/usr/bin/env python3
"""Shell energy of the folded-Yukawa well at the strand-pair bond range (Conditional).

Owner card 2026-12-04 ("Switch, as a Conditional row", on "Switch production to radial
placement plus the derived shell term?"): production FCC placement goes back to radial and
gains this term. Why both together: the layer fold puts shell structure into the placement
itself, so adding a shell energy on top of it counts the shell twice (D13); radial placement
has no shell structure of its own, so the shell enters once, here (D14).
Audit: docs/audits/2026-12-04-finite-surface-and-coulomb-shape.md, D12-D14.

The well (all lengths from the corpus CAL-3 length lambda_bar_pi, nothing fitted):
  * shape: the uniform ball of radius R = lambda_bar_pi * A^(1/3) folded with the normalised
    Yukawa kernel of range a = lambda_bar_pi / 2 (CrossingStrandBondRangeHypothesis with the
    production strand-pair rule p = 2: `QOU.Nuclear.StrandPairBondRange.pair_range`);
  * depth: V0 = E_F(rho = 3 / (4 pi lambda_bar_pi^3)) + B_pre / A, with B_pre the nucleus's own
    pre-shell binding (radial strong part minus corpus Coulomb), so the term never reads itself;
  * spin-orbit: C * hbar*omega(A) * (l.s) with the corpus C = -(q0 - 1)
    (RadialSpinOrbitReductionHypothesis);
  * hbar^2/m uses the predicted proton mass, not a measured one.
Shell energy: Strutinsky smoothing (Gaussian width 1.2 hbar*omega, Laguerre order 2) with the
continuum-safe free-box subtraction of Kruppa (1998). dB_shell = -(dE_Z + dE_N).

STATUS (owner card 2027-01-01 17:26:52Z, "Keep Conditional, say so"): the smoothing order
(Laguerre order 2, i.e. the degree-4 correction 15/8 - 5/2 x^2 + 1/2 x^4, "order 4") and the
width GAMMA_HW = 1.2 = 6/5 hbar*omega are two selected parameters, not derived from QOU. Every row
that rests on this term stays Conditional and names them.
The empty box that is subtracted carries the same l.s shift as the well (owner card 2027-01-01
17:50:23Z, "Fix it and open the PR"). Until then it did not, the unbound states did not cancel and
the term grew with the box. Where the last proton or neutron is unbound in the well the occupied
levels are box states, so the value there still depends on the box and has no meaning.
Audit: docs/audits/2027-01-01-shell-smoothing-not-derived.md; test:
tests/test_shell_term_box_independence.py.

PRECISION (float64-intentional): the radial levels come from a finite-difference
Hamiltonian in a box R + 8 lambda_bar_pi (LAPACK tridiagonal eigensolver), and the smoothing
is float64. The term is evaluated on a 1/12 fm and a 1/24 fm grid and Richardson-extrapolated
to h -> 0 on its O(h^2) error (owner card 2026-12-11, "Adopt h->0 extrapolation"); an
exact-arithmetic eigen-solve of ~30 000 wells is not feasible in the production run. The
result is handed back as an mpmath mpf from its float repr and labelled Conditional.
Measured budget (bean qou-sdx14, 2026-12-11; 16O, 40Ca, 90Zr, 208Pb): float64 rounding of the
levels moves dB_shell by about 1e-11 MeV (dense vs tridiagonal solver); the 1/12 fm grid alone
biased it by +0.007 to +0.023 MeV there (clean O(h^2): halving ratios 3.92-4.00, Richardson
estimates agree to <= 7e-5 MeV). Over the whole mass table the extrapolation moved B_pred by
a median 0.012 MeV and at most 0.065 MeV (superheavy Z >= 115). The remaining error after
extrapolation is O(h^4), below 1e-4 MeV. Scope: A >= 16 (the scope of the D9-D14 preregistration);
below it the term is 0.
"""
from __future__ import annotations

import math  # float64-ok: float64-intentional shell term (module docstring)
import os
from concurrent.futures import ProcessPoolExecutor

import numpy as np  # float64-ok: float64-intentional shell term (module docstring)
from mpmath import mp

from scipy.linalg import eigh_tridiagonal  # float64-ok: float64-intentional shell term (module docstring)

import coulomb_energy as ce

A_MIN = 16
LMAX = 16
NSTATES = 40
NGRID_PER_FM = 12
BOND_STRANDS = 2  # production strand-pair rule p = 2 (portCap_two_eq_cap3Strand)
GAMMA_HW = 1.2
LAM = float(ce.LAMBDA_BAR_PI_FM)  # float64-ok: float64-intentional (see module docstring)
RANGE = LAM / BOND_STRANDS
_LAG2 = (15 / 8, -5 / 2, 1 / 2)
_SQPI = math.sqrt(math.pi)


class ShellTerm:
    """dB_shell(Z, N, B_pre) for the production mass table; caches the free box per A."""

    def __init__(self, m_nucleon_mev, q0):
        m = mp.mpf(m_nucleon_mev)
        self.hb2m = float(ce.HBAR_C_MEV_FM ** 2 / m)  # float64-ok: float64-intentional (see module docstring)
        self.c_ls = float(-(mp.mpf(q0) - 1))  # float64-ok: float64-intentional (see module docstring)
        self._hw = {}
        self._free = {}
        self._done = {}
        rho = 3.0 / (4.0 * math.pi * LAM ** 3)
        kf = (3.0 * math.pi ** 2 * rho / 2.0) ** (1.0 / 3.0)
        self.e_fermi = self.hb2m * kf ** 2 / 2.0

    def hbar_omega(self, A):
        if A not in self._hw:
            hw = mp.mpf(5) / 4 * mp.cbrt(mp.mpf(3) / 2) * mp.mpf(repr(self.hb2m)) \
                / ce.LAMBDA_BAR_PI_FM ** 2 / mp.cbrt(A)
            self._hw[A] = float(hw)  # float64-ok: float64-intentional (see module docstring)
        return self._hw[A]

    @staticmethod
    def fold_shape(r, R, lam):
        mu = 1.0 / lam
        r = np.maximum(r, 1e-9)  # float64-ok: float64-intentional shell term (module docstring)
        inside = 1.0 - (1.0 + mu * R) * np.exp(-mu * R) * np.sinh(mu * r) / (mu * r)
        outside = 0.5 * ((mu * R - 1.0) * np.exp(mu * (R - r))
                         + (mu * R + 1.0) * np.exp(-mu * (R + r))) / (mu * r)
        return np.where(r <= R, inside, outside)

    def _grid(self, A, k=1):
        R = LAM * A ** (1.0 / 3.0)
        Rb = R + 8 * LAM
        n = int(Rb * NGRID_PER_FM * k)
        h = Rb / (n + 1)
        return R, h, h * np.arange(1, n + 1)

    def _radial(self, V, h, r, l):
        diag = self.hb2m / h ** 2 + V + self.hb2m * l * (l + 1) / (2.0 * r ** 2)
        off = np.full(len(V) - 1, -self.hb2m / (2.0 * h ** 2))
        # Lowest NSTATES of the symmetric tridiagonal matrix (LAPACK stebz/stein): the same
        # levels as dense eigvalsh to ~1e-11 MeV (bean qou-sdx14), at O(n) per level.
        return eigh_tridiagonal(diag, off, eigvals_only=True, select="i",
                                select_range=(0, NSTATES - 1))

    def _levels(self, A, depth, k=1):
        R, h, r = self._grid(A, k)
        if depth is None:
            V = np.zeros(len(r))
        else:
            V = -depth * self.fold_shape(r, R, RANGE) / self.fold_shape(np.array([0.0]), R, RANGE)[0]
        hw = self.hbar_omega(A)
        es, ds = [], []
        for l in range(LMAX + 1):
            ev = self._radial(V, h, r, l)
            # The empty box (depth None) carries the same l.s shift as the well: without it the
            # unbound states do not cancel and the term grows with the box (2027-01-01 audit).
            for tj2 in ([1] if l == 0 else [2 * l + 1, 2 * l - 1]):
                ls = l / 2 if tj2 == 2 * l + 1 else -(l + 1) / 2
                es.extend(ev + self.c_ls * hw * ls)
                ds.extend([tj2 + 1] * len(ev))
        o = np.argsort(es)
        return np.asarray(es)[o], np.asarray(ds)[o]

    @staticmethod
    def _erf(t):
        # Same doubles as np.vectorize(math.erf)(t), without vectorize's per-call setup.
        return np.array([math.erf(x) for x in t.tolist()], dtype=float)

    @staticmethod
    def _cum0(t):
        """n0 of `_cum`, alone, with the same floating-point operations in the same order
        (so the same bits): the bisection in `_kruppa` reads only n0."""
        t = np.asarray(t, dtype=float)
        e = np.exp(-t * t)
        erf = ShellTerm._erf(t)
        i0 = _SQPI / 2 * (1 + erf)
        i2 = (2 - 1) / 2 * i0 - t ** (2 - 1) * e / 2
        i4 = (4 - 1) / 2 * i2 - t ** (4 - 1) * e / 2
        return sum(_LAG2[j] * (i0, i2, i4)[j] for j in range(3)) / _SQPI

    @staticmethod
    def _cum(t):
        t = np.asarray(t, dtype=float)
        e = np.exp(-t * t)
        erf = ShellTerm._erf(t)
        I = [_SQPI / 2 * (1 + erf), -e / 2]
        for k in range(2, 6):
            I.append((k - 1) / 2 * I[k - 2] - t ** (k - 1) * e / 2)
        n0 = sum(_LAG2[j] * I[2 * j] for j in range(3)) / _SQPI
        n1 = sum(_LAG2[j] * I[2 * j + 1] for j in range(3)) / _SQPI
        return n0, n1

    def _kruppa(self, lv, lv0, npart, gamma):
        e, d = lv
        e0, d0 = lv0
        cut = max(float(e[np.searchsorted(np.cumsum(d), 420)]), 0.0) + 5 * gamma  # float64-ok: float64-intentional shell term (module docstring)
        m, m0 = e <= cut, e0 <= cut
        e, d, e0, d0 = e[m], d[m], e0[m0], d0[m0]
        left, S = npart, 0.0
        for ei, di in zip(e, d):
            take = min(di, left)
            S += take * ei
            left -= take
            if left == 0:
                break

        def Nt(lam):
            return float(np.dot(d, self._cum0((lam - e) / gamma))  # float64-ok: float64-intentional shell term (module docstring)
                         - np.dot(d0, self._cum0((lam - e0) / gamma)))

        lo, hi = e[0] - 6 * gamma, cut - 4 * gamma
        for _ in range(60):
            mid = (lo + hi) / 2
            if Nt(mid) < npart:
                lo = mid
            else:
                hi = mid
        lam = (lo + hi) / 2
        a0, a1 = self._cum((lam - e) / gamma)
        b0, b1 = self._cum((lam - e0) / gamma)
        Et = float(np.dot(d, e * a0 + gamma * a1) - np.dot(d0, e0 * b0 + gamma * b1))  # float64-ok: float64-intentional shell term (module docstring)
        return S - Et

    def delta_b(self, Z, N, b_pre):
        """Shell binding dB_shell (MeV, mpf) of (Z, N) given its pre-shell binding b_pre."""
        A = Z + N
        if A < A_MIN:
            return mp.mpf(0)
        key = (Z, N, float(b_pre))  # float64-ok: the result depends on b_pre only through float(b_pre) (module docstring)
        if key in self._done:
            return mp.mpf(self._done[key])
        return mp.mpf(self._delta_b_repr(*key))

    def _delta_b_grid(self, Z, N, depth, k):
        A = Z + N
        if (A, k) not in self._free:
            self._free[(A, k)] = self._levels(A, None, k)
        lv, lv0 = self._levels(A, depth, k), self._free[(A, k)]
        g = GAMMA_HW * self.hbar_omega(A)
        dz = self._kruppa(lv, lv0, Z, g) if Z > 0 else 0.0
        dn = self._kruppa(lv, lv0, N, g) if N > 0 else 0.0
        return -(dz + dn), self._grid(A, k)[1]

    def _delta_b_repr(self, Z, N, b_pre_f):
        """dB_shell at h -> 0 (owner card 2026-12-11, "Adopt h->0 extrapolation"): the term on
        the 1/12 fm grid and on the 1/24 fm grid, Richardson-extrapolated on its O(h^2) error
        with the two actual spacings: dB_0 = (h1^2 dB_2 - h2^2 dB_1) / (h1^2 - h2^2)."""
        A = Z + N
        depth = self.e_fermi + b_pre_f / A  # float64-intentional (see module docstring)
        d1, h1 = self._delta_b_grid(Z, N, depth, 1)
        d2, h2 = self._delta_b_grid(Z, N, depth, 2)
        d0 = (h1 * h1 * d2 - h2 * h2 * d1) / (h1 * h1 - h2 * h2)
        return repr(float(d0))  # float64-ok: float64-intentional shell term (module docstring)

    def prefetch(self, items, workers=None):
        """Compute `delta_b` for many (Z, N, b_pre) at once in worker processes.

        Speed only: each worker runs the same `_delta_b_repr` on the same float inputs, so
        `delta_b` returns the same value it would have computed in this process (checked
        byte-for-byte on the production mass-table witness). Workers default to the CPU
        count; QOU_SHELL_WORKERS overrides it, and 1 keeps everything in this process.
        """
        if workers is None:
            workers = int(os.environ.get("QOU_SHELL_WORKERS", os.cpu_count() or 1))
        keys = sorted({(Z, N, float(b)) for Z, N, b in items  # float64-ok: same key as delta_b
                       if Z + N >= A_MIN} - set(self._done))
        if workers <= 1 or len(keys) < 2:
            for k in keys:
                self._done[k] = self._delta_b_repr(*k)
            return
        # One mass number stays in one worker, so its free box (`_free`) is built once.
        by_a = {}
        for k in keys:
            by_a.setdefault(k[0] + k[1], []).append(k)
        chunks = [[] for _ in range(workers)]
        for group in sorted(by_a.values(), key=len, reverse=True):
            min(chunks, key=len).extend(group)
        with ProcessPoolExecutor(max_workers=workers, initializer=_worker_init,
                                 initargs=(self,)) as ex:
            for part in ex.map(_worker_run, chunks):
                self._done.update(part)


_WORKER = None


def _worker_init(term):
    global _WORKER
    _WORKER = term


def _worker_run(keys):
    return {k: _WORKER._delta_b_repr(*k) for k in keys}
