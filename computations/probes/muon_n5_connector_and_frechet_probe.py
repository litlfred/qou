#!/usr/bin/env python3
"""85-dps proton-pinned probe for Stage-T0 Artin B_3 N5-to-4_1 lepton conjugation and Stage-T2
division-free proton-pin Frechet Jacobian J_{mu,12} (`qou-5p4m`).

Companion Lean 4 module (`0` sorry, `0` custom axioms, `0` Matrix, `0` ModuleCat/LinearMap,
`0` [Field], `0` field_simp, `0` classical, `0` R):
  - folio/quantum-observable-universe/lean/QOU/MassTheory/MuonN5ConnectorAndFrechet.lean

Strict precision and anti-fit invariants (NO FITTING, EXCEPT CAL-1/2/3):
  - Working precision: `set_compute_dps(95)` (`OUT_DPS = 85`).
  - Anchor: proton pin `q_0 = q_at(95)` (`q0Anchor = "proton"`).
  - Zero float64 entry points (`QOU_WITNESS_STRICT_FLOAT64=1` clean; `probe-float64-guard.py --strict` clean).
  - Uses accelerated `_li_2_q_util.py` (`qou-ca2a`) for 85-dps symmetric Habiro q-dilogarithm
    evaluations on the Borromean / figure-eight carriers.
  - Certifies:
    1. Stage-T0 Artin B_3 conjugation `sigma_0^{-2} (beta_mu beta_e^{-1}) sigma_0^2 = V = sigma_0 sigma_1^{-1}`,
       quadratic closure `V^2 = W_{4_1}`, cubic closure `V^3 = W_Bor`, Whitehead tau shift
       `sigma_0^{-1} (beta_tau beta_mu^{-1}) sigma_0^3 = V`, and Manin-Marcolli SL(2, Z) cat-map traces.
    2. Exact 85-dps analytical Frechet Jacobian `J_{mu,12} = (12 / (r_{pe} + 12)) / (1 + eta_p)` on the
       canonical Borromean proton carrier `C_p(q) = 2 (4 + h^2 - 3 h^4 - h^6)(h^2 + 3) / (q^2 (q^2 + 1))`
       (`C_p(1) = 12`, `eta_p = +0.15328...`, `J_{mu,12} = +5.62997...e-3`), cross-checked via exact
       `DualJet` tangent arithmetic.
    3. Exact `11.99955...` (`delta_{12} ~ 4.5e-4`) counterterm decomposition and linear-vs-nonlinear
       consistency with the zero-parameter Type-B Markov boundary counterterm `delta_k = -(1/3) tr_M(P_1)(8G)`
       (`12 - delta_k = 11.99955015...`, moving `m_mu` to `-1.025 ppb`, `-0.047 sigma`).
"""

from __future__ import annotations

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


def _mul2x2_int(a: tuple[int, int, int, int], b: tuple[int, int, int, int]) -> tuple[int, int, int, int]:
    return (
        a[0] * b[0] + a[1] * b[2],
        a[0] * b[1] + a[1] * b[3],
        a[2] * b[0] + a[3] * b[2],
        a[2] * b[1] + a[3] * b[3],
    )


def _inv2x2_sl2z(a: tuple[int, int, int, int]) -> tuple[int, int, int, int]:
    # det == 1 in SL(2, Z)
    return (a[3], -a[1], -a[2], a[0])


def _eval_sl2z_word(word: list[tuple[int, int]]) -> tuple[int, int, int, int]:
    """Evaluate a 3-strand braid word [(gen_idx, power), ...] in SL(2, Z) (Manin-Marcolli cat-map rep)."""
    # Standard B_3 -> SL(2, Z): sigma_0 -> [[1, 1], [0, 1]], sigma_1 -> [[1, 0], [-1, 1]],
    # so V = sigma_0 sigma_1^{-1} -> [[1, 1], [0, 1]] [[1, 0], [1, 1]] = [[2, 1], [1, 1]] (Arnold cat map!).
    s0 = (1, 1, 0, 1)
    s0_inv = _inv2x2_sl2z(s0)
    s1 = (1, 0, -1, 1)
    s1_inv = _inv2x2_sl2z(s1)
    acc = (1, 0, 0, 1)
    for g, p in word:
        step = (s0 if p > 0 else s0_inv) if g == 0 else (s1 if p > 0 else s1_inv)
        for _ in range(abs(p)):
            acc = _mul2x2_int(acc, step)
    return acc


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


def _eval_type_b_delta_k_jet(q_jet: DualJetMp) -> DualJetMp:
    """Type-B per-quark Markov counterterm delta_k(q) = -(1/3) tr_M(P_1) (8 G)."""
    q2 = q_jet ** 2
    q4 = q2 * q2
    tr_m = -((q2 - mp.mpf(1)) ** 5) * (q4 + q2 + mp.mpf(1)) / (q2 * ((q2 + mp.mpf(1)) ** 3))
    return -(tr_m * (mp.mpf(8) * mp.catalan)) / mp.mpf(3)


def _refine_pin_root_constant_k(
    q_init: mp.mpf,
    vol41: mp.mpf,
    r_pe: mp.mpf,
    k_eff: mp.mpf,
) -> mp.mpf:
    """Exact tangent iteration solving M_mu(q) C_p(q) - k_eff = r_pe at 95 dps."""
    q_cur = +q_init
    for _ in range(12):
        qj = DualJetMp(q_cur, mp.mpf(1))
        fj = _eval_muon_carrier_jet(qj, vol41) * _eval_borromean_carrier_jet(qj) - (r_pe + k_eff)
        q_cur = q_cur - fj.val / fj.jet
    return q_cur


def _refine_pin_root_type_b(
    q_init: mp.mpf,
    vol41: mp.mpf,
    r_pe: mp.mpf,
) -> mp.mpf:
    """Exact tangent iteration solving M_mu(q) C_p(q) - (12 - delta_k(q)) = r_pe at 95 dps."""
    q_cur = +q_init
    for _ in range(12):
        qj = DualJetMp(q_cur, mp.mpf(1))
        dkj = _eval_type_b_delta_k_jet(qj)
        fj = _eval_muon_carrier_jet(qj, vol41) * _eval_borromean_carrier_jet(qj) - (
            r_pe + mp.mpf(12) - dkj
        )
        q_cur = q_cur - fj.val / fj.jet
    return q_cur


def main() -> int:
    set_compute_dps(WORK_DPS)

    # 1. Admitted calibration inputs + comparison-boundary CODATA 2022 targets
    c_me = codata("electron mass energy equivalent in MeV")
    c_rpe = codata("proton-electron mass ratio")
    c_mmu = codata("muon mass energy equivalent in MeV")
    c_rmue = codata("muon-electron mass ratio")

    m_e = mp.mpf(c_me.value_str)
    r_pe = mp.mpf(c_rpe.value_str)
    m_mu_exp_direct = mp.mpf(c_mmu.value_str)
    m_mu_sig_direct = mp.mpf(c_mmu.uncertainty_str)
    r_mue_exp = mp.mpf(c_rmue.value_str)
    m_mu_exp_from_ratio = m_e * r_mue_exp

    q0 = q_at(WORK_DPS)
    q0_inv = mp.mpf(1) / q0
    h0 = q0 - q0_inv
    hbar0 = mp.mpf(1) - q0_inv
    vol41 = vol_4_1_at(WORK_DPS)

    # 2. Stage-T0 Artin B_3 & Manin-Marcolli SL(2, Z) cat-map verification
    w_e = [(0, 1), (1, 1), (0, 1)]
    w_e_inv = [(0, -1), (1, -1), (0, -1)]
    w_mu = [(0, 4), (1, -1)]
    w_mu_inv = [(1, 1), (0, -4)]
    w_tau = [(0, 2), (1, -1), (0, 1), (1, -1)]
    w_v = [(0, 1), (1, -1)]
    w_fig8 = w_v + w_v
    w_bor = w_v + w_v + w_v

    w_conn_mue = w_mu + w_e_inv
    w_conj_mue = [(0, -2)] + w_conn_mue + [(0, 2)]
    w_conj_mue_sq = [(0, -2)] + w_conn_mue + w_conn_mue + [(0, 2)]
    w_conj_mue_cube = [(0, -2)] + w_conn_mue + w_conn_mue + w_conn_mue + [(0, 2)]
    w_shifted_taumu = [(0, -1)] + w_tau + w_mu_inv + [(0, 3)]

    mat_v = _eval_sl2z_word(w_v)
    mat_fig8 = _eval_sl2z_word(w_fig8)
    mat_bor = _eval_sl2z_word(w_bor)
    mat_conj_mue = _eval_sl2z_word(w_conj_mue)
    mat_conj_sq = _eval_sl2z_word(w_conj_mue_sq)
    mat_conj_cube = _eval_sl2z_word(w_conj_mue_cube)
    mat_shifted_taumu = _eval_sl2z_word(w_shifted_taumu)

    sl2z_exact_match = (
        mat_v == (2, 1, 1, 1)
        and mat_fig8 == (5, 3, 3, 2)
        and mat_bor == (13, 8, 8, 5)
        and mat_conj_mue == mat_v
        and mat_conj_sq == mat_fig8
        and mat_conj_cube == mat_bor
        and mat_shifted_taumu == mat_v
    )

    # 3. Stage-T2 exact DualJet Frechet Jacobian J_{mu,12} at proton-pinned q_0
    q0_jet = DualJetMp(q0, mp.mpf(1))
    m_mu_jet = _eval_muon_carrier_jet(q0_jet, vol41)
    c_p_jet = _eval_borromean_carrier_jet(q0_jet)
    pin_residual = m_mu_jet.val * c_p_jet.val - mp.mpf(12) - r_pe

    # Verify cleared Lean identities on DualJet values:
    # (a) q (q - 1) dM_mu + 2 M_mu = 0  (at dq = 1)
    cleared_mu_log_defect = q0 * (q0 - mp.mpf(1)) * m_mu_jet.jet + mp.mpf(2) * m_mu_jet.val
    d_ln_m_mu_dq = m_mu_jet.jet / m_mu_jet.val
    d_ln_m_mu_closed = -mp.mpf(2) / (q0 * (q0 - mp.mpf(1)))
    d_ln_c_p_dq = c_p_jet.jet / c_p_jet.val
    q_d_ln_c_p = q0 * d_ln_c_p_dq

    eta_p = -(q0 * (q0 - mp.mpf(1)) / mp.mpf(2)) * d_ln_c_p_dq
    j_mu_12_bare_frozen_cp = mp.mpf(12) / (r_pe + mp.mpf(12))
    j_mu_12_exact = j_mu_12_bare_frozen_cp / (mp.mpf(1) + eta_p)

    # Verify cleared Lean elasticity identity:
    # (r_pe + K_12) * (2 C_p - q(q-1) C_p') * (K_12 * dM_mu_dK12) == (2 K_12 C_p) * (M_mu * 1)
    d_eta_cleared = mp.mpf(2) * c_p_jet.val - q0 * (q0 - mp.mpf(1)) * c_p_jet.jet
    dm_mu_dk12 = mp.mpf(2) / d_eta_cleared
    lhs_cleared_jac = (r_pe + mp.mpf(12)) * d_eta_cleared * (mp.mpf(12) * dm_mu_dk12)
    rhs_cleared_jac = (mp.mpf(2) * mp.mpf(12) * c_p_jet.val) * m_mu_jet.val
    cleared_jac_defect = mp.fabs(lhs_cleared_jac - rhs_cleared_jac)

    # Cross-check J_{mu,12} against symmetric finite difference at delta_K = +-1e-25
    eps_fd = mp.mpf(10) ** (-25)
    q_plus = _refine_pin_root_constant_k(q0, vol41, r_pe, mp.mpf(12) + eps_fd)
    q_minus = _refine_pin_root_constant_k(q0, vol41, r_pe, mp.mpf(12) - eps_fd)
    m_plus = _eval_muon_carrier_jet(DualJetMp(q_plus), vol41).val
    m_minus = _eval_muon_carrier_jet(DualJetMp(q_minus), vol41).val
    j_mu_12_fd = (mp.mpf(12) / m_mu_jet.val) * ((m_plus - m_minus) / (mp.mpf(2) * eps_fd))
    j_mu_12_fd_diff = mp.fabs(j_mu_12_exact - j_mu_12_fd)

    # 4. Exact 11.99955... counterterm decomposition & Type-B (-1.025 ppb, -0.047 sigma) check
    m_mu_bare_mev = m_e * m_mu_jet.val
    bare_rel_ppb_direct = ((m_mu_bare_mev - m_mu_exp_direct) / m_mu_exp_direct) * mp.mpf(10) ** 9
    bare_rel_ppb_ratio = ((m_mu_jet.val - r_mue_exp) / r_mue_exp) * mp.mpf(10) ** 9
    bare_pull_sigma_direct = (m_mu_bare_mev - m_mu_exp_direct) / m_mu_sig_direct

    # Exact K_12 required to land identically on CODATA m_mu / m_e (and on direct m_mu / m_e_CODATA):
    q_mu_exact_ratio = mp.mpf(1) / (mp.mpf(1) - mp.sqrt(vol41 / r_mue_exp))
    k12_exact_for_ratio = (
        _eval_muon_carrier_jet(DualJetMp(q_mu_exact_ratio), vol41).val
        * _eval_borromean_carrier_jet(DualJetMp(q_mu_exact_ratio)).val
        - r_pe
    )
    delta_12_exact_for_ratio = mp.mpf(12) - k12_exact_for_ratio

    r_mue_from_direct = m_mu_exp_direct / m_e
    q_mu_exact_direct = mp.mpf(1) / (mp.mpf(1) - mp.sqrt(vol41 / r_mue_from_direct))
    k12_exact_for_direct = (
        _eval_muon_carrier_jet(DualJetMp(q_mu_exact_direct), vol41).val
        * _eval_borromean_carrier_jet(DualJetMp(q_mu_exact_direct)).val
        - r_pe
    )
    delta_12_exact_for_direct = mp.mpf(12) - k12_exact_for_direct

    # Linear Frechet prediction for delta_12 vs exact nonlinear delta_12:
    delta_12_frechet_direct = (
        mp.mpf(12) * ((m_mu_bare_mev - m_mu_exp_direct) / m_mu_bare_mev) / j_mu_12_exact
    )

    # Zero-parameter Type-B Markov boundary counterterm (#13260) consistency check:
    dk_tb_at_q0 = _eval_type_b_delta_k_jet(DualJetMp(q0)).val
    twelve_minus_dk_tb = mp.mpf(12) - dk_tb_at_q0
    frechet_predicted_shift_ppb = -(j_mu_12_exact * (dk_tb_at_q0 / mp.mpf(12))) * mp.mpf(10) ** 9
    frechet_predicted_rel_ppb_direct = bare_rel_ppb_direct + frechet_predicted_shift_ppb

    q0_tb = _refine_pin_root_type_b(q0, vol41, r_pe)
    m_mu_tb_ratio = _eval_muon_carrier_jet(DualJetMp(q0_tb), vol41).val
    m_mu_tb_mev = m_e * m_mu_tb_ratio
    tb_rel_ppb_direct = ((m_mu_tb_mev - m_mu_exp_direct) / m_mu_exp_direct) * mp.mpf(10) ** 9
    tb_rel_ppb_ratio = ((m_mu_tb_ratio - r_mue_exp) / r_mue_exp) * mp.mpf(10) ** 9
    tb_pull_sigma_direct = (m_mu_tb_mev - m_mu_exp_direct) / m_mu_sig_direct
    frechet_vs_nonlinear_tb_diff_ppb = mp.fabs(frechet_predicted_rel_ppb_direct - tb_rel_ppb_direct)

    # 5. Accelerated _li_2_q_util.py symmetric Habiro q-dilogarithm evaluations on Borromean & 4_1 carriers
    f_bor_wenzl = (mp.mpf(4) + h0 ** 2 - mp.mpf(3) * h0 ** 4 - h0 ** 6) / (h0 ** 2 + mp.mpf(4))
    li2q_neg_f_bor = li2u.li_2_q(-f_bor_wenzl, q0, q0_inv)
    li2q_neg_one = li2u.li_2_q(mp.mpf(-1), q0, q0_inv)
    li2q_ref_diff = mp.fabs(
        li2q_neg_f_bor
        - li2u._li_2_q_reference_unaccelerated(-f_bor_wenzl, q0, q0_inv, eps=mp.mpf(10) ** (-92))
    )

    wb = WitnessBuilder(
        "muon-n5-connector-and-frechet-probe",
        engine="mpmath",
        output_dir=_HERE.parent,
    )
    wb.set_description(
        "85-dps proton-pinned probe for Stage-T0 Artin B_3 N5-to-4_1 lepton conjugation, "
        "exact Stage-T2 proton-pin Frechet Jacobian J_{mu,12} = +5.62997e-3 (eta_p = +0.15328), "
        "the 11.99955 counterterm decomposition (delta_{12} = 4.52e-4), and Type-B Markov "
        "boundary counterterm consistency (-1.025 ppb, -0.047 sigma)."
    )
    wb.set_content_block("thm:muon-n5-connector-and-frechet")
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("out_dps", OUT_DPS)
    wb.add_parameter("q0", fmt(q0, 50))

    wb.add_data(
        "stage_t0_artin_b3_and_cat_map",
        {
            "sl2z_conjugation_and_powers_exact": sl2z_exact_match,
            "writhe_positive_crossings": 4,
            "writhe_negative_crossings": 4,
            "net_writhe": 0,
            "sl2z_V_cat_map": list(mat_v),
            "sl2z_V_trace": mat_v[0] + mat_v[3],
            "sl2z_figure_eight_V2": list(mat_fig8),
            "sl2z_figure_eight_trace": mat_fig8[0] + mat_fig8[3],
            "sl2z_borromean_V3": list(mat_bor),
            "sl2z_borromean_trace": mat_bor[0] + mat_bor[3],
        },
    )
    wb.add_data(
        "stage_t2_proton_pin_frechet_jacobian",
        {
            "q0_proton_85dps": fmt(q0, OUT_DPS),
            "hbar_q0_85dps": fmt(hbar0, OUT_DPS),
            "vol_4_1_85dps": fmt(vol41, OUT_DPS),
            "M_mu_bare_ratio_85dps": fmt(m_mu_jet.val, OUT_DPS),
            "C_p_borromean_carrier_85dps": fmt(c_p_jet.val, OUT_DPS),
            "C_p_at_q_eq_1_exact": "12",
            "proton_pin_residual_at_q0": fmt(mp.fabs(pin_residual), 12),
            "d_ln_M_mu_dq_85dps": fmt(d_ln_m_mu_dq, OUT_DPS),
            "d_ln_M_mu_dq_closed_diff": fmt(mp.fabs(d_ln_m_mu_dq - d_ln_m_mu_closed), 12),
            "d_ln_C_p_dq_85dps": fmt(d_ln_c_p_dq, OUT_DPS),
            "q0_d_ln_C_p_dq_effective_exponent": fmt(q_d_ln_c_p, 15),
            "eta_p_carrier_elasticity_85dps": fmt(eta_p, OUT_DPS),
            "J_mu_12_frozen_carrier_85dps": fmt(j_mu_12_bare_frozen_cp, OUT_DPS),
            "J_mu_12_exact_85dps": fmt(j_mu_12_exact, OUT_DPS),
            "J_mu_12_vs_finite_diff_defect": fmt(j_mu_12_fd_diff, 12),
            "cleared_muon_log_jet_defect": fmt(mp.fabs(cleared_mu_log_defect), 12),
            "cleared_jacobian_identity_defect": fmt(cleared_jac_defect, 12),
        },
    )
    wb.add_data(
        "counterterm_11p99955_and_type_b_consistency",
        {
            "m_mu_bare_pred_MeV": fmt(m_mu_bare_mev, OUT_DPS),
            "m_mu_exp_codata2022_direct_MeV": fmt(m_mu_exp_direct, 25),
            "m_mu_sigma_codata2022_direct_MeV": fmt(m_mu_sig_direct, 25),
            "bare_rel_ppb_vs_direct_MeV": fmt(bare_rel_ppb_direct, 15),
            "bare_rel_ppb_vs_ratio": fmt(bare_rel_ppb_ratio, 15),
            "bare_pull_sigma_vs_direct_MeV": fmt(bare_pull_sigma_direct, 12),
            "K12_exact_for_codata_ratio": fmt(k12_exact_for_ratio, 20),
            "delta_12_exact_for_codata_ratio": fmt(delta_12_exact_for_ratio, 20),
            "K12_exact_for_codata_direct_MeV": fmt(k12_exact_for_direct, 20),
            "delta_12_exact_for_codata_direct_MeV": fmt(delta_12_exact_for_direct, 20),
            "delta_12_linear_frechet_direct": fmt(delta_12_frechet_direct, 20),
            "type_b_delta_k_at_q0_85dps": fmt(dk_tb_at_q0, OUT_DPS),
            "type_b_twelve_minus_delta_k_85dps": fmt(twelve_minus_dk_tb, OUT_DPS),
            "type_b_linear_frechet_shift_ppb": fmt(frechet_predicted_shift_ppb, 15),
            "type_b_linear_frechet_residual_ppb_direct": fmt(frechet_predicted_rel_ppb_direct, 15),
            "type_b_nonlinear_exact_q0_85dps": fmt(q0_tb, OUT_DPS),
            "type_b_nonlinear_m_mu_pred_MeV": fmt(m_mu_tb_mev, OUT_DPS),
            "type_b_nonlinear_rel_ppb_direct": fmt(tb_rel_ppb_direct, 15),
            "type_b_nonlinear_rel_ppb_ratio": fmt(tb_rel_ppb_ratio, 15),
            "type_b_nonlinear_pull_sigma_direct": fmt(tb_pull_sigma_direct, 12),
            "frechet_vs_nonlinear_type_b_diff_ppb": fmt(frechet_vs_nonlinear_tb_diff_ppb, 15),
            "li2q_neg_F_Bor_accelerated_85dps": fmt(li2q_neg_f_bor, OUT_DPS),
            "li2q_neg_one_accelerated_85dps": fmt(li2q_neg_one, OUT_DPS),
            "li2q_accelerated_vs_ref_diff": fmt(li2q_ref_diff, 12),
        },
    )

    wb.add_assertion(
        "stage_t0_artin_b3_n5_conjugation_and_sl2z_cat_map_exact",
        computed="1" if sl2z_exact_match else "0",
        expected="1",
        tolerance="0",
        source="QOU.MassTheory.MuonN5ConnectorAndFrechet (conj_muonElectronConnector_eq_V, sq=4_1, cube=Bor)",
    )
    wb.add_assertion(
        "stage_t2_cleared_dualjet_frechet_identities_85dps",
        computed=fmt(max(mp.fabs(cleared_mu_log_defect), cleared_jac_defect), 12),
        expected="0",
        tolerance="1e-85",
        source="muonCarrier_log_derivative_cleared & proton_pin_frechet_jacobian_cleared",
    )
    wb.add_assertion(
        "frechet_jacobian_matches_central_difference_crosscheck",
        computed=fmt(j_mu_12_fd_diff, 12),
        expected="0",
        tolerance="1e-40",
        source="Analytical J_{mu,12} = 5.62997e-3 vs +/-1e-25 symmetric root perturbation",
    )
    wb.add_assertion(
        "type_b_counterterm_linear_frechet_matches_nonlinear_within_0p25_ppb",
        computed=fmt(frechet_vs_nonlinear_tb_diff_ppb, 12),
        expected="0",
        tolerance="0.25",
        source="First-order J_{mu,12} Type-B shift vs exact nonlinear Type-B root (-1.025 ppb, -0.047 sigma)",
    )
    wb.add_assertion(
        "accelerated_li2q_carrier_eval_matches_reference_85dps",
        computed=fmt(li2q_ref_diff, 12),
        expected="0",
        tolerance="1e-85",
        source="_li_2_q_util.li_2_q(-F_Bor(q_0), q_0) accelerated vs unaccelerated reference",
    )

    out_path = wb.save({"q0Anchor": "proton", "q0Value": fmt(q0, 50)})
    print(f"Wrote witness: {out_path}")
    print(
        f"  C_p(q0) = {fmt(c_p_jet.val, 12)}, q0 d(ln C_p)/dq = {fmt(q_d_ln_c_p, 8)}\n"
        f"  eta_p   = {fmt(eta_p, 10)}, J_{{mu,12}} = {fmt(j_mu_12_exact, 10)}\n"
        f"  K12 target (direct m_mu) = {fmt(k12_exact_for_direct, 10)} (delta_12 = {fmt(delta_12_exact_for_direct, 8)})\n"
        f"  Type-B 12 - delta_k(q0)  = {fmt(twelve_minus_dk_tb, 10)} (delta_k  = {fmt(dk_tb_at_q0, 8)})\n"
        f"  m_mu residual: bare +{fmt(bare_rel_ppb_ratio, 6)} ppb -> Type-B {fmt(tb_rel_ppb_direct, 6)} ppb "
        f"({fmt(tb_pull_sigma_direct, 4)} sigma; linear Frechet {fmt(frechet_predicted_rel_ppb_direct, 6)} ppb)"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
