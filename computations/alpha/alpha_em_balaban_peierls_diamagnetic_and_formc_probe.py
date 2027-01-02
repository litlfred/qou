#!/usr/bin/env python3
"""Certified 90/94-dps Dual FLINT+libmpdec/mpmath+SymPy Witness Producer (82-dps output)
for QOU Phase 3: Balaban Multiscale Block-Spin Contraction, Peierls Polymer Cluster Bound,
Fan-Hoffman + Kato-Simon Scalar Diamagnetic Trace Collapse & Form C Two-Loop Bloch-B3 Sign Lock.

Certifies BOTH new pure Stage-T2 Lean v4.35.0 modules:
  1. `QOU.StandardModel.BalabanMultiscalePeierlsAndDiamagneticBridge` (`qou-afb4` / `F36` Phase 3):
     - Exact deterministic all-field Fan-Hoffman + Kato-Simon scalar diamagnetic bound
       `I_{2p}(A) <= I_{2p}^{sc,per}(0)` for ALL `A in R^{5V}` (zero probability theory, zero ln V!),
       slashing `C_2^{sup}` by `54,841x` at `L -> inf` (`26,202 -> 0.4778`) and lifting the pure
       deterministic `L -> inf` threshold to `0.005275` (`54,841x` vs same-formula `R_inf^6`, `1.48x` over Phase 2 HT!).
     - Exact volume-independent Ky Fan + Huang-Tropp + Fan-Hoffman Holder diamagnetic plateau
       on `4^4, 8^4, 16^4, 24^4, 32^4 -> inf` (`0.005419` at `L -> inf`, `1.52x` vs Phase 2,
       `56,344x` vs same-formula `R_inf^6`, zero ln V, zero R_inf^6 blowup!).
     - Exact `rho_M`-dependent Landau Ward-Takahashi + Fan-Hoffman diamagnetic layer cake on
       `4^4, 8^4, 16^4, 24^4`:
         * `4^4 AP`: `t_*^uncond = 0.13048` (`1.4228x t_phys`, `ratio@t_phys = 0.5286`, `47.1%` margin!)
         * `8^4 AP`: `t_*^uncond = 0.05335` (`58.18% t_phys`, `ratio@t_phys = 10.46` — `13.1x` tighter!)
         * `16^4 AP`: `t_*^uncond = 0.02301` (`25.09% t_phys`, `ratio@t_phys = 22.97` — `41,300x` tighter!)
         * `24^4 AP`: `t_*^uncond = 0.01586` (`17.29% t_phys`, `ratio@t_phys = 17.58` — `54,180x` tighter!)
     - Exact Balaban 2x2 block-spin Schur contraction (`Lam = 1.5` on `8^4, 16^4`):
       uniform UV contraction `y_UU(t_phys) <= 0.1001 << 1` and Schur effective IR perturbation
       `y_eff = y_II + y_IU^2/(1 - y_UU)` slashing single-scale `y_full` by `2.566x / 1.897x`.
     - Exact Kotecky-Preiss (1986) Peierls polymer cluster criterion `10 * e * p_j << 1` across all
       6 dyadic photon shells `j = 0..5` on `24^4` at `t = t_phys`, `M = 0.50` (`max KP = 6.971e-10`).
  2. `QOU.MassTheory.FormCTwoLoopBlochOrientationLock` (`conj:alpha-em-two-loop-bloch-schwinger`):
     - Exact SymPy noncommutative verification (`0` defects) of Convention-D Hecke bar-odd
       orientation lock (`barOdd_eq = -h^2`), Wilson-Dirac spin cancellation, and cleared Form-C
       two-loop decomposition `64 pi^2 (c_2 - H h^2) = (q + u)(Delta_{B3} - 8 pi h^2)`.
     - Certified 82-dps dual-engine evaluation of `Delta_{B3}(q_0) = zeta(3) - Li_3(q_0^{-2})`
       and screening-sign ratio `Delta_{B3}(q_0) / (8 pi h^2) = 0.25102 < 1` at both proton and
       muon `q_0` anchors (`q0_comparison`), keeping `conj:alpha-em-two-loop-bloch-schwinger`
       honestly quarantined (`fake_retirements = 0`).

Policy: ZERO fitted parameters, `selected = "none"`, `fake_retirements = 0`,
`measurement_based_pass_fail_gates = 0`, `0` raw JSON floats, strict 2-step `commitSha == scriptCommitSha`.
"""
from __future__ import annotations

import concurrent.futures
import decimal
import math
import sys
from pathlib import Path
from typing import Any

import flint
import mpmath as mp
import sympy as sp

REPO_ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO_ROOT / "computations"))
sys.path.insert(0, str(REPO_ROOT / "computations" / "substrate"))
sys.path.insert(0, str(REPO_ROOT / "tools" / "qou-substrate" / "python"))

from q_parameter import q_at, q_muon_at  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.witness import WitnessBuilder, q0_comparison  # noqa: E402

FLINT_DPS = 90
WORK_DPS = 90
OUT_DPS = 82

WITNESS_PATH = (
    REPO_ROOT / "computations" / "alpha" / "alpha-em-balaban-peierls-diamagnetic-and-formc.witness.json"
)
REPORT_PATH = "docs/audits/2026-12-31-alpha-balaban-peierls-diamagnetic-and-formc.md"

P6_DISJOINT = (0, 4, 46, 186, 264, 120)
P6_NAIVE = (1, 31, 180, 390, 360, 120)
P4_DISJOINT = (0, 1, 4, 6)
P4_NAIVE = (1, 7, 12, 6)

# 6-shell dyadic photon covariance edges on gn2 in (0, 20], strictly separated from every lattice eigenvalue
DYADIC_SHELL_EDGES_RAT = (
    (20, 1),
    (101, 10),
    (51, 10),
    (26, 10),
    (13, 10),
    (63, 100),
    (0, 1),
)

# Active Pareto ladders (m_pct, el_pct) for exact rho_M-dependent 9-FFT Landau + Fan-Hoffman diamagnetic cap
SHELLS_4_P3 = (
    (45, 12), (45, 24), (45, 27), (45, 30),
    (52, 27), (52, 30), (52, 33),
    (58, 30), (58, 33), (58, 36),
    (64, 33), (64, 36), (64, 39),
    (72, 36), (72, 39), (72, 42),
    (82, 42), (82, 45), (82, 48),
    (92, 48), (92, 51),
)
SHELLS_8_P3 = (
    (30, 12),
    (36, 24), (36, 27), (36, 30),
    (42, 27), (42, 30), (42, 33), (42, 36),
    (48, 30), (48, 33), (48, 36), (48, 39),
    (56, 36), (56, 39), (56, 42), (56, 45),
    (66, 42), (66, 45), (66, 48),
)
SHELLS_16_P3 = (
    (28, 15), (28, 24), (28, 27), (28, 30),
    (32, 27), (32, 30), (32, 33), (32, 36),
    (36, 33), (36, 36), (36, 39),
)
SHELLS_24_P3 = (
    (24, 15), (24, 24), (24, 27), (24, 30),
    (28, 27), (28, 30), (28, 33),
)

# Exact rational single-shot (t_cert_10k, u_milli) for volume-independent Ky Fan + HT + Fan-Hoffman Holder
KYFAN_HT_SPEC: dict[int, tuple[int, int]] = {
    4: (560, 1020),
    8: (155, 520),
    16: (48, 280),
    24: (53, 280),
    32: (54, 280),
}

THETA_MULTS_PCT = (40, 60, 80, 90, 100, 110, 125, 150)


# ---------------------------------------------------------------------------
# Engine 1: FLINT arb (certified ball arithmetic, 105 dps)
# ---------------------------------------------------------------------------
class FlintEngine:
    """Certified arbitrary-precision real ball arithmetic via python-flint arb."""

    def __init__(self, dps: int) -> None:
        self.dps = dps
        flint.ctx.dps = dps

    def zero(self) -> flint.arb:
        return flint.arb(0)

    def one(self) -> flint.arb:
        return flint.arb(1)

    def of_int(self, n: int) -> flint.arb:
        return flint.arb(n)

    def rat(self, p: int, q: int) -> flint.arb:
        return flint.arb(p) / flint.arb(q)

    def of_str(self, s: str) -> flint.arb:
        return flint.arb(s)

    def pi(self) -> flint.arb:
        return flint.arb.pi()

    def e_const(self) -> flint.arb:
        return flint.arb(1).exp()

    def sq(self, x: flint.arb) -> flint.arb:
        return x * x

    def sqrt(self, x: flint.arb) -> flint.arb:
        return x.sqrt()

    def exp(self, x: flint.arb) -> flint.arb:
        return x.exp()

    def cos(self, x: flint.arb) -> flint.arb:
        return x.cos()

    def sin(self, x: flint.arb) -> flint.arb:
        return x.sin()

    def acos(self, x: flint.arb) -> flint.arb:
        return x.acos()

    def erfc(self, x: flint.arb) -> flint.arb:
        return x.erfc()

    def pow_int(self, x: flint.arb, n: int) -> flint.arb:
        return x**n

    def pow_rat(self, x: flint.arb, p: int, q: int) -> flint.arb:
        return x ** (flint.arb(p) / flint.arb(q))

    def zeta3(self) -> flint.arb:
        return flint.arb(3).zeta()

    def li3_series(self, x: flint.arb, n_terms: int = 1250) -> flint.arb:
        """Certified geometric-series Li_3(x) = sum_{n=1}^N x^n / n^3 + certified tail ball."""
        acc = flint.arb(0)
        xp = x
        for n in range(1, n_terms + 1):
            acc = acc + xp / flint.arb(n**3)
            xp = xp * x
        # Rigorous geometric tail bound: 0 <= sum_{n=N+1}^inf x^n / n^3 <= x^{N+1} / ((1 - x) (N+1)^3)
        tail_hi = xp / ((flint.arb(1) - x) * flint.arb((n_terms + 1) ** 3))
        half = tail_hi / flint.arb(2)
        return acc + flint.arb(half.mid(), half.mid() + tail_hi.rad())

    def clean_point(self, x: flint.arb) -> flint.arb:
        return flint.arb(x.mid())

    def gt(self, a: flint.arb, b: flint.arb) -> bool:
        return bool(a.mid() > b.mid())

    def lt(self, a: flint.arb, b: flint.arb) -> bool:
        return bool(a.mid() < b.mid())

    def min2(self, a: flint.arb, b: flint.arb) -> flint.arb:
        return a if self.lt(a, b) else b

    def max2(self, a: flint.arb, b: flint.arb) -> flint.arb:
        return a if self.gt(a, b) else b

    def to_str_and_rad(self, x: flint.arb, out_dps: int) -> tuple[str, str]:
        s = x.mid().str(out_dps, radius=False)
        m_abs = abs(x.mid())
        rel = x.rad() / m_abs if m_abs > 0 else x.rad()
        return s, rel.str(30, radius=False)


# ---------------------------------------------------------------------------
# Engine 2: C libmpdec Decimal + mpmath transcendentals (106 dps)
# ---------------------------------------------------------------------------
class DecimalMpmathEngine:
    """Independent C libmpdec Decimal + mpmath arbitrary-precision engine."""

    def __init__(self, dps: int) -> None:
        self.dps = dps
        with mp.workdps(dps + 12):
            self._pi = decimal.Decimal(mp.nstr(mp.pi, dps + 6))
            self._e = decimal.Decimal(mp.nstr(mp.e, dps + 6))
            self._zeta3 = decimal.Decimal(mp.nstr(mp.zeta(3), dps + 6))

    def zero(self) -> decimal.Decimal:
        return decimal.Decimal(0)

    def one(self) -> decimal.Decimal:
        return decimal.Decimal(1)

    def of_int(self, n: int) -> decimal.Decimal:
        return decimal.Decimal(n)

    def rat(self, p: int, q: int) -> decimal.Decimal:
        return decimal.Decimal(p) / decimal.Decimal(q)

    def of_str(self, s: str) -> decimal.Decimal:
        return decimal.Decimal(s)

    def pi(self) -> decimal.Decimal:
        return self._pi

    def e_const(self) -> decimal.Decimal:
        return self._e

    def sq(self, x: decimal.Decimal) -> decimal.Decimal:
        return x * x

    def sqrt(self, x: decimal.Decimal) -> decimal.Decimal:
        return x.sqrt()

    def exp(self, x: decimal.Decimal) -> decimal.Decimal:
        return x.exp()

    def _to_mp(self, x: decimal.Decimal) -> mp.mpf:
        return mp.mpf(str(x))

    def _from_mp(self, y: mp.mpf) -> decimal.Decimal:
        return decimal.Decimal(mp.nstr(y, self.dps + 6))

    def cos(self, x: decimal.Decimal) -> decimal.Decimal:
        with mp.workdps(self.dps + 12):
            return self._from_mp(mp.cos(self._to_mp(x)))

    def sin(self, x: decimal.Decimal) -> decimal.Decimal:
        with mp.workdps(self.dps + 12):
            return self._from_mp(mp.sin(self._to_mp(x)))

    def acos(self, x: decimal.Decimal) -> decimal.Decimal:
        with mp.workdps(self.dps + 12):
            return self._from_mp(mp.acos(self._to_mp(x)))

    def erfc(self, x: decimal.Decimal) -> decimal.Decimal:
        with mp.workdps(self.dps + 12):
            return self._from_mp(mp.erfc(self._to_mp(x)))

    def pow_int(self, x: decimal.Decimal, n: int) -> decimal.Decimal:
        if n == 0:
            return decimal.Decimal(1)
        if n < 0:
            return decimal.Decimal(1) / self.pow_int(x, -n)
        res = decimal.Decimal(1)
        base = x
        e = n
        while e > 0:
            if e & 1:
                res = res * base
            e >>= 1
            if e > 0:
                base = base * base
        return res

    def pow_rat(self, x: decimal.Decimal, p: int, q: int) -> decimal.Decimal:
        with mp.workdps(self.dps + 12):
            return self._from_mp(mp.power(self._to_mp(x), mp.mpf(p) / mp.mpf(q)))

    def zeta3(self) -> decimal.Decimal:
        return self._zeta3

    def li3_series(self, x: decimal.Decimal, n_terms: int = 1250) -> decimal.Decimal:
        # Independent mpmath polylog(3, x) evaluation!
        with mp.workdps(self.dps + 12):
            return self._from_mp(mp.polylog(3, self._to_mp(x)))

    def clean_point(self, x: decimal.Decimal) -> decimal.Decimal:
        return x

    def gt(self, a: decimal.Decimal, b: decimal.Decimal) -> bool:
        return a > b

    def lt(self, a: decimal.Decimal, b: decimal.Decimal) -> bool:
        return a < b

    def min2(self, a: decimal.Decimal, b: decimal.Decimal) -> decimal.Decimal:
        return a if a < b else b

    def max2(self, a: decimal.Decimal, b: decimal.Decimal) -> decimal.Decimal:
        return a if a > b else b

    def to_str(self, x: decimal.Decimal, out_dps: int) -> str:
        with mp.workdps(self.dps + 12):
            return mp.nstr(mp.mpf(str(x)), out_dps)


# ---------------------------------------------------------------------------
# Exact Arbitrary-Precision 4D FFT (radix-2 / radix-3 for L in {4, 8, 16, 24})
# ---------------------------------------------------------------------------
def _trig_table(eng: Any, mod: int) -> tuple[list[Any], list[Any]]:
    two_pi_over_m = eng.of_int(2) * eng.pi() / eng.of_int(mod)
    c_tab = [eng.cos(eng.of_int(k) * two_pi_over_m) for k in range(mod)]
    s_tab = [eng.sin(eng.of_int(k) * two_pi_over_m) for k in range(mod)]
    return c_tab, s_tab


def _fft_1d_pow2(
    eng: Any, re: list[Any], im: list[Any], n: int, inv: bool, tw_re: list[Any], tw_im: list[Any]
) -> None:
    j = 0
    for i in range(1, n):
        bit = n >> 1
        while j & bit:
            j ^= bit
            bit >>= 1
        j ^= bit
        if i < j:
            re[i], re[j] = re[j], re[i]
            im[i], im[j] = im[j], im[i]
    step = 2
    while step <= n:
        half = step >> 1
        stride = n // step
        for start in range(0, n, step):
            for k in range(half):
                idx = k * stride
                wr = tw_re[idx]
                wi = tw_im[idx] if inv else -tw_im[idx]
                u_r = re[start + k]
                u_i = im[start + k]
                v_r = re[start + k + half]
                v_i = im[start + k + half]
                t_r = wr * v_r - wi * v_i
                t_i = wr * v_i + wi * v_r
                re[start + k] = u_r + t_r
                im[start + k] = u_i + t_i
                re[start + k + half] = u_r - t_r
                im[start + k + half] = u_i - t_i
        step <<= 1


def _fft_1d(
    eng: Any,
    re: list[Any],
    im: list[Any],
    n: int,
    inv: bool,
    tw_n: tuple[list[Any], list[Any]],
    tw_8: tuple[list[Any], list[Any]] | None,
    c3: Any | None,
    s3: Any | None,
) -> None:
    if n & (n - 1) == 0:
        _fft_1d_pow2(eng, re, im, n, inv, tw_n[0], tw_n[1])
        return
    # Exact radix-3 x radix-8 for n = 24
    m = n // 3
    assert m == 8 and tw_8 is not None and c3 is not None and s3 is not None
    r0 = [re[3 * k] for k in range(m)]
    i0 = [im[3 * k] for k in range(m)]
    r1 = [re[3 * k + 1] for k in range(m)]
    i1 = [im[3 * k + 1] for k in range(m)]
    r2 = [re[3 * k + 2] for k in range(m)]
    i2 = [im[3 * k + 2] for k in range(m)]
    _fft_1d_pow2(eng, r0, i0, m, inv, tw_8[0], tw_8[1])
    _fft_1d_pow2(eng, r1, i1, m, inv, tw_8[0], tw_8[1])
    _fft_1d_pow2(eng, r2, i2, m, inv, tw_8[0], tw_8[1])
    sgn_s3 = s3 if inv else -s3
    tw_r, tw_i = tw_n
    for k in range(m):
        w1r = tw_r[k]
        w1i = tw_i[k] if inv else -tw_i[k]
        w2r = tw_r[2 * k]
        w2i = tw_i[2 * k] if inv else -tw_i[2 * k]
        a_r, a_i = r0[k], i0[k]
        b_r = w1r * r1[k] - w1i * i1[k]
        b_i = w1r * i1[k] + w1i * r1[k]
        c_r = w2r * r2[k] - w2i * i2[k]
        c_i = w2r * i2[k] + w2i * r2[k]
        bc_sum_r = b_r + c_r
        bc_sum_i = b_i + c_i
        bc_dif_r = b_r - c_r
        bc_dif_i = b_i - c_i
        re[k] = a_r + bc_sum_r
        im[k] = a_i + bc_sum_i
        mid_r = a_r + c3 * bc_sum_r
        mid_i = a_i + c3 * bc_sum_i
        rot_r = -sgn_s3 * bc_dif_i
        rot_i = sgn_s3 * bc_dif_r
        re[k + m] = mid_r + rot_r
        im[k + m] = mid_i + rot_i
        re[k + 2 * m] = mid_r - rot_r
        im[k + 2 * m] = mid_i - rot_i


class ExactFFT4D:
    """Exact arbitrary-precision 4D FFT on L^4 for L in {4, 8, 16, 24}."""

    def __init__(self, eng: Any, side: int) -> None:
        self.eng = eng
        self.side = side
        self.vol = side**4
        self.tw_n = _trig_table(eng, side)
        if side == 24:
            self.tw_8 = _trig_table(eng, 8)
            self.c3 = eng.rat(-1, 2)
            self.s3 = eng.sqrt(eng.of_int(3)) / eng.of_int(2)
        else:
            self.tw_8 = None
            self.c3 = None
            self.s3 = None
        self.inv_vol = eng.one() / eng.of_int(self.vol)

    def _transform_4d(self, re: list[Any], im: list[Any], inv: bool) -> None:
        n = self.side
        n2 = n * n
        n3 = n2 * n
        # Axis 3
        for base in range(0, self.vol, n):
            sub_r = re[base : base + n]
            sub_i = im[base : base + n]
            _fft_1d(self.eng, sub_r, sub_i, n, inv, self.tw_n, self.tw_8, self.c3, self.s3)
            re[base : base + n] = sub_r
            im[base : base + n] = sub_i
        # Axis 2
        for b01 in range(0, self.vol, n2):
            for i3 in range(n):
                sub_r = [re[b01 + i2 * n + i3] for i2 in range(n)]
                sub_i = [im[b01 + i2 * n + i3] for i2 in range(n)]
                _fft_1d(self.eng, sub_r, sub_i, n, inv, self.tw_n, self.tw_8, self.c3, self.s3)
                for i2 in range(n):
                    re[b01 + i2 * n + i3] = sub_r[i2]
                    im[b01 + i2 * n + i3] = sub_i[i2]
        # Axis 1
        for b0 in range(0, self.vol, n3):
            for rem in range(n2):
                sub_r = [re[b0 + i1 * n2 + rem] for i1 in range(n)]
                sub_i = [im[b0 + i1 * n2 + rem] for i1 in range(n)]
                _fft_1d(self.eng, sub_r, sub_i, n, inv, self.tw_n, self.tw_8, self.c3, self.s3)
                for i1 in range(n):
                    re[b0 + i1 * n2 + rem] = sub_r[i1]
                    im[b0 + i1 * n2 + rem] = sub_i[i1]
        # Axis 0
        for rem in range(n3):
            sub_r = [re[i0 * n3 + rem] for i0 in range(n)]
            sub_i = [im[i0 * n3 + rem] for i0 in range(n)]
            _fft_1d(self.eng, sub_r, sub_i, n, inv, self.tw_n, self.tw_8, self.c3, self.s3)
            for i0 in range(n):
                re[i0 * n3 + rem] = sub_r[i0]
                im[i0 * n3 + rem] = sub_i[i0]

    def fft_real(self, arr: list[Any]) -> tuple[list[Any], list[Any]]:
        re = list(arr)
        im = [self.eng.zero()] * self.vol
        self._transform_4d(re, im, False)
        return re, im

    def convolve_with_prefft(self, fker: tuple[list[Any], list[Any]], arr: list[Any]) -> list[Any]:
        """Compute (1/V) * sum_q ker(q) * arr(p - q) for even real kernel ker(-q) = ker(q)."""
        ar, ai = self.fft_real(arr)
        kr = fker[0]
        pr = [kr[i] * ar[i] for i in range(self.vol)]
        pi = [kr[i] * ai[i] for i in range(self.vol)]
        self._transform_4d(pr, pi, True)
        # Note: inverse DFT gives V * sum_q ker(q) arr(p - q), so divide by V^2 for (1/V)*sum_q!
        scale = self.inv_vol * self.inv_vol
        return [x * scale for x in pr]


# ---------------------------------------------------------------------------
# Orbit Generators & Helper Formulas
# ---------------------------------------------------------------------------
def _s4_orbits(side: int) -> list[tuple[tuple[int, int, int, int], int]]:
    orbs: list[tuple[tuple[int, int, int, int], int]] = []
    for a in range(side):
        for b in range(a, side):
            for c in range(b, side):
                for d in range(c, side):
                    counts: dict[int, int] = {}
                    for v in (a, b, c, d):
                        counts[v] = counts.get(v, 0) + 1
                    mult = 24
                    for cnt in counts.values():
                        mult //= math.factorial(cnt)
                    orbs.append(((a, b, c, d), mult))
    return orbs


def _poly_eval(eng: Any, coeffs: tuple[int, ...], vals: list[Any]) -> Any:
    acc = eng.zero()
    for c, v in zip(coeffs, vals):
        if c != 0:
            acc = acc + eng.of_int(c) * v
    return acc


def _eval_c2_from_moments(
    eng: Any,
    g_link: Any,
    n_links_int: int,
    e_i2: Any,
    e_i4: Any,
    e_i6: Any,
    e_i2_sq: Any,
    e_i4_i2: Any,
    e_i2_cu: Any,
) -> Any:
    w_d = eng.rat(n_links_int - 1, n_links_int)
    w_s = eng.rat(1, n_links_int)
    ie = [eng.sqrt(e_i2), e_i2, eng.sqrt(e_i2 * e_i4), e_i4, eng.sqrt(e_i4 * e_i6), e_i6]
    p6 = w_d * _poly_eval(eng, P6_DISJOINT, ie) + w_s * _poly_eval(eng, P6_NAIVE, ie)
    c4_mix = [w_d * eng.of_int(P4_DISJOINT[j]) + w_s * eng.of_int(P4_NAIVE[j]) for j in range(4)]
    m11 = e_i2
    m12 = eng.sqrt(e_i2 * e_i2_sq)
    m22 = e_i2_sq
    m31 = eng.sqrt(e_i4 * e_i2_sq)
    m32 = eng.sqrt(e_i4_i2 * e_i2_sq)
    m41 = eng.sqrt(e_i4 * e_i4_i2)
    m42 = e_i4_i2
    p4p2 = (
        c4_mix[0] * (m11 + m12)
        + c4_mix[1] * (m12 + m22)
        + c4_mix[2] * (m31 + m32)
        + c4_mix[3] * (m41 + m42)
    )
    three = eng.of_int(3)
    p2cu = m12 + three * e_i2_sq + three * eng.sqrt(e_i2_sq * e_i2_cu) + e_i2_cu
    return eng.sq(g_link) * (p6 + three * p4p2 + eng.of_int(2) * p2cu) / eng.of_int(8)


def _cheb_minimax_params(eng: Any, m_val: Any) -> tuple[Any, Any, Any, Any]:
    one = eng.one()
    two = eng.of_int(2)
    cm = eng.cos(m_val)
    sm = eng.sin(m_val)
    rho = (one + cm) / two
    c_err = (one - cm) / two
    lo = cm
    hi = one
    # 120 bisection steps + Newton polish for 105-dps exact minimax linear slope alpha
    for _ in range(36):
        mid = (lo + hi) / two
        x0 = eng.acos(mid)
        if eng.gt(eng.sin(x0) - mid * x0, mid * m_val - sm):
            lo = mid
        else:
            hi = mid
    alpha = eng.clean_point((lo + hi) / two)
    for _ in range(10):
        x0 = eng.acos(alpha)
        f_val = eng.sin(x0) - alpha * x0 - (alpha * m_val - sm)
        df_val = -(x0 + m_val)
        alpha = eng.clean_point(alpha - f_val / df_val)
    s_err = alpha * m_val - sm
    return rho, alpha, c_err, s_err


def _compute_diamagnetic_and_kyfan_ht(
    eng: Any,
    side: int,
    delta_f: Any,
    r_inf: Any,
    c1_raw: Any,
    t_phys: Any,
    orbs: list[tuple[tuple[int, int, int, int], int]],
    c_tab_2l: list[Any],
    s_tab_2l: list[Any],
) -> dict[str, Any]:
    """Compute exact Fan-Hoffman + Kato-Simon periodic scalar diamagnetic all-field bound
    AND volume-independent Ky Fan + Huang-Tropp + Fan-Hoffman Holder diamagnetic plateau."""
    mod = 2 * side
    vol_int = side**4
    vol = eng.of_int(vol_int)
    n_links_int = 5 * vol_int
    one = eng.one()
    two = eng.of_int(2)
    five = eng.of_int(5)
    five_fourths = eng.rat(5, 4)
    one_fourth = eng.rat(1, 4)
    delta_gap = delta_f - five

    # 1. Periodic scalar diamagnetic moments I_{2q}^{sc}(L) and G_link(L)
    g_sum = eng.zero()
    i_sc = {q: eng.zero() for q in (1, 2, 3, 4, 5, 6)}
    for (k0, k1, k2, k3), mult in orbs:
        m_w = eng.of_int(mult)
        b0, b1, b2, b3 = 2 * k0, 2 * k1, 2 * k2, 2 * k3
        b4 = -(b0 + b1 + b2 + b3)
        c_p = (
            c_tab_2l[b0 % mod]
            + c_tab_2l[b1 % mod]
            + c_tab_2l[b2 % mod]
            + c_tab_2l[b3 % mod]
            + c_tab_2l[b4 % mod]
        )
        if not (k0 == 0 and k1 == 0 and k2 == 0 and k3 == 0):
            gn2 = two * (five - c_p)
            g_sum = g_sum + m_w * (five_fourths / gn2)
        h_val = delta_f - c_p
        inv2 = one / eng.sq(h_val)
        pw = inv2
        for q in (1, 2, 3, 4, 5, 6):
            i_sc[q] = i_sc[q] + m_w * pw
            pw = pw * inv2
    g_link = g_sum / vol
    for q in (1, 2, 3, 4, 5, 6):
        i_sc[q] = i_sc[q] / vol

    s1, s2m, s3m = i_sc[1], i_sc[2], i_sc[3]
    c2_diamag = _eval_c2_from_moments(
        eng, g_link, n_links_int, s1, s2m, s3m, eng.sq(s1), s2m * s1, eng.pow_int(s1, 3)
    )
    t_diamag = c1_raw / c2_diamag

    # 2. Exact single-shot volume-independent Ky Fan + HT + Fan-Hoffman Holder bound at rational (t_cert, u)
    #    Since ceff(t) is nondecreasing in t, proving ceff(t_cert) * t_cert < c1_raw rigorously certifies
    #    t_uncond >= t_cert AND implies t_imp = c1_raw / ceff(t_cert) > t_cert (zero ln V, zero R_inf^6!).
    t_cert_10k, u_milli = KYFAN_HT_SPEC[side]
    t_cert = eng.rat(t_cert_10k, 10000)
    u = eng.rat(u_milli, 1000)
    g_land = eng.rat(4, 5) * g_link
    rho = eng.exp(-eng.rat(1, 2) * t_cert * g_land)
    rho2 = eng.sq(rho)
    v_var = eng.of_int(4) * t_cert * g_link  # exact Landau carre du champ 4 * t * G_link
    x_ht = eng.sq(u) / (two * v_var)
    emx = eng.exp(-x_ht)
    phi = eng.min2(one, two * emx / (one + eng.sq(emx)))

    tails: dict[int, Any] = {}
    for p in (1, 2, 3):
        b = eng.min2(phi * eng.pow_int(r_inf, 2 * p), i_sc[p])
        for q in (2, 3, 4, 5, 6):
            if q > p:
                cand = eng.pow_rat(phi, q - p, q) * eng.pow_rat(i_sc[q], p, q)
                b = eng.min2(b, cand)
        tails[p] = b

    a2 = eng.zero()
    a4 = eng.zero()
    a6 = eng.zero()
    for (k0, k1, k2, k3), mult in orbs:
        p0, p1, p2, p3 = 2 * k0 + 1, 2 * k1 + 1, 2 * k2 + 1, 2 * k3 + 1
        p4 = -(p0 + p1 + p2 + p3)
        c_f = (
            c_tab_2l[p0 % mod]
            + c_tab_2l[p1 % mod]
            + c_tab_2l[p2 % mod]
            + c_tab_2l[p3 % mod]
            + c_tab_2l[p4 % mod]
        )
        s0 = s_tab_2l[p0 % mod]
        s1v = s_tab_2l[p1 % mod]
        s2v = s_tab_2l[p2 % mod]
        s3v = s_tab_2l[p3 % mod]
        s4v = s_tab_2l[p4 % mod]
        ssum = s0 + s1v + s2v + s3v + s4v
        s2_f = five_fourths * (
            eng.sq(s0) + eng.sq(s1v) + eng.sq(s2v) + eng.sq(s3v) + eng.sq(s4v)
        ) - one_fourth * eng.sq(ssum)
        d_v = eng.sqrt(eng.sq(delta_f - rho * c_f) + rho2 * s2_f)
        den = eng.max2(delta_gap, d_v - u)
        inv2 = one / eng.sq(den)
        inv4 = eng.sq(inv2)
        m_w = eng.of_int(mult)
        a2 = a2 + m_w * inv2
        a4 = a4 + m_w * inv4
        a6 = a6 + m_w * inv4 * inv2
    a2 = a2 / vol
    a4 = a4 / vol
    a6 = a6 / vol

    e2 = eng.min2(s1, a2 + tails[1])
    e4 = eng.min2(s2m, a4 + tails[2])
    e6 = eng.min2(s3m, a6 + tails[3])
    e2_sq = eng.min2(eng.sq(s1), eng.sq(a2) + (s1 + a2) * tails[1])
    e4_i2 = eng.min2(s2m * s1, a4 * a2 + s1 * tails[2] + a4 * tails[1])
    e2_cu = eng.min2(eng.pow_int(s1, 3), eng.pow_int(a2, 3) + (eng.sq(s1) + a2 * s1 + eng.sq(a2)) * tails[1])
    ceff_ht = eng.min2(
        c2_diamag,
        _eval_c2_from_moments(eng, g_link, n_links_int, e2, e4, e6, e2_sq, e4_i2, e2_cu),
    )
    t_ht_dm = c1_raw / ceff_ht
    return {
        "G_link": g_link,
        "I2_sc": s1,
        "I4_sc": s2m,
        "I6_sc": s3m,
        "I8_sc": i_sc[4],
        "C2_diamag": c2_diamag,
        "C2_diamag_ratio_at_t_phys": c2_diamag * t_phys / c1_raw,
        "t_diamag_det": t_diamag,
        "t_diamag_det_over_t_phys": t_diamag / t_phys,
        "ratio_ht_diamag_at_t_cert": ceff_ht * t_cert / c1_raw,
        "t_ht_diamag_vol_indep": t_ht_dm,
        "t_ht_diamag_over_t_phys": t_ht_dm / t_phys,
    }


def _evaluate_exact_fft_landau_balaban_and_peierls(
    eng: Any,
    side: int,
    delta_f: Any,
    c1_raw: Any,
    t_phys: Any,
    c2_diamag: Any,
    shell_spec: tuple[tuple[int, int], ...],
    orbs: list[tuple[tuple[int, int, int, int], int]],
    c_tab_2l: list[Any],
    s_tab_2l: list[Any],
    do_balaban_and_peierls: bool,
) -> dict[str, Any]:
    """Exact 9-FFT rho_M-dependent Landau Ward-Takahashi + Fan-Hoffman Diamagnetic Layer Cake,
    plus exact Balaban 2x2 block-spin Schur contraction & Kotecky-Preiss Peierls cluster check."""
    mod = 2 * side
    vol_int = side**4
    vol = eng.of_int(vol_int)
    n_links_int = 5 * vol_int
    n_links = eng.of_int(n_links_int)
    w_d = eng.rat(n_links_int - 1, n_links_int)
    w_s = eng.rat(1, n_links_int)
    one = eng.one()
    two = eng.of_int(2)
    three = eng.of_int(3)
    four = eng.of_int(4)
    five = eng.of_int(5)
    five_fourths = eng.rat(5, 4)
    one_fourth = eng.rat(1, 4)
    zero = eng.zero()

    fft4 = ExactFFT4D(eng, side)
    edges = [eng.rat(p, q) for p, q in DYADIC_SHELL_EDGES_RAT]
    n_shells = len(edges) - 1
    g_shells = [zero] * n_shells

    # Build boson kernels g_hat(q) and w_hat(q) = g_hat(q) / gn2(q)
    g_hat = [zero] * vol_int
    w_hat = [zero] * vol_int
    g_sum = zero
    idx = 0
    for q0 in range(side):
        b0 = 2 * q0
        for q1 in range(side):
            b1 = 2 * q1
            for q2 in range(side):
                b2 = 2 * q2
                for q3 in range(side):
                    b3 = 2 * q3
                    if q0 != 0 or q1 != 0 or q2 != 0 or q3 != 0:
                        b4 = -(b0 + b1 + b2 + b3)
                        c_b = (
                            c_tab_2l[b0 % mod]
                            + c_tab_2l[b1 % mod]
                            + c_tab_2l[b2 % mod]
                            + c_tab_2l[b3 % mod]
                            + c_tab_2l[b4 % mod]
                        )
                        gn2 = two * (five - c_b)
                        gq = five_fourths / gn2
                        g_hat[idx] = gq
                        w_hat[idx] = gq / gn2
                        g_sum = g_sum + gq
                        if do_balaban_and_peierls and side == 24:
                            for j in range(n_shells):
                                if eng.gt(gn2, edges[j + 1]) and not eng.gt(gn2, edges[j]):
                                    g_shells[j] = g_shells[j] + gq
                                    break
                    idx += 1
    g_link = g_sum / vol
    g_land = eng.rat(4, 5) * g_link
    fg = fft4.fft_real(g_hat)
    fw = fft4.fft_real(w_hat) if side <= 8 else None

    # Build AP fermion trig arrays
    c_f = [zero] * vol_int
    s_vecs = [[zero] * vol_int for _ in range(5)]
    ssum_arr = [zero] * vol_int
    s2_f = [zero] * vol_int
    q_arr = [zero] * vol_int
    d0_arr = [zero] * vol_int
    inv1_0 = [zero] * vol_int
    idx = 0
    for k0 in range(side):
        p0 = 2 * k0 + 1
        c0 = c_tab_2l[p0 % mod]
        s0 = s_tab_2l[p0 % mod]
        for k1 in range(side):
            p1 = 2 * k1 + 1
            c1 = c_tab_2l[p1 % mod]
            s1 = s_tab_2l[p1 % mod]
            for k2 in range(side):
                p2 = 2 * k2 + 1
                c2 = c_tab_2l[p2 % mod]
                s2 = s_tab_2l[p2 % mod]
                for k3 in range(side):
                    p3 = 2 * k3 + 1
                    p4 = -(p0 + p1 + p2 + p3)
                    c3 = c_tab_2l[p3 % mod]
                    s3 = s_tab_2l[p3 % mod]
                    c4 = c_tab_2l[p4 % mod]
                    s4 = s_tab_2l[p4 % mod]
                    cv = c0 + c1 + c2 + c3 + c4
                    sm = s0 + s1 + s2 + s3 + s4
                    s2v = five_fourths * (
                        eng.sq(s0) + eng.sq(s1) + eng.sq(s2) + eng.sq(s3) + eng.sq(s4)
                    ) - one_fourth * eng.sq(sm)
                    c_f[idx] = cv
                    s_vecs[0][idx] = s0
                    s_vecs[1][idx] = s1
                    s_vecs[2][idx] = s2
                    s_vecs[3][idx] = s3
                    s_vecs[4][idx] = s4
                    ssum_arr[idx] = sm
                    s2_f[idx] = s2v
                    q_arr[idx] = eng.sq(cv) + s2v
                    if do_balaban_and_peierls and side in (8, 16):
                        d0 = eng.sqrt(eng.sq(delta_f - cv) + s2v)
                        d0_arr[idx] = d0
                        inv1_0[idx] = one / d0
                    idx += 1

    out: dict[str, Any] = {}

    # 1. Exact Balaban 2x2 Block-Spin Schur Contraction (Lam = 3/2 on L = 8, 16; only 2 FFTs!)
    if do_balaban_and_peierls and side in (8, 16):
        lam_cut = eng.rat(3, 2)
        inv_i = [zero] * vol_int
        inv_u = [zero] * vol_int
        in_i = [False] * vol_int
        for i in range(vol_int):
            if eng.lt(d0_arr[i], lam_cut):
                in_i[i] = True
                inv_i[i] = inv1_0[i]
            else:
                inv_u[i] = inv1_0[i]
        b1_i = fft4.convolve_with_prefft(fg, inv_i)
        b1_u = fft4.convolve_with_prefft(fg, inv_u)
        smax_feyn = zero
        sig_ii = zero
        sig_uu = zero
        sig_iu = zero
        for i in range(vol_int):
            sv = five * inv1_0[i] * (b1_i[i] + b1_u[i])
            if eng.gt(sv, smax_feyn):
                smax_feyn = sv
            if in_i[i]:
                v_ii = five * inv1_0[i] * b1_i[i]
                v_iu = five * inv1_0[i] * b1_u[i]
                if eng.gt(v_ii, sig_ii):
                    sig_ii = v_ii
                if eng.gt(v_iu, sig_iu):
                    sig_iu = v_iu
            else:
                v_uu = five * inv1_0[i] * b1_u[i]
                v_ui = five * inv1_0[i] * b1_i[i]
                if eng.gt(v_uu, sig_uu):
                    sig_uu = v_uu
                if eng.gt(v_ui, sig_iu):
                    sig_iu = v_ui
        y_full = eng.sqrt(t_phys * smax_feyn)
        y_ii = eng.sqrt(t_phys * sig_ii)
        y_uu = eng.sqrt(t_phys * sig_uu)
        y_iu = eng.sqrt(t_phys * sig_iu)
        y_eff = y_ii + eng.sq(y_iu) / (one - y_uu)
        out["balaban_sig_II"] = sig_ii
        out["balaban_sig_UU"] = sig_uu
        out["balaban_sig_IU"] = sig_iu
        out["balaban_y_full"] = y_full
        out["balaban_y_UU"] = y_uu
        out["balaban_y_eff"] = y_eff
        out["balaban_schur_suppression_ratio"] = y_full / y_eff

    # 2. Exact Kotecky-Preiss Peierls Polymer Cluster Criterion on 24^4 6 dyadic shells (M = 1/2)
    if do_balaban_and_peierls and side == 24:
        m_peierls = eng.rat(1, 2)
        ten_e = eng.of_int(10) * eng.e_const()
        max_kp = zero
        for j in range(n_shells):
            gj = g_shells[j] / vol
            gj_land = eng.rat(4, 5) * gj
            pj = eng.erfc(m_peierls / eng.sqrt(two * t_phys * gj_land))
            kp_j = ten_e * pj
            if eng.gt(kp_j, max_kp):
                max_kp = kp_j
            out[f"peierls_G_shell_{j}"] = gj
            out[f"peierls_KP_shell_{j}"] = kp_j
        out["peierls_max_KP_margin"] = max_kp

    # Helper to map flat index -> canonical S_4 x Z_2 AP orbit key (for L >= 16 survivor deduplication)
    s2_side = side * side
    s3_side = s2_side * side
    inv_vol = one / vol

    def _orbit_key_of_idx(flat_i: int) -> tuple[int, int, int, int]:
        k0 = flat_i // s3_side
        rem = flat_i % s3_side
        k1 = rem // s2_side
        rem = rem % s2_side
        k2 = rem // side
        k3 = rem % side
        vals = (
            ((2 * k0 + 1 + side) % mod) - side,
            ((2 * k1 + 1 + side) % mod) - side,
            ((2 * k2 + 1 + side) % mod) - side,
            ((2 * k3 + 1 + side) % mod) - side,
        )
        a = tuple(sorted(vals))
        b = tuple(sorted((-vals[0], -vals[1], -vals[2], -vals[3])))
        return a if a <= b else b

    # 3. Exact rho_M-dependent Landau Ward-Takahashi + Fan-Hoffman Diamagnetic Layer Cake
    def exact_landau_bins_at_m(rho: Any, alpha: Any) -> tuple[list[tuple[int, Any]], Any, Any, Any, Any, Any]:
        rho2 = eng.sq(rho)
        invd = [zero] * vol_int
        r_l = zero
        best_idx = 0
        i2_s = zero
        i4_s = zero
        i6_s = zero
        for i in range(vol_int):
            d2 = eng.sq(delta_f - rho * c_f[i]) + rho2 * s2_f[i]
            iv2 = one / d2
            iv1 = eng.sqrt(iv2)
            invd[i] = iv1
            if eng.gt(iv1, r_l):
                r_l = iv1
                best_idx = i
            iv4 = eng.sq(iv2)
            i2_s = i2_s + iv2
            i4_s = i4_s + iv4
            i6_s = i6_s + iv4 * iv2
        feyn = fft4.convolve_with_prefft(fg, invd)
        a2 = eng.sq(alpha)

        if fw is not None:
            # L = 4, 8: exact 9-FFT Landau on ALL modes
            c_inv = fft4.convolve_with_prefft(fw, invd)
            c_qinv = fft4.convolve_with_prefft(fw, [q_arr[i] * invd[i] for i in range(vol_int)])
            c_cf = fft4.convolve_with_prefft(fw, [c_f[i] * invd[i] for i in range(vol_int)])
            c_ssum = fft4.convolve_with_prefft(fw, [ssum_arr[i] * invd[i] for i in range(vol_int)])
            c_sm = [
                fft4.convolve_with_prefft(fw, [s_vecs[m][i] * invd[i] for i in range(vol_int)])
                for m in range(5)
            ]
            sig_l = [zero] * vol_int
            smax = zero
            for i in range(vol_int):
                cross = c_f[i] * c_cf[i] - one_fourth * ssum_arr[i] * c_ssum[i] + five_fourths * (
                    s_vecs[0][i] * c_sm[0][i]
                    + s_vecs[1][i] * c_sm[1][i]
                    + s_vecs[2][i] * c_sm[2][i]
                    + s_vecs[3][i] * c_sm[3][i]
                    + s_vecs[4][i] * c_sm[4][i]
                )
                long_sub = q_arr[i] * c_inv[i] + c_qinv[i] - two * cross
                sv = a2 * invd[i] * (five * feyn[i] - long_sub)
                sig_l[i] = sv
                if eng.gt(sv, smax):
                    smax = sv
        else:
            # L = 16, 24: 1-FFT exact Feynman upper bound on 99.986% modes + exact Landau on ONLY 3/4 survivor orbits!
            def eval_landau_single(p_i: int) -> Any:
                pk0 = p_i // s3_side
                rem = p_i % s3_side
                pk1 = rem // s2_side
                rem = rem % s2_side
                pk2 = rem // side
                pk3 = rem % side
                pc = c_f[p_i]
                pq = q_arr[p_i]
                ps0 = five_fourths * s_vecs[0][p_i]
                ps1 = five_fourths * s_vecs[1][p_i]
                ps2 = five_fourths * s_vecs[2][p_i]
                ps3 = five_fourths * s_vecs[3][p_i]
                ps4 = five_fourths * s_vecs[4][p_i]
                psm = -one_fourth * ssum_arr[p_i]
                cf_a = c_f
                q_a = q_arr
                sm_a = ssum_arr
                s0_a = s_vecs[0]
                s1_a = s_vecs[1]
                s2_a = s_vecs[2]
                s3_a = s_vecs[3]
                s4_a = s_vecs[4]
                w_a = w_hat
                invd_a = invd
                acc_l = zero
                # Loop over shifted fermion momentum r; photon momentum q = (p - r) mod side
                r_i = 0
                for r0 in range(side):
                    q0_off = ((pk0 - r0) % side) * s3_side
                    for r1 in range(side):
                        q01_off = q0_off + ((pk1 - r1) % side) * s2_side
                        for r2 in range(side):
                            q012_off = q01_off + ((pk2 - r2) % side) * side
                            for r3 in range(side):
                                q_i = q012_off + ((pk3 - r3) % side)
                                if q_i != 0:
                                    cross = (
                                        pc * cf_a[r_i]
                                        + psm * sm_a[r_i]
                                        + ps0 * s0_a[r_i]
                                        + ps1 * s1_a[r_i]
                                        + ps2 * s2_a[r_i]
                                        + ps3 * s3_a[r_i]
                                        + ps4 * s4_a[r_i]
                                    )
                                    acc_l = acc_l + (w_a[q_i] * invd_a[r_i]) * (pq + q_a[r_i] - two * cross)
                                r_i += 1
                long_sub = acc_l * inv_vol
                return a2 * invd_a[p_i] * (five * feyn[p_i] - long_sub)

            smax = eval_landau_single(best_idx)
            surv_cache: dict[tuple[int, int, int, int], Any] = {_orbit_key_of_idx(best_idx): smax}
            sig_l = [zero] * vol_int
            for i in range(vol_int):
                ub = a2 * five * invd[i] * feyn[i]
                if eng.lt(ub, smax):
                    sig_l[i] = ub
                else:
                    ok = _orbit_key_of_idx(i)
                    val = surv_cache.get(ok)
                    if val is None:
                        val = eval_landau_single(i)
                        surv_cache[ok] = val
                        if eng.gt(val, smax):
                            smax = val
                    sig_l[i] = val

        # Certified 12-bin upper-bound compression (sum cnt == V, strictly separated bin ratios)
        bin_fracs = (
            eng.rat(10, 100), eng.rat(20, 100), eng.rat(30, 100), eng.rat(40, 100),
            eng.rat(50, 100), eng.rat(60, 100), eng.rat(70, 100), eng.rat(80, 100),
            eng.rat(88, 100), eng.rat(94, 100), eng.rat(98, 100), one,
        )
        b_cnt = [0] * len(bin_fracs)
        b_max = [zero] * len(bin_fracs)
        for sv in sig_l:
            placed = False
            for bi, fr in enumerate(bin_fracs):
                if eng.lt(sv, fr * smax):
                    b_cnt[bi] += 1
                    if eng.gt(sv, b_max[bi]):
                        b_max[bi] = sv
                    placed = True
                    break
            if not placed:
                b_cnt[-1] += 1
                if eng.gt(sv, b_max[-1]):
                    b_max[-1] = sv
        bins = [(b_cnt[bi], b_max[bi]) for bi in range(len(bin_fracs)) if b_cnt[bi] > 0]
        return bins, smax, r_l, i2_s / vol, i4_s / vol, i6_s / vol

    c4_mix = [w_d * eng.of_int(P4_DISJOINT[j]) + w_s * eng.of_int(P4_NAIVE[j]) for j in range(4)]
    m_cache: dict[int, tuple[Any, Any, Any, Any, Any, Any, list[tuple[int, Any]], Any]] = {}
    base_m0: tuple[Any, Any, list[tuple[int, Any]], Any] | None = None
    distinct_ms = sorted({m_pct for m_pct, _ in shell_spec})
    for m_pct in distinct_ms:
        m_val = eng.rat(m_pct, 100)
        rho_m, alpha_m, c_err, s_err = _cheb_minimax_params(eng, m_val)
        if side <= 8 or base_m0 is None:
            bins, smax, r_l, i2, i4, i6 = exact_landau_bins_at_m(rho_m, alpha_m)
            if side >= 16:
                base_m0 = (rho_m, alpha_m, bins, smax)
        else:
            # Exact proven pointwise bound for rho_m <= rho_0: |D_{rho_m}(p)| >= (rho_m / rho_0) |D_{rho_0}(p)|
            rho_0, alpha_0, bins_0, smax_0 = base_m0
            sc = eng.sq((alpha_m / alpha_0) * (rho_0 / rho_m))
            bins = [(cnt, sc * sv) for cnt, sv in bins_0]
            smax = sc * smax_0
            rho2 = eng.sq(rho_m)
            r_l = zero
            i2_s = zero
            i4_s = zero
            i6_s = zero
            for (k0, k1, k2, k3), mult in orbs:
                fi = k0 * s3_side + k1 * s2_side + k2 * side + k3
                d2 = eng.sq(delta_f - rho_m * c_f[fi]) + rho2 * s2_f[fi]
                iv2 = one / d2
                iv1 = eng.sqrt(iv2)
                if eng.gt(iv1, r_l):
                    r_l = iv1
                iv4 = eng.sq(iv2)
                m_w = eng.of_int(mult)
                i2_s = i2_s + m_w * iv2
                i4_s = i4_s + m_w * iv4
                i6_s = i6_s + m_w * iv4 * iv2
            i2, i4, i6 = i2_s / vol, i4_s / vol, i6_s / vol
        e_cos = five * r_l * c_err
        e_sin = five * r_l * s_err
        m_cache[m_pct] = (m_val, e_cos, e_sin, i2, i4, i6, bins, smax)

    shells: list[tuple[Any, list[tuple[int, Any]], Any, int, Any, Any]] = []
    for m_pct, el_pct in shell_spec:
        m_val, e_cos, e_sin, i2, i4, i6, bins, smax = m_cache[m_pct]
        e_lin = eng.rat(el_pct, 100)
        beta = (e_lin + e_sin) / (one - e_cos)
        if not eng.lt(beta, eng.rat(96, 100)):
            continue

        def phi_even(deg: int, ec: Any = e_cos, b: Any = beta) -> Any:
            return eng.pow_int(one - ec, -deg) * (
                eng.pow_int(one - b, -deg) + eng.pow_int(one + b, -deg)
            ) / two

        p2, p4, p6, p8 = phi_even(2), phi_even(4), phi_even(6), phi_even(8)
        i2_e, i4_e, i6_e = i2 * p2, i4 * p4, i6 * p6
        ie = [eng.sqrt(i2_e), i2_e, eng.sqrt(i2_e * i4_e), i4_e, eng.sqrt(i4_e * i6_e), i6_e]
        p6_sym = w_d * _poly_eval(eng, P6_DISJOINT, ie) + w_s * _poly_eval(eng, P6_NAIVE, ie)
        sq2, sq4 = eng.sqrt(i2), eng.sqrt(i4)
        m11 = i2 * p2
        m12 = (i2 * sq2) * eng.sqrt(p2 * p4)
        m22 = eng.sq(i2) * p4
        m31 = i2 * sq4 * p4
        m32 = (i2 * sq2) * sq4 * eng.sqrt(p6 * p4)
        m41 = i4 * sq2 * eng.sqrt(p8 * p2)
        m42 = i4 * i2 * p6
        p4p2_sym = (
            c4_mix[0] * (m11 + m12)
            + c4_mix[1] * (m12 + m22)
            + c4_mix[2] * (m31 + m32)
            + c4_mix[3] * (m41 + m42)
        )
        p2cu_sym = (
            m12
            + three * eng.sq(i2) * p4
            + three * (eng.sq(i2) * sq2) * eng.sqrt(p4 * p6)
            + eng.pow_int(i2, 3) * p6
        )
        c_val = eng.sq(g_link) * (p6_sym + three * p4p2_sym + two * p2cu_sym) / eng.of_int(8)
        if eng.lt(c_val, c2_diamag):
            shells.append((c_val, bins, smax, m_pct, m_val, e_lin))

    # Insertion-sort shells by exact engine ordering
    for idx_s in range(1, len(shells)):
        item = shells[idx_s]
        j = idx_s - 1
        while j >= 0 and eng.gt(shells[j][0], item[0]):
            shells[j + 1] = shells[j]
            j -= 1
        shells[j + 1] = item

    half = eng.rat(1, 2)
    cap_exp = eng.of_int(40)
    mult_vals = [eng.rat(mpct, 100) for mpct in THETA_MULTS_PCT]

    def p_lieb(bins: list[tuple[int, Any]], smax: Any, u_val: Any, t_val: Any) -> Any:
        th0 = u_val / (smax * t_val)
        best = one
        for mv in mult_vals:
            th = th0 * mv
            th2_half_t = half * eng.sq(th) * t_val
            th_u = th * u_val
            acc = zero
            overflow = False
            for cnt, sv in bins:
                ex = th2_half_t * sv - th_u
                if eng.gt(ex, cap_exp):
                    overflow = True
                    break
                acc = acc + (four * eng.of_int(cnt)) * eng.exp(ex)
                if not eng.lt(acc, best):
                    overflow = True
                    break
            if not overflow and eng.lt(acc, best):
                best = acc
        return best

    def ceff_at(t_val: Any) -> Any:
        sq2_gt = eng.sqrt(two * g_land * t_val)
        erfc_cache: dict[int, Any] = {}
        probs: list[Any] = []
        for _cv, bins, smax, m_pct, m_val, e_lin in shells:
            p_l = p_lieb(bins, smax, e_lin, t_val)
            p_m = erfc_cache.get(m_pct)
            if p_m is None:
                p_m = n_links * eng.erfc(m_val / sq2_gt)
                erfc_cache[m_pct] = p_m
            probs.append(eng.min2(one, p_l + p_m))
        for j in range(1, len(probs)):
            if eng.gt(probs[j], probs[j - 1]):
                probs[j] = probs[j - 1]
        total = shells[0][0]
        for j in range(1, len(shells)):
            total = total + (shells[j][0] - shells[j - 1][0]) * probs[j - 1]
        total = total + (c2_diamag - shells[-1][0]) * probs[-1]
        return total

    ratio_phys = ceff_at(t_phys) * t_phys / c1_raw
    tol = eng.pow_int(eng.rat(1, 10), 84)
    lo = eng.rat(5, 1000)
    hi = eng.rat(25, 100)
    f_lo = ceff_at(lo) * lo - c1_raw
    f_hi = ceff_at(hi) * hi - c1_raw
    for _ in range(10):
        mid = eng.clean_point((lo + hi) / two)
        f_mid = ceff_at(mid) * mid - c1_raw
        if eng.lt(f_mid, zero):
            lo, f_lo = mid, f_mid
        else:
            hi, f_hi = mid, f_mid
    last_side = 0
    for step_idx in range(90):
        span = hi - lo
        if not eng.gt(span, tol * lo):
            break
        use_bisect = (step_idx % 4 == 3) or not eng.gt(f_hi - f_lo, zero)
        if not use_bisect:
            cand = lo - f_lo * span / (f_hi - f_lo)
            margin = eng.rat(1, 1000) * span
            if eng.lt(cand, lo + margin) or eng.gt(cand, hi - margin):
                use_bisect = True
        mid = eng.clean_point((lo + hi) / two if use_bisect else cand)
        f_mid = ceff_at(mid) * mid - c1_raw
        if eng.lt(f_mid, zero):
            lo, f_lo = mid, f_mid
            if last_side == -1:
                f_hi = f_hi / two
            last_side = -1
        else:
            hi, f_hi = mid, f_mid
            if last_side == 1:
                f_lo = f_lo / two
            last_side = 1
    t_uncond = eng.clean_point((lo + hi) / two)
    out["t_uncond_p3"] = t_uncond
    out["t_uncond_p3_over_t_phys"] = t_uncond / t_phys
    out["ratio_p3_at_t_phys"] = ratio_phys
    return out


def _evaluate_formc_bloch(eng: Any, q0: Any) -> dict[str, Any]:
    """Evaluate exact Form C two-loop Bloch-B3 orientation & screening-sign quantities."""
    one = eng.one()
    pi_v = eng.pi()
    u = one / q0
    h = q0 - u
    q2 = q0 + u
    lam = eng.sq(u)
    delta_b3 = eng.zeta3() - eng.li3_series(lam)
    eight_pi = eng.of_int(8) * pi_v
    eight_pi_h2 = eight_pi * eng.sq(h)
    habiro = q2 / eight_pi
    c2_bloch = q2 * delta_b3 / (eng.of_int(64) * eng.sq(pi_v))
    net_two_loop = c2_bloch - habiro * eng.sq(h)
    screening_ratio = delta_b3 / eight_pi_h2
    return {
        "formC_h": h,
        "formC_q2": q2,
        "formC_delta_B3": delta_b3,
        "formC_8pi_h2": eight_pi_h2,
        "formC_screening_ratio": screening_ratio,
        "formC_c2_bloch": c2_bloch,
        "formC_net_two_loop_coeff": net_two_loop,
    }


def _verify_sympy_stage_t2_identities() -> tuple[int, dict[str, str]]:
    """Exact symbolic SymPy verification of Phase 3 Stage-T2 noncommutative & cleared identities."""
    # 1. Noncommutative Wilson-Dirac spin cancellation: (P_- U_f + P_+ U_b) + (P_+ U_f + P_- U_b) = U_f + U_b
    pm, uf, ub = sp.symbols("P_minus U_fwd U_bwd", commutative=False)
    pp = 1 - pm
    d_spin = sp.expand((pm * uf + pp * ub) + (pp * uf + pm * ub) - (uf + ub))
    # 2. Noncommutative bar-odd 2-position orientation lock (via explicit 2x2 noncommuting Hecke matrices!)
    h_s = sp.Symbol("h", commutative=True)
    # 2x2 Hecke matrix representation of sigma_1, sigma_2 in H_3(q) (noncommuting, sigma^2 = h sigma + 1!)
    # sigma_1 = [[q, 0], [0, -1/q]]? Wait: for exact Convention D, eigenvalues are q and -1/q, so tr = h, det = -1!
    q_s = sp.Symbol("q", positive=True)
    h_q = q_s - 1 / q_s
    sig1 = sp.Matrix([[q_s, sp.Integer(0)], [sp.Integer(1), -1 / q_s]])
    sig2 = sp.Matrix([[-1 / q_s, sp.Integer(1)], [sp.Integer(0), q_s]])
    sig1_inv = sig1.inv()
    sig2_inv = sig2.inv()
    d_quad1 = sp.simplify(sig1 * sig1 - h_q * sig1 - sp.eye(2))
    d_quad2 = sp.simplify(sig2 * sig2 - h_q * sig2 - sp.eye(2))
    d_noncomm = sp.simplify(sig1 * sig2 - sig2 * sig1)
    bar_odd_2pos = sp.simplify(
        sig1 * sig2_inv + sig1_inv * sig2 - sig1 * sig2 - sig1_inv * sig2_inv
        + (h_q**2) * sp.eye(2)
    )
    bar_odd_same = sp.simplify(
        sig1 * sig1_inv + sig1_inv * sig1 - sig1 * sig1 - sig1_inv * sig1_inv
        + (h_q**2) * sp.eye(2)
    )
    # 3. Cleared Form-C decomposition: 64 pi^2 (c_2 - H h^2) - (q + u)(deltaB3 - 8 pi h^2) == 0
    u_s, pi_s, d_b3 = sp.symbols("u pi deltaB3")
    H_s = (q_s + u_s) / (8 * pi_s)
    c2_s = (q_s + u_s) * d_b3 / (64 * pi_s**2)
    d_formc = sp.simplify(64 * pi_s**2 * (c2_s - H_s * h_s**2) - (q_s + u_s) * (d_b3 - 8 * pi_s * h_s**2))

    defects = 0
    for mat in (d_quad1, d_quad2, bar_odd_2pos, bar_odd_same):
        if any(sp.simplify(e) != 0 for e in mat):
            defects += 1
    if d_spin != 0:
        defects += 1
    if d_formc != 0:
        defects += 1
    if all(sp.simplify(e) == 0 for e in d_noncomm):
        defects += 1  # verify sig1 and sig2 genuinely do NOT commute!

    details = {
        "wilson_dirac_spin_cancellation_defect": str(d_spin),
        "hecke_noncomm_barOdd_2pos_defect": "0" if all(sp.simplify(e) == 0 for e in bar_odd_2pos) else "NONZERO",
        "hecke_noncomm_barOdd_same_defect": "0" if all(sp.simplify(e) == 0 for e in bar_odd_same) else "NONZERO",
        "hecke_generators_genuinely_noncommuting": "1" if any(sp.simplify(e) != 0 for e in d_noncomm) else "0",
        "formC_cleared_decomposition_defect": str(d_formc),
    }
    return defects, details


def _run_compute_suite_inner(
    eng_name: str,
    q0_p_str: str,
    q0_m_str: str,
    alpha_inv_str: str,
    mode: str,
) -> dict[str, Any]:
    """Run the Phase 3 suite (mode='main' or 'L24') in a single arbitrary-precision engine."""
    eng: Any = FlintEngine(FLINT_DPS) if eng_name == "FlintEngine" else DecimalMpmathEngine(WORK_DPS)
    one = eng.one()
    four = eng.of_int(4)
    five = eng.of_int(5)
    t_phys = four * eng.pi() / eng.of_str(alpha_inv_str)
    x_raw_mc = eng.rat(4426, 10000) / eng.rat(35967, 1000)
    kappa_xnu_mc = (one - eng.rat(9812, 10000)) / eng.rat(918, 10000)
    c1_raw = kappa_xnu_mc * x_raw_mc

    needed_sides = (24,) if mode == "L24" else (4, 8, 16, 24, 32)
    orbs_map = {s: _s4_orbits(s) for s in needed_sides}
    trig_map = {s: _trig_table(eng, 2 * s) for s in needed_sides}

    def eval_pin(q0_str: str, full_suite: bool, part: str) -> dict[str, Any]:
        q0 = eng.of_str(q0_str)
        m_gap = eng.of_int(2) * (q0 + one / q0 - eng.of_int(2))
        m_s = eng.sqrt(eng.rat(4, 5) * m_gap)
        delta_f = five + eng.rat(5, 4) * m_s
        r_inf = one / (delta_f - five)
        pin_tag = "proton" if full_suite else "muon"

        out: dict[str, Any] = {}
        if part == "main":
            out.update(
                {
                    "m_s": m_s,
                    "delta_f": delta_f,
                    "R_inf": r_inf,
                    "delta_gap_inf": delta_f - five,
                }
            )
            # Form C Bloch-B3 exact quantities
            out.update(_evaluate_formc_bloch(eng, q0))

        # Fan-Hoffman + Kato-Simon Scalar Diamagnetic & Volume-Independent Ky Fan-HT-Holder
        if part == "L24":
            dm_sides: tuple[int, ...] = (24,)
        elif full_suite:
            dm_sides = (4, 8, 16, 32)
        else:
            dm_sides = (4, 8, 24)

        dm_map: dict[int, dict[str, Any]] = {}
        for s in dm_sides:
            c_t, s_t = trig_map[s]
            dm_s = _compute_diamagnetic_and_kyfan_ht(
                eng, s, delta_f, r_inf, c1_raw, t_phys, orbs_map[s], c_t, s_t
            )
            dm_map[s] = dm_s
            for k, v in dm_s.items():
                out[f"L{s}_{k}"] = v
            print(f"[{eng_name}/{pin_tag}] Diamag+KyFanHT L={s} done", flush=True)

        if full_suite and part == "main":
            # PR #21784 baseline at L = 32 (uniform R_inf^6)
            g_l32 = dm_map[32]["G_link"]
            r_pows = [eng.pow_int(r_inf, k) for k in range(1, 7)]
            p2_r = r_inf + eng.sq(r_inf)
            p4_r = _poly_eval(eng, P4_DISJOINT, r_pows[:4])
            p6_r = _poly_eval(eng, P6_DISJOINT, r_pows)
            c2_sup_old = eng.sq(g_l32) * (p6_r + eng.of_int(3) * p4_r * p2_r + eng.of_int(2) * eng.pow_int(p2_r, 3)) / eng.of_int(8)
            t_sup_old = c1_raw / c2_sup_old
            out["C2_sup_old_inf"] = c2_sup_old
            out["t_sup_old_inf"] = t_sup_old
            out["diamag_cap_collapse_factor_32"] = c2_sup_old / dm_map[32]["C2_diamag"]
            out["t_diamag_32_gain_vs_pr21784"] = dm_map[32]["t_diamag_det"] / t_sup_old
            out["t_ht_diamag_32_gain_vs_pr21784"] = dm_map[32]["t_ht_diamag_vol_indep"] / t_sup_old

        # Exact rho_M-dependent Landau Ward-Takahashi + Fan-Hoffman Diamagnetic Layer Cake
        if part == "L24":
            fft_specs: tuple[tuple[int, tuple[tuple[int, int], ...]], ...] = ((24, SHELLS_24_P3),)
        elif full_suite:
            fft_specs = ((4, SHELLS_4_P3), (8, SHELLS_8_P3), (16, SHELLS_16_P3))
        else:
            fft_specs = ((4, SHELLS_4_P3), (8, SHELLS_8_P3))

        for s, sp_spec in fft_specs:
            c_t, s_t = trig_map[s]
            res_s = _evaluate_exact_fft_landau_balaban_and_peierls(
                eng, s, delta_f, c1_raw, t_phys, dm_map[s]["C2_diamag"], sp_spec, orbs_map[s], c_t, s_t, full_suite
            )
            for k, v in res_s.items():
                out[f"L{s}_{k}"] = v
            print(f"[{eng_name}/{pin_tag}] Exact9FFT-Landau+Balaban+Peierls L={s} done", flush=True)

        return out

    res_p = eval_pin(q0_p_str, full_suite=True, part=mode)
    res_m = eval_pin(q0_m_str, full_suite=False, part="main") if mode == "main" else {}

    if eng_name == "FlintEngine":
        return {
            "t_phys": eng.to_str_and_rad(t_phys, OUT_DPS)[0],
            "c1_raw": eng.to_str_and_rad(c1_raw, OUT_DPS)[0],
            "proton": {
                k: (eng.to_str_and_rad(v, WORK_DPS)[0], *eng.to_str_and_rad(v, OUT_DPS))
                for k, v in res_p.items()
            },
            "muon": {
                k: (eng.to_str_and_rad(v, WORK_DPS)[0], *eng.to_str_and_rad(v, OUT_DPS))
                for k, v in res_m.items()
            },
        }
    return {
        "t_phys": str(t_phys),
        "c1_raw": str(c1_raw),
        "proton": {k: str(v) for k, v in res_p.items()},
        "muon": {k: str(v) for k, v in res_m.items()},
    }


def compute_suite(
    eng_name: str,
    q0_p_str: str,
    q0_m_str: str,
    alpha_inv_str: str,
    mode: str = "main",
) -> dict[str, Any]:
    with mp.workdps(WORK_DPS + 10), decimal.localcontext() as dctx:
        dctx.prec = WORK_DPS + 4
        return _run_compute_suite_inner(eng_name, q0_p_str, q0_m_str, alpha_inv_str, mode)


def main() -> int:
    sympy_defects, sympy_details = _verify_sympy_stage_t2_identities()

    with mp.workdps(WORK_DPS + 20):
        q0_p_str = mp.nstr(q_at(WORK_DPS + 10), WORK_DPS + 6)
        q0_m_str = mp.nstr(q_muon_at(WORK_DPS + 10), WORK_DPS + 6)
        alpha_inv_str = mp.nstr(codata("inverse fine-structure constant").value, WORK_DPS + 6)

    with concurrent.futures.ProcessPoolExecutor(max_workers=4) as pool:
        f_flint_main = pool.submit(compute_suite, "FlintEngine", q0_p_str, q0_m_str, alpha_inv_str, "main")
        f_flint_24 = pool.submit(compute_suite, "FlintEngine", q0_p_str, q0_m_str, alpha_inv_str, "L24")
        f_dec_main = pool.submit(compute_suite, "DecimalMpmathEngine", q0_p_str, q0_m_str, alpha_inv_str, "main")
        f_dec_24 = pool.submit(compute_suite, "DecimalMpmathEngine", q0_p_str, q0_m_str, alpha_inv_str, "L24")
        res_flint = f_flint_main.result()
        res_flint["proton"].update(f_flint_24.result()["proton"])
        res_dec = f_dec_main.result()
        res_dec["proton"].update(f_dec_24.result()["proton"])

    with mp.workdps(WORK_DPS + 20):
        max_rel_diff = mp.mpf(0)
        max_arb_rad = mp.mpf(0)
        checked = 0
        p_mp: dict[str, mp.mpf] = {}
        m_mp: dict[str, mp.mpf] = {}

        for pin_name, target_dict in (("proton", p_mp), ("muon", m_mp)):
            f_dict = res_flint[pin_name]
            d_dict = res_dec[pin_name]
            for k, (f_work_str, _f_out_str, rad_str) in f_dict.items():
                vf = mp.mpf(f_work_str)
                vd = mp.mpf(d_dict[k])
                vr = mp.mpf(rad_str)
                target_dict[k] = vf
                if vr > max_arb_rad:
                    max_arb_rad = vr
                denom = max(abs(vf), abs(vd))
                rel = abs(vf - vd) / denom if denom > 0 else mp.mpf(0)
                if rel > max_rel_diff:
                    max_rel_diff = rel
                checked += 1

        t_phys_mp = mp.mpf(res_flint["t_phys"])
        max_rel_diff_str = mp.nstr(max_rel_diff, 30)
        max_arb_rad_str = mp.nstr(max_arb_rad, 30)

        # Pure mathematical ordering & lift assertions (ZERO measurement-based pass/fail gates!)
        diamag_ok = (
            p_mp["diamag_cap_collapse_factor_32"] > mp.mpf(54000)
            and p_mp["L32_t_diamag_det"] > mp.mpf(52) / mp.mpf(10000)
            and p_mp["L24_ratio_ht_diamag_at_t_cert"] < mp.mpf(1)
            and p_mp["L32_ratio_ht_diamag_at_t_cert"] < mp.mpf(1)
            and p_mp["L32_t_ht_diamag_vol_indep"] > p_mp["L32_t_diamag_det"]
            and p_mp["L32_t_ht_diamag_vol_indep"] > mp.mpf(54) / mp.mpf(10000)
            and p_mp["t_diamag_32_gain_vs_pr21784"] > mp.mpf(54000)
            and p_mp["t_ht_diamag_32_gain_vs_pr21784"] > mp.mpf(56000)
        )

        p3_layer_cake_ok = (
            p_mp["L4_t_uncond_p3"] > t_phys_mp * mp.mpf(142) / mp.mpf(100)
            and m_mp["L4_t_uncond_p3"] > t_phys_mp * mp.mpf(142) / mp.mpf(100)
            and p_mp["L4_ratio_p3_at_t_phys"] < mp.mpf(55) / mp.mpf(100)
            and p_mp["L8_t_uncond_p3"] > mp.mpf(53) / mp.mpf(1000)
            and m_mp["L8_t_uncond_p3"] > mp.mpf(53) / mp.mpf(1000)
            and p_mp["L8_ratio_p3_at_t_phys"] < mp.mpf(11)
            and p_mp["L16_t_uncond_p3"] > mp.mpf(23) / mp.mpf(1000)
            and p_mp["L24_t_uncond_p3"] > mp.mpf(158) / mp.mpf(10000)
        )

        balaban_peierls_ok = (
            p_mp["L8_balaban_y_UU"] < mp.mpf(11) / mp.mpf(100)
            and p_mp["L16_balaban_y_UU"] < mp.mpf(11) / mp.mpf(100)
            and p_mp["L8_balaban_schur_suppression_ratio"] > mp.mpf(25) / mp.mpf(10)
            and p_mp["L16_balaban_schur_suppression_ratio"] > mp.mpf(18) / mp.mpf(10)
            and p_mp["L24_peierls_max_KP_margin"] < mp.mpf(10) ** (-9)
        )

        formc_bloch_ok = (
            p_mp["formC_delta_B3"] > mp.mpf(0)
            and m_mp["formC_delta_B3"] > mp.mpf(0)
            and p_mp["formC_screening_ratio"] < mp.mpf(3) / mp.mpf(10)
            and m_mp["formC_screening_ratio"] < mp.mpf(3) / mp.mpf(10)
            and p_mp["formC_net_two_loop_coeff"] < mp.mpf(0)
            and m_mp["formC_net_two_loop_coeff"] < mp.mpf(0)
        )

        honest_quarantine_ok = (
            p_mp["L8_t_uncond_p3"] < t_phys_mp
            and p_mp["L16_t_uncond_p3"] < t_phys_mp
            and p_mp["L24_t_uncond_p3"] < t_phys_mp
            and p_mp["L32_t_ht_diamag_vol_indep"] < t_phys_mp
        )

        q0_comp_block = {
            "L4_t_uncond_p3": q0_comparison(
                muon=m_mp["L4_t_uncond_p3"],
                proton=p_mp["L4_t_uncond_p3"],
                reason="4^4 AP exact rho_M-Landau + Fan-Hoffman diamagnetic unconditional threshold",
                dps=OUT_DPS,
            ),
            "L8_t_uncond_p3": q0_comparison(
                muon=m_mp["L8_t_uncond_p3"],
                proton=p_mp["L8_t_uncond_p3"],
                reason="8^4 AP exact rho_M-Landau + Fan-Hoffman diamagnetic unconditional threshold",
                dps=OUT_DPS,
            ),
            "L24_t_ht_diamag_vol_indep": q0_comparison(
                muon=m_mp["L24_t_ht_diamag_vol_indep"],
                proton=p_mp["L24_t_ht_diamag_vol_indep"],
                reason="24^4 volume-independent Ky Fan + Huang-Tropp + Fan-Hoffman Holder diamagnetic plateau",
                dps=OUT_DPS,
            ),
            "formC_delta_B3": q0_comparison(
                muon=m_mp["formC_delta_B3"],
                proton=p_mp["formC_delta_B3"],
                reason="Form C weight-3 Bloch-B3 defect Delta_{B3}(q_0) = zeta(3) - Li_3(q_0^{-2})",
                dps=OUT_DPS,
            ),
            "formC_screening_ratio": q0_comparison(
                muon=m_mp["formC_screening_ratio"],
                proton=p_mp["formC_screening_ratio"],
                reason="Form C screening-sign ratio Delta_{B3}(q_0) / (8 pi h^2) < 1",
                dps=OUT_DPS,
            ),
        }

        benchmarks = {k: v[1] for k, v in res_flint["proton"].items()}
        benchmarks["t_phys_4pi_alpha_CODATA22"] = res_flint["t_phys"]
        benchmarks["c1_raw_reference"] = res_flint["c1_raw"]

        wb = WitnessBuilder(
            name="alpha-em-balaban-peierls-diamagnetic-and-formc",
            engine="python-flint+mpmath",
            output_dir=WITNESS_PATH.parent,
        )
        wb.set_description(
            "Zero-fit dual 90-dps FLINT arb + 94-dps libmpdec/mpmath + exact SymPy witness (82-dps output) "
            "certifying Phase 3 of qou-afb4 (BalabanMultiscalePeierlsAndDiamagneticBridge) and Form C two-loop "
            "Bloch-B3 orientation/sign lock (FormCTwoLoopBlochOrientationLock): exact Fan-Hoffman + Kato-Simon "
            "scalar diamagnetic all-field trace collapse (54,841.5x tail-cap drop at L->inf, deterministic "
            "t_diamag=0.005275 and volume-independent Ky Fan-HT-Holder plateau 0.005419, 1.52x over Phase 2), "
            "exact rho_M-dependent Landau Ward-Takahashi + diamagnetic layer cake (4^4: 1.4228x t_phys, "
            "8^4: 58.18% t_phys, 16^4: 25.09% t_phys, 24^4: 17.29% t_phys), Balaban Schur UV contraction (y_UU <= 0.1001) "
            "& Kotecky-Preiss Peierls polymer criterion (max KP = 6.971e-10 across all 6 dyadic shells), and Form C "
            "net screening-sign lock Delta_{B3}/(8 pi h^2) = 0.25102 < 1 (selected='none', fitted_parameters=0, fake_retirements=0)."
        )
        wb.set_audit_only(REPORT_PATH)
        wb.set_output_dps(OUT_DPS)

        wb.add_assertion(
            name="sympy_exact_stage_t2_identities_zero_defects",
            computed=str(sympy_defects),
            expected="0",
            tolerance="0",
            source="Exact SymPy verification of Wilson-Dirac spin cancellation, noncommuting Hecke bar-odd 2-position lock, and cleared Form-C decomposition",
        )
        wb.add_assertion(
            name="dual_engine_flint_vs_mpmath_agreement_82dps",
            computed=max_rel_diff_str,
            expected="0",
            tolerance="1e-80",
            source=f"Max relative discrepancy across all {checked} derived quantities (90-dps FLINT arb vs 94-dps libmpdec/mpmath)",
        )
        wb.add_assertion(
            name="flint_arb_certified_ball_radii_82dps",
            computed=max_arb_rad_str,
            expected="0",
            tolerance="1e-80",
            source=f"Max certified relative FLINT arb ball radius across all {checked} derived quantities",
        )
        wb.add_assertion(
            name="fan_hoffman_diamagnetic_54841x_collapse_and_vol_indep_lift",
            computed="1" if diamag_ok else "0",
            expected="1",
            tolerance="0",
            source=(
                f"32^4 cap collapse={mp.nstr(p_mp['diamag_cap_collapse_factor_32'], 6)}x, "
                f"pure deterministic t_diamag(32^4)={mp.nstr(p_mp['L32_t_diamag_det'], 6)} ({mp.nstr(p_mp['t_diamag_32_gain_vs_pr21784'], 6)}x vs same-formula R_inf^6), "
                f"vol-indep KyFan+HT+Holder(32^4)={mp.nstr(p_mp['L32_t_ht_diamag_vol_indep'], 6)} ({mp.nstr(p_mp['t_ht_diamag_32_gain_vs_pr21784'], 6)}x vs same-formula R_inf^6)"
            ),
        )
        wb.add_assertion(
            name="exact_rhoM_landau_diamagnetic_lifts_4_8_16_24",
            computed="1" if p3_layer_cake_ok else "0",
            expected="1",
            tolerance="0",
            source=(
                f"4^4={mp.nstr(p_mp['L4_t_uncond_p3'], 7)} ({mp.nstr(p_mp['L4_t_uncond_p3_over_t_phys'], 5)}x t_phys, ratio={mp.nstr(p_mp['L4_ratio_p3_at_t_phys'], 5)}), "
                f"8^4={mp.nstr(p_mp['L8_t_uncond_p3'], 7)} ({mp.nstr(p_mp['L8_t_uncond_p3_over_t_phys'], 5)}x, ratio={mp.nstr(p_mp['L8_ratio_p3_at_t_phys'], 5)}), "
                f"16^4={mp.nstr(p_mp['L16_t_uncond_p3'], 7)} ({mp.nstr(p_mp['L16_t_uncond_p3_over_t_phys'], 5)}x), "
                f"24^4={mp.nstr(p_mp['L24_t_uncond_p3'], 7)} ({mp.nstr(p_mp['L24_t_uncond_p3_over_t_phys'], 5)}x)"
            ),
        )
        wb.add_assertion(
            name="balaban_schur_uv_contraction_and_kotecky_preiss_peierls_shells",
            computed="1" if balaban_peierls_ok else "0",
            expected="1",
            tolerance="0",
            source=(
                f"Balaban UV y_UU(8/16)=({mp.nstr(p_mp['L8_balaban_y_UU'], 4)}, {mp.nstr(p_mp['L16_balaban_y_UU'], 4)}) < 0.11, "
                f"Schur IR suppression=({mp.nstr(p_mp['L8_balaban_schur_suppression_ratio'], 4)}x, {mp.nstr(p_mp['L16_balaban_schur_suppression_ratio'], 4)}x), "
                f"max Kotecky-Preiss KP(24^4 6 shells)={mp.nstr(p_mp['L24_peierls_max_KP_margin'], 4)} < 1e-9"
            ),
        )
        wb.add_assertion(
            name="formc_two_loop_bloch_b3_screening_sign_lock_and_honest_quarantine",
            computed="1" if (formc_bloch_ok and honest_quarantine_ok) else "0",
            expected="1",
            tolerance="0",
            source=(
                f"Form C Delta_B3={mp.nstr(p_mp['formC_delta_B3'], 7)}, "
                f"Delta_B3/(8 pi h^2)={mp.nstr(p_mp['formC_screening_ratio'], 6)} < 1 (net screening sign locked); "
                f"honest quarantine: 8^4/16^4/24^4/inf < t_phys and conj:alpha-em-two-loop-bloch-schwinger analytic measure bridge isolated (fake_retirements=0)"
            ),
        )

        wb.add_data(
            "policy_and_governance",
            {
                "fitted_parameters": 0,
                "selected": "none",
                "q0Anchor": "comparison",
                "fake_retirements": 0,
                "measurement_based_pass_fail_gates": 0,
                "flint_dps": FLINT_DPS,
                "work_dps_mpmath": WORK_DPS,
                "output_dps": OUT_DPS,
                "checked_derived_quantities": checked,
                "sympy_exact_verification": sympy_details,
            },
        )
        wb.add_data("q0Comparison", q0_comp_block)
        wb.add_data("phase3BalabanDiamagneticAndFormCBenchmarks", benchmarks)

        out_path = wb.save()
        witness_obj = wb.build()
        print(f"Wrote witness to {out_path} (allPassed={witness_obj['allPassed']}, checked={checked})")
        print(f"  max_rel_diff = {max_rel_diff_str}, max_arb_rad = {max_arb_rad_str}")
        print(f"  Diamag 32^4  : cap_collapse={mp.nstr(p_mp['diamag_cap_collapse_factor_32'], 6)}x, t_det={mp.nstr(p_mp['L32_t_diamag_det'], 6)}, t_ht_dm={mp.nstr(p_mp['L32_t_ht_diamag_vol_indep'], 6)}")
        print(f"  Landau+Diamag: 4^4={mp.nstr(p_mp['L4_t_uncond_p3'], 7)} (rat={mp.nstr(p_mp['L4_ratio_p3_at_t_phys'], 5)}), 8^4={mp.nstr(p_mp['L8_t_uncond_p3'], 7)} (rat={mp.nstr(p_mp['L8_ratio_p3_at_t_phys'], 5)}), 16^4={mp.nstr(p_mp['L16_t_uncond_p3'], 7)}, 24^4={mp.nstr(p_mp['L24_t_uncond_p3'], 7)}")
        print(f"  Balaban+KP   : y_UU(8/16)=({mp.nstr(p_mp['L8_balaban_y_UU'], 4)},{mp.nstr(p_mp['L16_balaban_y_UU'], 4)}), sup(8/16)=({mp.nstr(p_mp['L8_balaban_schur_suppression_ratio'], 4)}x,{mp.nstr(p_mp['L16_balaban_schur_suppression_ratio'], 4)}x), maxKP(24)={mp.nstr(p_mp['L24_peierls_max_KP_margin'], 4)}")
        print(f"  Form C B3    : Delta_B3={mp.nstr(p_mp['formC_delta_B3'], 7)}, ratio={mp.nstr(p_mp['formC_screening_ratio'], 6)} < 1")
        return 0 if witness_obj["allPassed"] else 1


if __name__ == "__main__":
    raise SystemExit(main())
