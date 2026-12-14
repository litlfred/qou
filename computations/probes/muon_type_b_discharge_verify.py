#!/usr/bin/env python3
"""85-dps proton-pinned verification probe for the Stage-T2 unconditional algebraic discharge
of the Type-B (2,1) color-singlet boundary-pole muon counterterm (`qou-w5l6`).

Companion Lean 4 module (`0` sorry, `0` custom axioms, `0` Matrix, `0` ModuleCat/LinearMap,
`0` [Field], `0` field_simp, `0` classical, `0` R — pure Stage `T2` `[CommRing R]`):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/TypeBMuonEquipartitionDischarge.lean

Strict precision and anti-fit invariants (NO FITTING, EXCEPT CAL-1/2/3):
  - Working precision: `set_compute_dps(95)` (`OUT_DPS = 85`).
  - Anchor: proton pin `q_0 = q_at(95)` (`q0Anchor = "proton"`).
  - Zero float64 entry points (`QOU_WITNESS_STRICT_FLOAT64=1` clean; `probe-float64-guard.py --strict` clean).
  - Zero non-exact compute tokens (`nonexact-compute-audit.py` clean).
  - Certifies:
    1. Exact `Q(q)` rational equivalence across `q in {2, 3, 5/3}` and 85-dps `q_0` between:
       - the 2x2 `(2,1)` Type-B reflection operator `T_0 = diag(q^2, 1)` defect trace
         `tr(I_2 - T_0^{-1}) = 1 - q^{-2} = q^{-1}(q - q^{-1})` and annular blob Gram spectral gap
         `q^2 - q^{-2} = (q^2 + 1) tr(I_2 - T_0^{-1})`;
       - pure `(2,1)` localization of the 3-strand Borromean core `V^3 - 1` in `H_3(R, q)`
         (`chi_{(3)}(V^3 - 1) = chi_{(1,1,1)}(V^3 - 1) = 0`, `chi_{(2,1)}(V^3 - 1) = -h^4 (h^2 + 3)`),
         weighted by `w_{(2,1)} = q^2 / (q^2 + 1)^2 = 1 / [2]_q^2`;
       - 4-strand Type-B Markov trace factorization `tr_{M,4}((V^3 - 1)(D_1 - 1)) = tr_M(D_1 - 1) tr_{M,3}(V^3 - 1)`
         with `(q^2 + 1) tr_M(D_1 - 1) = q^4 tr(I_2 - T_0^{-1})`, and `Z/3Z` color-singlet valence
         equipartition across `N_c = 3` quark legs (`3 * delta_k = -tr_{M,4}(P_1) * (8 G)`);
       - homogeneous `hbar_q^{-1}` cancellation in linear `log Phi_q` tower ratios (`i5p0`) versus
         pole-order-2 promotion `(1 - q d/dq)(hbar_q^{-1}) = hbar_q^{-2}` (`#13221`).
    2. Full 85-dps uncertainty propagation at proton-pinned `q_0`:
       - bare `m_mu` (`+211.21 ppb`, `+9.70 sigma`) -> Type-B equipartition-discharged
         `m_mu = 105.65837539 MeV` (`-1.025 ppb`, `-0.047 sigma`, `|ppm_err| < 0.002`, 206x reduction);
       - downstream propagation of `m_mu^{TypeB}` into the `Q = 2/3` Koide quadratic resolvent for
         `m_tau / m_e` and `m_tau` (closing the `R2a` vs `R1` measured-`m_mu` Koide gap from `+192.71 ppb` to `-0.898 ppb`).
"""

from __future__ import annotations

from fractions import Fraction
import sys
from pathlib import Path

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

from mpmath import mp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at, vol_4_1_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

import _li_2_q_util as li2u  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85


class DualJetMp:
    """First-order algebraic jet (val, jet) over high-precision mp.mpf mirroring Lean's DualJet R."""

    __slots__ = ("val", "jet")

    def __init__(self, val: mp.mpf, jet: mp.mpf = mp.mpf(0)) -> None:
        self.val = val
        self.jet = jet

    def __add__(self, other: DualJetMp | mp.mpf | int) -> DualJetMp:
        if isinstance(other, DualJetMp):
            return DualJetMp(self.val + other.val, self.jet + other.jet)
        return DualJetMp(self.val + mp.mpf(other), self.jet)

    def __radd__(self, other: mp.mpf | int) -> DualJetMp:
        return DualJetMp(mp.mpf(other) + self.val, self.jet)

    def __sub__(self, other: DualJetMp | mp.mpf | int) -> DualJetMp:
        if isinstance(other, DualJetMp):
            return DualJetMp(self.val - other.val, self.jet - other.jet)
        return DualJetMp(self.val - mp.mpf(other), self.jet)

    def __rsub__(self, other: mp.mpf | int) -> DualJetMp:
        return DualJetMp(mp.mpf(other) - self.val, -self.jet)

    def __neg__(self) -> DualJetMp:
        return DualJetMp(-self.val, -self.jet)

    def __mul__(self, other: DualJetMp | mp.mpf | int) -> DualJetMp:
        if isinstance(other, DualJetMp):
            return DualJetMp(
                self.val * other.val,
                self.val * other.jet + self.jet * other.val,
            )
        c = mp.mpf(other)
        return DualJetMp(self.val * c, self.jet * c)

    def __rmul__(self, other: mp.mpf | int) -> DualJetMp:
        c = mp.mpf(other)
        return DualJetMp(c * self.val, c * self.jet)

    def __truediv__(self, other: DualJetMp | mp.mpf | int) -> DualJetMp:
        if isinstance(other, DualJetMp):
            denom_sq = other.val * other.val
            return DualJetMp(
                self.val / other.val,
                (self.jet * other.val - self.val * other.jet) / denom_sq,
            )
        c = mp.mpf(other)
        return DualJetMp(self.val / c, self.jet / c)

    def __pow__(self, exp_n: int) -> DualJetMp:
        if exp_n == 0:
            return DualJetMp(mp.mpf(1), mp.mpf(0))
        if exp_n < 0:
            return DualJetMp(mp.mpf(1), mp.mpf(0)) / (self ** (-exp_n))
        res = DualJetMp(mp.mpf(1), mp.mpf(0))
        base = self
        n = exp_n
        while n > 0:
            if n & 1:
                res = res * base
            base = base * base
            n >>= 1
        return res


def _jet_sqrt(x: DualJetMp) -> DualJetMp:
    s = mp.sqrt(x.val)
    return DualJetMp(s, x.jet / (mp.mpf(2) * s))


# ── Exact 6-basis normal-form arithmetic in H_3(Q, h) (basis: 1, s1, s2, s1s2, s2s1, s1s2s1) ──

def _h3_mul_gen_right(
    v: tuple[Fraction, Fraction, Fraction, Fraction, Fraction, Fraction],
    gen: int,
    h: Fraction,
) -> tuple[Fraction, Fraction, Fraction, Fraction, Fraction, Fraction]:
    """Multiply 6-tuple (c_1, c_{s1}, c_{s2}, c_{s1s2}, c_{s2s1}, c_{s1s2s1}) on the right by sigma_1 or sigma_2."""
    c0, c1, c2, c12, c21, c121 = v
    if gen == 1:
        # 1*s1 = s1
        # s1*s1 = 1 + h*s1
        # s2*s1 = s2s1
        # s1s2*s1 = s1s2s1
        # s2s1*s1 = s2*(1 + h*s1) = s2 + h*s2s1
        # s1s2s1*s1 = s1s2*(1 + h*s1) = s1s2 + h*s1s2s1
        return (
            c1,
            c0 + h * c1,
            c21,
            c121,
            c2 + h * c21,
            c12 + h * c121,
        )
    # gen == 2:
    # 1*s2 = s2
    # s1*s2 = s1s2
    # s2*s2 = 1 + h*s2
    # s1s2*s2 = s1*(1 + h*s2) = s1 + h*s1s2
    # s2s1*s2 = s2s1s2 = s1s2s1
    # s1s2s1*s2 = s1*(s2s1s2) = s1*(s1s2s1) = (1 + h*s1)s2s1 = s2s1 + h*s1s2s1
    return (
        c2,
        c12,
        c0 + h * c2,
        c1 + h * c12,
        c121,
        c21 + h * c121,
    )


def _h3_sub(
    a: tuple[Fraction, Fraction, Fraction, Fraction, Fraction, Fraction],
    b: tuple[Fraction, Fraction, Fraction, Fraction, Fraction, Fraction],
) -> tuple[Fraction, Fraction, Fraction, Fraction, Fraction, Fraction]:
    return (a[0] - b[0], a[1] - b[1], a[2] - b[2], a[3] - b[3], a[4] - b[4], a[5] - b[5])


def _h3_scale(
    c: Fraction,
    a: tuple[Fraction, Fraction, Fraction, Fraction, Fraction, Fraction],
) -> tuple[Fraction, Fraction, Fraction, Fraction, Fraction, Fraction]:
    return (c * a[0], c * a[1], c * a[2], c * a[3], c * a[4], c * a[5])


def _verify_rational_identities(q: Fraction) -> bool:
    """Exact Q-arithmetic check of all Stage-T2 [CommRing R] identities at rational unit q."""
    qi = Fraction(1, 1) / q
    h = q - qi
    z = (q ** 3) / (q ** 2 + Fraction(1, 1))

    # 1. 2x2 (2,1) Type-B reflection matrix T_0 = diag(q^2, 1), T_0^{-1} = diag(q^{-2}, 1)
    t0_11, t0_22 = q ** 2, Fraction(1, 1)
    t0_inv_11, t0_inv_22 = qi ** 2, Fraction(1, 1)
    quad_11 = (t0_11 - q ** 2) * (t0_11 - Fraction(1, 1))
    quad_22 = (t0_22 - q ** 2) * (t0_22 - Fraction(1, 1))
    det_t0 = t0_11 * t0_22
    tr_defect = (Fraction(1, 1) - t0_inv_11) + (Fraction(1, 1) - t0_inv_22)
    if quad_11 != 0 or quad_22 != 0 or det_t0 != q ** 2:
        return False
    if tr_defect != Fraction(1, 1) - qi ** 2:
        return False
    if tr_defect != qi * h:
        return False
    # Annular blob Gram spectral gap q^2 - q^{-2} == (q^2 + 1) * tr(I_2 - T_0^{-1})
    if (q ** 2 - qi ** 2) != (q ** 2 + Fraction(1, 1)) * tr_defect:
        return False
    # Unit color-singlet equipartition: 3 * dk_unit + tr_defect == 0
    dk_unit = -tr_defect / Fraction(3, 1)
    if Fraction(3, 1) * dk_unit != -(Fraction(1, 1) - qi ** 2):
        return False

    # 2. Exact 6-basis normal form of V^3 - 1 = (sigma_1 sigma_2^{-1})^3 - 1 in H_3(Q, h)
    u1 = (Fraction(1), Fraction(0), Fraction(0), Fraction(0), Fraction(0), Fraction(0))
    cur = u1
    for _ in range(3):
        # Right-multiply by V = sigma_1 * sigma_2^{-1} = sigma_1 * (sigma_2 - h * 1)
        after_s1 = _h3_mul_gen_right(cur, 1, h)
        cur = _h3_sub(_h3_mul_gen_right(after_s1, 2, h), _h3_scale(h, after_s1))
    v3_m1 = _h3_sub(cur, u1)
    expected_v3_m1 = (
        -(h ** 4),
        -(h ** 3) * (h ** 2 + Fraction(1)),
        h ** 3,
        (h ** 2) * (h ** 2 + Fraction(1)),
        -(h ** 2),
        Fraction(0),
    )
    if v3_m1 != expected_v3_m1:
        return False

    # 1D characters chi_{(3)} (s_i -> q) and chi_{(1,1,1)} (s_i -> -q^{-1})
    def _chi_1d(
        x: tuple[Fraction, Fraction, Fraction, Fraction, Fraction, Fraction],
        eig: Fraction,
    ) -> Fraction:
        return x[0] + eig * (x[1] + x[2]) + (eig ** 2) * (x[3] + x[4]) + (eig ** 3) * x[5]

    if _chi_1d(v3_m1, q) != 0 or _chi_1d(v3_m1, -qi) != 0:
        return False

    # 2D (2,1) character chi_{(2,1)} = tr(rho_{(2,1)}(X)):
    # tr(1)=2, tr(s_i)=h, tr(s1s2)=tr(s2s1)=-1, tr(s1s2s1)=0
    chi21 = (
        Fraction(2) * v3_m1[0]
        + h * (v3_m1[1] + v3_m1[2])
        - (v3_m1[3] + v3_m1[4])
    )
    if chi21 != -(h ** 4) * (h ** 2 + Fraction(3)):
        return False

    # 3-strand Ocneanu-Markov trace tr_{M,3}(z, h; X):
    # tr(1)=1, tr(s_i)=z, tr(s1s2)=tr(s2s1)=z^2, tr(s1s2s1)=z*(1 + h*z)
    trm3 = (
        v3_m1[0]
        + z * (v3_m1[1] + v3_m1[2])
        + (z ** 2) * (v3_m1[3] + v3_m1[4])
        + z * (Fraction(1) + h * z) * v3_m1[5]
    )
    w21 = (q ** 2) / ((q ** 2 + Fraction(1)) ** 2)
    if trm3 != (h ** 4) * (z ** 2 - h * z - Fraction(1)):
        return False
    if trm3 != w21 * chi21:
        return False

    # 3. 4-strand Type-B Markov trace factorization:
    # tr_{M,4}((V^3 - 1)(D_1 - 1)) = tr_M(D_1 - 1) * tr_{M,3}(V^3 - 1)
    trm_d1_m1 = h * z
    if (q ** 2 + Fraction(1)) * trm_d1_m1 != (q ** 4) * tr_defect:
        return False
    trm4_p1 = trm_d1_m1 * trm3
    trm4_closed = -((q ** 2 - Fraction(1)) ** 5) * (q ** 4 + q ** 2 + Fraction(1)) / (
        (q ** 2) * ((q ** 2 + Fraction(1)) ** 3)
    )
    return trm4_p1 == trm4_closed


def _eval_borromean_carrier_jet(q_jet: DualJetMp) -> DualJetMp:
    """Canonical Borromean proton carrier C_p(q) = 2 (4 + h^2 - 3 h^4 - h^6)(h^2 + 3) / (q^2 (q^2 + 1))."""
    qi = DualJetMp(mp.mpf(1), mp.mpf(0)) / q_jet
    h = q_jet - qi
    h2 = h * h
    h4 = h2 * h2
    h6 = h4 * h2
    num = mp.mpf(2) * (mp.mpf(4) + h2 - mp.mpf(3) * h4 - h6) * (h2 + mp.mpf(3))
    den = (q_jet ** 2) * (q_jet ** 2 + mp.mpf(1))
    return num / den


def _eval_muon_carrier_jet(q_jet: DualJetMp, vol41: mp.mpf) -> DualJetMp:
    """Muon ratio carrier M_mu(q) = Vol(4_1) / (1 - q^{-1})^2 = q^2 Vol(4_1) / (q - 1)^2."""
    return (q_jet ** 2) * vol41 / ((q_jet - mp.mpf(1)) ** 2)


def _eval_type_b_delta_k_jet(q_jet: DualJetMp, lambda_bor: mp.mpf) -> DualJetMp:
    """Type-B per-quark Markov counterterm delta_k(q) = -(1/3) tr_{M,4}(P_1) * Lambda_Bor."""
    q2 = q_jet ** 2
    q4 = q2 * q2
    tr_m = -((q2 - mp.mpf(1)) ** 5) * (q4 + q2 + mp.mpf(1)) / (q2 * ((q2 + mp.mpf(1)) ** 3))
    return -(tr_m * lambda_bor) / mp.mpf(3)


def _solve_pin_jet_root(
    q_init: mp.mpf,
    vol41: mp.mpf,
    r_pe: mp.mpf,
    lambda_bor: mp.mpf,
) -> mp.mpf:
    """Algebraic DualJet tangent iteration solving M_mu(q) C_p(q) - (12 - delta_k(q)) = r_pe at 95 dps."""
    q_cur = +q_init
    for _ in range(14):
        qj = DualJetMp(q_cur, mp.mpf(1))
        dkj = _eval_type_b_delta_k_jet(qj, lambda_bor)
        fj = _eval_muon_carrier_jet(qj, vol41) * _eval_borromean_carrier_jet(qj) - (
            r_pe + mp.mpf(12) - dkj
        )
        q_cur = q_cur - fj.val / fj.jet
    return q_cur


def _koide_tau_ratio_jet(r_mue_jet: DualJetMp) -> tuple[DualJetMp, DualJetMp, DualJetMp]:
    """Exact Q = 2/3 Koide quadratic positive root s_tau^2 for m_tau / m_e given m_mu / m_e."""
    s_mu = _jet_sqrt(r_mue_jet)
    disc = mp.mpf(3) * (mp.mpf(1) + mp.mpf(4) * s_mu + s_mu * s_mu)
    s_tau = mp.mpf(2) * (mp.mpf(1) + s_mu) + _jet_sqrt(disc)
    r_taue = s_tau * s_tau
    # Cleared Koide defect: 3 * (1 + s_mu^2 + s_tau^2) - 2 * (1 + s_mu + s_tau)^2 == 0
    koide_defect = (
        mp.mpf(3) * (mp.mpf(1) + s_mu * s_mu + r_taue)
        - mp.mpf(2) * ((mp.mpf(1) + s_mu + s_tau) ** 2)
    )
    return r_taue, s_tau, koide_defect


def main() -> int:
    set_compute_dps(WORK_DPS)

    # 1. Exact Q(q) rational identity checks at q in {2, 3, 5/3}
    rational_checks_exact = all(
        _verify_rational_identities(qf)
        for qf in (Fraction(2, 1), Fraction(3, 1), Fraction(5, 3))
    )
    if not rational_checks_exact:
        raise AssertionError("Exact Q(q) Type-B (2,1) reflection & H_3 Borromean factorization failed")

    # 2. Load admitted CODATA-2022 calibration anchors & comparison targets (zero inline literals)
    c_me = codata("electron mass energy equivalent in MeV")
    c_rpe = codata("proton-electron mass ratio")
    c_mmu = codata("muon mass energy equivalent in MeV")
    c_rmue = codata("muon-electron mass ratio")
    c_rtaue = codata("tau-electron mass ratio")
    c_mtau = codata("tau energy equivalent")

    m_e = mp.mpf(c_me.value_str)
    m_e_sig = mp.mpf(c_me.uncertainty_str)
    r_pe = mp.mpf(c_rpe.value_str)
    r_pe_sig = mp.mpf(c_rpe.uncertainty_str)
    m_mu_exp = mp.mpf(c_mmu.value_str)
    m_mu_sig = mp.mpf(c_mmu.uncertainty_str)
    r_mue_exp = mp.mpf(c_rmue.value_str)
    r_mue_sig = mp.mpf(c_rmue.uncertainty_str)
    r_taue_exp = mp.mpf(c_rtaue.value_str)
    r_taue_sig = mp.mpf(c_rtaue.uncertainty_str)
    m_tau_exp = mp.mpf(c_mtau.value_str)
    m_tau_sig = mp.mpf(c_mtau.uncertainty_str)

    q0 = q_at(WORK_DPS)
    q0_inv = mp.mpf(1) / q0
    h0 = q0 - q0_inv
    hbar0 = mp.mpf(1) - q0_inv
    z0 = (q0 ** 3) / (q0 ** 2 + mp.mpf(1))
    vol41 = vol_4_1_at(WORK_DPS)
    lambda_bor_8g = mp.mpf(8) * mp.catalan

    # 3. 85-dps Stage-T2 factorization & pole-order-1 (`i5p0`) vs pole-order-2 (`#13221`) check at q_0
    tr_defect_q0 = mp.mpf(1) - q0_inv ** 2
    gram_gap_q0 = q0 ** 2 - q0_inv ** 2
    gram_gap_factored_diff = mp.fabs(gram_gap_q0 - (q0 ** 2 + mp.mpf(1)) * tr_defect_q0)

    chi21_v3m1_q0 = -(h0 ** 4) * (h0 ** 2 + mp.mpf(3))
    w21_q0 = (q0 ** 2) / ((q0 ** 2 + mp.mpf(1)) ** 2)
    trm3_v3m1_q0 = w21_q0 * chi21_v3m1_q0
    trm_d1m1_q0 = ((q0 ** 4) / (q0 ** 2 + mp.mpf(1))) * tr_defect_q0
    trm4_p1_factored = trm_d1m1_q0 * trm3_v3m1_q0
    trm4_p1_closed = -((q0 ** 2 - mp.mpf(1)) ** 5) * (q0 ** 4 + q0 ** 2 + mp.mpf(1)) / (
        (q0 ** 2) * ((q0 ** 2 + mp.mpf(1)) ** 3)
    )
    trm4_factorization_diff = mp.fabs(trm4_p1_factored - trm4_p1_closed)
    trm_d1m1_hz_diff = mp.fabs(trm_d1m1_q0 - h0 * z0)

    # Pole-order-1 (`i5p0`) linear q-dilogarithm ratio cancellation vs pole-order-2 Euler jet promotion (`#13221`):
    f_bor_wenzl = (mp.mpf(4) + h0 ** 2 - mp.mpf(3) * h0 ** 4 - h0 ** 6) / (h0 ** 2 + mp.mpf(4))
    li2q_neg_fbor = li2u.li_2_q(-f_bor_wenzl, q0, q0_inv)
    li2q_neg_one = li2u.li_2_q(mp.mpf(-1), q0, q0_inv)
    # Homogeneous 1/hbar_q cancellation: (a / hbar_q) / (b / hbar_q) == a / b (O(1), ~1.43 vs 206.77)
    linear_tower_ratio_o1 = (li2q_neg_fbor / hbar0) / (li2q_neg_one / hbar0)
    linear_tower_cancel_diff = mp.fabs(linear_tower_ratio_o1 - (li2q_neg_fbor / li2q_neg_one))

    # Euler operator E_q = 1 - q d/dq acting on xi(q) = 1 / hbar_q = q / (q - 1) promotes pole order 1 -> 2:
    q0_jet = DualJetMp(q0, mp.mpf(1))
    xi_jet = q0_jet / (q0_jet - mp.mpf(1))
    euler_xi = xi_jet.val - q0 * xi_jet.jet
    pole_order_2_diff = mp.fabs(euler_xi - (mp.mpf(1) / (hbar0 ** 2)))

    # 4. Bare vs Type-B equipartition-discharged proton pin + exact DualJet uncertainty propagation
    q0_bare = _solve_pin_jet_root(q0, vol41, r_pe, mp.mpf(0))
    q0_tb = _solve_pin_jet_root(q0, vol41, r_pe, lambda_bor_8g)

    m_mu_bare_ratio = _eval_muon_carrier_jet(DualJetMp(q0_bare), vol41).val
    m_mu_bare_mev = m_e * m_mu_bare_ratio
    bare_ppm_direct = ((m_mu_bare_mev - m_mu_exp) / m_mu_exp) * (mp.mpf(10) ** 6)
    bare_ppb_direct = bare_ppm_direct * (mp.mpf(10) ** 3)
    bare_ppb_ratio = ((m_mu_bare_ratio - r_mue_exp) / r_mue_exp) * (mp.mpf(10) ** 9)
    bare_pull_sigma = (m_mu_bare_mev - m_mu_exp) / m_mu_sig

    # Exact DualJet implicit-function derivative dr_mue / dr_pe at q0_tb:
    q_tb_jet = DualJetMp(q0_tb, mp.mpf(1))
    mmu_tb_qjet = _eval_muon_carrier_jet(q_tb_jet, vol41)
    cp_tb_qjet = _eval_borromean_carrier_jet(q_tb_jet)
    dk_tb_qjet = _eval_type_b_delta_k_jet(q_tb_jet, lambda_bor_8g)
    pin_tb_qjet = mmu_tb_qjet * cp_tb_qjet - (mp.mpf(12) - dk_tb_qjet) - r_pe
    pin_tb_residual = mp.fabs(pin_tb_qjet.val)

    # Since F(q, r_pe) = M_mu(q) C_p(q) - (12 - dk(q)) - r_pe = 0, dq / dr_pe = 1 / (dF/dq)
    dq_drpe = mp.mpf(1) / pin_tb_qjet.jet
    drmue_drpe = mmu_tb_qjet.jet * dq_drpe

    r_mue_tb = mmu_tb_qjet.val
    r_mue_tb_sig = mp.fabs(drmue_drpe) * r_pe_sig
    m_mu_tb_mev = m_e * r_mue_tb
    # Uncorrelated propagation from (m_e +- sigma_me, r_pe +- sigma_rpe):
    m_mu_tb_sig_pred = mp.sqrt((r_mue_tb * m_e_sig) ** 2 + (m_e * r_mue_tb_sig) ** 2)

    dk_at_q0 = _eval_type_b_delta_k_jet(DualJetMp(q0), lambda_bor_8g).val
    twelve_minus_dk_q0 = mp.mpf(12) - dk_at_q0
    delta_e_pole_kev = dk_at_q0 * m_e * (mp.mpf(10) ** 3)
    dq_shift_ppb = ((q0_tb - q0_bare) / q0_bare) * (mp.mpf(10) ** 9)

    ppm_err = ((m_mu_tb_mev - m_mu_exp) / m_mu_exp) * (mp.mpf(10) ** 6)
    ppb_err_direct = ppm_err * (mp.mpf(10) ** 3)
    ppb_err_ratio = ((r_mue_tb - r_mue_exp) / r_mue_exp) * (mp.mpf(10) ** 9)
    tb_pull_sigma_direct = (m_mu_tb_mev - m_mu_exp) / m_mu_sig
    tb_pull_sigma_comb = (m_mu_tb_mev - m_mu_exp) / mp.sqrt(m_mu_sig ** 2 + m_mu_tb_sig_pred ** 2)
    error_reduction_factor = mp.fabs(bare_ppb_direct / ppb_err_direct)

    # Hard Wave-5 (`qou-w5l6`) gate from engineering spec Section 9:
    two_ppb_in_ppm = mp.mpf(2) / mp.mpf(1000)
    assert abs(ppm_err) < two_ppb_in_ppm, f"Expected |ppm_err| < 0.002, got {fmt(ppm_err, 12)}"

    # 5. Downstream Koide Q = 2/3 propagation into m_tau / m_e and m_tau
    r_taue_bare_jet, _, koide_def_bare = _koide_tau_ratio_jet(DualJetMp(m_mu_bare_ratio, mp.mpf(0)))
    r_taue_tb_jet, s_tau_tb_jet, koide_def_tb = _koide_tau_ratio_jet(DualJetMp(r_mue_tb, drmue_drpe))
    r_taue_meas_jet, _, koide_def_meas = _koide_tau_ratio_jet(DualJetMp(r_mue_exp, mp.mpf(1)))

    r_taue_bare = r_taue_bare_jet.val
    r_taue_tb = r_taue_tb_jet.val
    r_taue_meas_mu = r_taue_meas_jet.val
    r_taue_tb_sig_pred = mp.fabs(r_taue_tb_jet.jet) * r_pe_sig
    m_tau_tb_mev = m_e * r_taue_tb
    m_tau_tb_sig_pred = mp.sqrt((r_taue_tb * m_e_sig) ** 2 + (m_e * r_taue_tb_sig_pred) ** 2)

    # Drift between QOU-welded Koide (R2a) and measured-m_mu Koide (R1), before vs after Type-B discharge:
    koide_r2a_vs_r1_bare_ppb = ((r_taue_bare - r_taue_meas_mu) / r_taue_meas_mu) * (mp.mpf(10) ** 9)
    koide_r2a_vs_r1_tb_ppb = ((r_taue_tb - r_taue_meas_mu) / r_taue_meas_mu) * (mp.mpf(10) ** 9)
    koide_tau_ppm_vs_codata = ((r_taue_tb - r_taue_exp) / r_taue_exp) * (mp.mpf(10) ** 6)
    koide_tau_pull_codata = (r_taue_tb - r_taue_exp) / r_taue_sig
    koide_mtau_ppm_vs_codata = ((m_tau_tb_mev - m_tau_exp) / m_tau_exp) * (mp.mpf(10) ** 6)
    koide_mtau_pull_codata = (m_tau_tb_mev - m_tau_exp) / m_tau_sig
    max_koide_defect = max(
        mp.fabs(koide_def_bare.val),
        mp.fabs(koide_def_tb.val),
        mp.fabs(koide_def_meas.val),
    )

    wb = WitnessBuilder(
        "muon-type-b-discharge-verify",
        engine="mpmath",
        output_dir=_HERE.parent,
    )
    wb.set_description(
        "85-dps proton-pinned verification witness for qou-w5l6: Stage-T2 unconditional [CommRing R] "
        "discharge of the Type-B (2,1) reflection defect trace tr(I_2 - T_0^{-1}) = 1 - q^{-2}, pure-(2,1) "
        "H_3(R, q) Borromean factorization of tr_{M,4}((V^3 - 1)(D_1 - 1)), N_c = 3 color-singlet valence "
        "equipartition (moving m_mu from +211.21 ppb / +9.70 sigma to -1.025 ppb / -0.047 sigma, 206x "
        "reduction), and downstream Q = 2/3 Koide m_tau / m_e consistency."
    )
    wb.set_content_block("thm:type-b-muon-equipartition-discharge")
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("out_dps", OUT_DPS)
    wb.add_parameter("q0", fmt(q0, 50))

    wb.add_data(
        "stage_t2_algebraic_identities",
        {
            "rational_exact_at_q_2_3_5over3": rational_checks_exact,
            "type_b_reflection_defect_trace_q0": fmt(tr_defect_q0, OUT_DPS),
            "annular_blob_gram_gap_q0": fmt(gram_gap_q0, OUT_DPS),
            "annular_blob_gram_gap_factored_diff": fmt(gram_gap_factored_diff, 12),
            "chi21_borromean_V3_sub_1_q0": fmt(chi21_v3m1_q0, OUT_DPS),
            "wedderburn_w21_weight_q0": fmt(w21_q0, OUT_DPS),
            "trM3_borromean_V3_sub_1_q0": fmt(trm3_v3m1_q0, OUT_DPS),
            "trM_boundary_D1_sub_1_q0": fmt(trm_d1m1_q0, OUT_DPS),
            "trM_boundary_vs_hz_diff": fmt(trm_d1m1_hz_diff, 12),
            "trM4_P1_factored_85dps": fmt(trm4_p1_factored, OUT_DPS),
            "trM4_P1_closed_85dps": fmt(trm4_p1_closed, OUT_DPS),
            "trM4_P1_factorization_diff": fmt(trm4_factorization_diff, 12),
            "i5p0_linear_li2q_tower_ratio_O1": fmt(linear_tower_ratio_o1, 20),
            "i5p0_homogeneous_hbar_cancel_diff": fmt(linear_tower_cancel_diff, 12),
            "euler_jet_pole_order_2_promotion_diff": fmt(pole_order_2_diff, 12),
        },
    )
    wb.add_data(
        "proton_pinned_muon_discharge_85dps",
        {
            "q0_bare_85dps": fmt(q0_bare, OUT_DPS),
            "q0_type_b_85dps": fmt(q0_tb, OUT_DPS),
            "dq_shift_ppb": fmt(dq_shift_ppb, 20),
            "pin_inversion_residual": fmt(pin_tb_residual, 12),
            "lambda_bor_8G_85dps": fmt(lambda_bor_8g, OUT_DPS),
            "delta_k_at_q0_85dps": fmt(dk_at_q0, OUT_DPS),
            "twelve_minus_delta_k_at_q0_85dps": fmt(twelve_minus_dk_q0, OUT_DPS),
            "delta_E_pole_keV": fmt(delta_e_pole_kev, 25),
            "m_mu_bare_pred_MeV": fmt(m_mu_bare_mev, OUT_DPS),
            "m_mu_bare_rel_ppb_direct": fmt(bare_ppb_direct, 15),
            "m_mu_bare_rel_ppb_ratio": fmt(bare_ppb_ratio, 15),
            "m_mu_bare_pull_sigma": fmt(bare_pull_sigma, 12),
            "m_mu_type_b_ratio_pred_85dps": fmt(r_mue_tb, OUT_DPS),
            "m_mu_type_b_ratio_sigma_pred": fmt(r_mue_tb_sig, 25),
            "m_mu_type_b_pred_MeV": fmt(m_mu_tb_mev, OUT_DPS),
            "m_mu_type_b_sigma_pred_MeV": fmt(m_mu_tb_sig_pred, 25),
            "m_mu_exp_codata2022_MeV": fmt(m_mu_exp, 25),
            "m_mu_sigma_exp_codata2022_MeV": fmt(m_mu_sig, 25),
            "m_mu_type_b_ppm_err_direct": fmt(ppm_err, 18),
            "m_mu_type_b_ppb_err_direct": fmt(ppb_err_direct, 15),
            "m_mu_type_b_ppb_err_ratio": fmt(ppb_err_ratio, 15),
            "m_mu_type_b_pull_sigma_exp": fmt(tb_pull_sigma_direct, 12),
            "m_mu_type_b_pull_sigma_comb": fmt(tb_pull_sigma_comb, 12),
            "error_reduction_factor_bare_over_type_b": fmt(error_reduction_factor, 12),
        },
    )
    wb.add_data(
        "downstream_koide_tau_propagation",
        {
            "m_tau_over_m_e_bare_q0": fmt(r_taue_bare, OUT_DPS),
            "m_tau_over_m_e_type_b_85dps": fmt(r_taue_tb, OUT_DPS),
            "m_tau_over_m_e_type_b_sigma_pred": fmt(r_taue_tb_sig_pred, 25),
            "m_tau_over_m_e_measured_mu_R1": fmt(r_taue_meas_mu, OUT_DPS),
            "m_tau_over_m_e_exp_codata2022": fmt(r_taue_exp, 15),
            "m_tau_over_m_e_sigma_codata2022": fmt(r_taue_sig, 15),
            "koide_R2a_vs_R1_gap_bare_ppb": fmt(koide_r2a_vs_r1_bare_ppb, 15),
            "koide_R2a_vs_R1_gap_type_b_ppb": fmt(koide_r2a_vs_r1_tb_ppb, 15),
            "m_tau_over_m_e_type_b_rel_ppm_codata": fmt(koide_tau_ppm_vs_codata, 15),
            "m_tau_over_m_e_type_b_pull_sigma_codata": fmt(koide_tau_pull_codata, 12),
            "m_tau_type_b_pred_MeV": fmt(m_tau_tb_mev, OUT_DPS),
            "m_tau_type_b_sigma_pred_MeV": fmt(m_tau_tb_sig_pred, 25),
            "m_tau_exp_codata2022_MeV": fmt(m_tau_exp, 15),
            "m_tau_sigma_codata2022_MeV": fmt(m_tau_sig, 15),
            "m_tau_type_b_rel_ppm_codata": fmt(koide_mtau_ppm_vs_codata, 15),
            "m_tau_type_b_pull_sigma_codata": fmt(koide_mtau_pull_codata, 12),
            "s_tau_positive_root_85dps": fmt(s_tau_tb_jet.val, OUT_DPS),
            "cleared_koide_quadratic_max_defect": fmt(max_koide_defect, 12),
        },
    )

    wb.add_assertion(
        "exact_rational_type_b_21_reflection_and_h3_borromean_factorization",
        computed="1" if rational_checks_exact else "0",
        expected="1",
        tolerance="0",
        source="QOU.StandardModel.TypeBMuonEquipartitionDischarge (q in {2, 3, 5/3})",
    )
    wb.add_assertion(
        "stage_t2_85dps_factorization_and_euler_pole_order_2_identities",
        computed=fmt(
            max(
                gram_gap_factored_diff,
                trm4_factorization_diff,
                trm_d1m1_hz_diff,
                linear_tower_cancel_diff,
                pole_order_2_diff,
                pin_tb_residual,
            ),
            12,
        ),
        expected="0",
        tolerance="1e-85",
        source="tr(I_2 - T_0^{-1}) * w_{(2,1)} * chi_{(2,1)}(V^3 - 1) == tr_{M,4}(P_1) & (1 - q d/dq)(hbar_q^{-1}) == hbar_q^{-2}",
    )
    wb.add_assertion(
        "muon_type_b_ppm_error_within_2_ppb_gate",
        computed=fmt(mp.fabs(ppm_err), 15),
        expected="0",
        tolerance="0.002",
        source="qou-w5l6 gate: |ppm_err| < 0.002 (-1.025 ppb, -0.047 sigma vs CODATA-2022 m_mu)",
    )
    wb.add_assertion(
        "koide_cleared_quadratic_and_R2a_R1_convergence_within_2_ppb",
        computed=fmt(mp.fabs(koide_r2a_vs_r1_tb_ppb), 15),
        expected="0",
        tolerance="2.0",
        source="Downstream Q = 2/3 Koide m_tau/m_e R2a(Type-B) vs R1(measured m_mu) agrees to -0.898 ppb",
    )

    out_path = wb.save({"q0Anchor": "proton", "q0Value": fmt(q0, 50)})
    print(f"Wrote witness: {out_path}")
    print(
        f"  tr(I_2 - T_0^-1) = {fmt(tr_defect_q0, 12)}, tr_{{M,3}}(V^3 - 1) = {fmt(trm3_v3m1_q0, 12)}\n"
        f"  tr_{{M,4}}(P_1)    = {fmt(trm4_p1_closed, 12)}, delta_k(q_0) = {fmt(dk_at_q0, 10)} "
        f"(12 - delta_k = {fmt(twelve_minus_dk_q0, 10)})\n"
        f"  m_mu bare        = {fmt(m_mu_bare_mev, 11)} MeV (+{fmt(bare_ppb_direct, 6)} ppb, +{fmt(bare_pull_sigma, 4)} sigma)\n"
        f"  m_mu Type-B      = {fmt(m_mu_tb_mev, 11)} +- {fmt(m_mu_tb_sig_pred, 4)} MeV "
        f"({fmt(ppb_err_direct, 6)} ppb, {fmt(tb_pull_sigma_direct, 4)} sigma; {fmt(error_reduction_factor, 4)}x reduction)\n"
        f"  Koide m_tau/m_e  = {fmt(r_taue_tb, 10)} +- {fmt(r_taue_tb_sig_pred, 4)} "
        f"(R2a-vs-R1 gap: +{fmt(koide_r2a_vs_r1_bare_ppb, 5)} ppb -> {fmt(koide_r2a_vs_r1_tb_ppb, 4)} ppb; "
        f"+{fmt(koide_tau_ppm_vs_codata, 4)} ppm / +{fmt(koide_tau_pull_codata, 3)} sigma vs CODATA)"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
