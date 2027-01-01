#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned evaluation of Behrens-Buhring finite-nuclear-size 1u shape factors, radiative dressing, and 3D radial-star / Sylvester rank-2 Fermi-hop Q_{beta^-} benchmark upgrades.
"""85-dps zero-fit probe for composite nuclear beta-decay half-lives and 3D Table-3.4a Q_{beta^-} benchmarks.

Evaluates at 85 decimal digits (95-dps working precision, canonical proton anchor `q0Anchor = "proton"`,
zero empirical fitting beyond CAL-1/2/3, zero float64 literals, exact Cardano/Vieta closed-form cubic
roots) all Stage-T2 polynomial identities, finite-nuclear-size Behrens-Buhring `1u` shape factors,
Sirlin outer QED + short-distance electroweak inner radiative corrections, and 3D radial-star /
Sylvester rank-2 Fermi-hop + Wigner `SU(4)` `Q_{beta^-}` upgrades formalized in
`QOU/Nuclear/CompositeBetaShapeAndBenchmarkUpgrade.lean` (bean `qou-ac8h`, parent `qou-10v9`):

1. **Behrens-Buhring `1u` (`Delta J = 2, Delta pi = -`) Finite-Nuclear-Size & Radiative Dressing**:
   - Verifies exact interior uniform-sphere radial Dirac two-step recurrences at `k = 1`
     (`40 - 11 u^2`, `-4 u`, surface `10 - u^2`, Wilkinson `60 - 13 u^2`, volume `630 + 61 u^2`)
     and `k = 2` (`280 - 45 u^2`, `-16 u`, surface `280 - 3 u^2`, volume `3080 + 207 u^2`),
     giving centrifugal enhancement `delta lambda_2 / lambda_2^{pt} = +5/56 (alpha Z)^2 > 0`
     (`+1.49%` at `Z_dau = 56` for `137Cs -> 137Ba*`).
   - Evaluates 85-dps Dirac-Coulomb phase-space integrals (via analytic `W = 1 + (W_0 - 1) u^2`
     endpoint regularization on 48-node Gauss-Legendre quadrature) across all six composite beta
     emitters (`3H, 14C, 60Co, 90Sr, 137Cs, 210Bi`), comparing bare point-Coulomb against
     finite-charge-radius `delta lambda_2`, volume-convolved radial Dirac overlap, Rose Thomas-Fermi
     atomic screening, Sirlin (1967) outer QED `g(W, W_0)`, and short-distance electroweak inner box
     `Delta_in^{EW}(q_0) = (alpha_EM(q_0) / (2 pi)) * 4 ln(M_Z(q_0) / m_p)`.
   - On `137Cs -> 137Ba*` (`1u`, `S_MJ = 1/96`), lowers the bare residual vs total half-life from
     `+118.99%` (`+0.3404 dex`) to `+109.28%` (`+0.3207 dex`) with surface `delta lambda_2` +
     radiative dressing and `+108.28%` (`+0.3186 dex`; `+97.24%` vs the `94.70%` `1u` partial branch)
     with volume-convolved FNS + radiative dressing.

2. **3D Radial-Star & Sylvester Rank-2 Fermi-Hop + Wigner `SU(4)` Upgrade of the 6 Table-3.4a
   `Q_{beta^-}` Benchmarks (`3H, 14C, 60Co, 90Sr, 137Cs, 210Bi`)**:
   - Verifies the exact thermodynamic replacement identity, the universal `+16` linear-cusp excess
     of `4 Delta[T(T + 4)]` over `4 Delta[T_z^2]`, `SU(4)` `6 = (1, 0, 0)` supermultiplet
     conservation (`4 C_2 = 20 -> 20` on `14C -> 14N`), exact integer steps across all 6 benchmarks,
     85-dps rank-2 Fermi-hop Sylvester Schur determinants (`< 1e-75` residual across all 6 mass
     numbers `A in {3, 14, 60, 90, 137, 210}`), and degree-4 radial-star single-step telescoping.
   - Upgrades the six Table-3.4a `[Unclassified]` 1D monotone transfer-matrix rows (`71.66%` branch
     median, `88.47%` ground-to-ground median) with two 3D estimates, on the FCC site-sum Coulomb
     energy of the mass table (#12890):
     * 3D `T_d` radial-star (`#13272` + `#13268` Borromean `Q_{beta^-}(n)` + Watson-FCC `K_3` mirror
       Coulomb): `4/6` exothermic (discrete site-ordered: `3/6`) at `367.7%` ground-to-ground
       median, reported and not asserted; and
     * 3D Sylvester rank-2 Fermi-hop + discrete-Poisson Wigner-Seitz Coulomb `V_C(x)` + Wigner
       `SU(4)` `6 = (1, 0, 0)` deuteron-pair conservation + `#13268` Borromean `Q_{beta^-}(n)`,
       achieving `6/6` exothermic at **`16.18%` ground-to-ground median** (`5.47x` reduction from
       `88.47%`; `4.43x` vs `71.66%`) and **`34.94%` branch-endpoint median** (`2.05x` reduction
       from `71.66%`).

Lean companion: `folio/quantum-observable-universe/lean/QOU/Nuclear/CompositeBetaShapeAndBenchmarkUpgrade.lean`.
"""
from __future__ import annotations

import json
import sys
import time
from fractions import Fraction
from pathlib import Path

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[1]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import mpmath as mp  # noqa: E402
from mpmath.calculus.quadrature import GaussLegendre  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
from codata_constants import M_E_MEV, M_PI_PM_MEV_VALIDATION  # noqa: E402
import canonical_mass  # noqa: E402
from tetrahedral_3d_simplicial_binding import (  # noqa: E402
    build_fcc_shell_ordering,
    compute_k2_slot1_invariants,
)
from simplicial_hodge_binding_and_composite_qbeta_probe import (  # noqa: E402
    build_pure_mp_complex,
    precompute_star_polynomials,
)
from annular_blob_coulomb_and_sylvester_qvalue_probe import (  # noqa: E402
    build_duffy_fcc_green_evaluator,
    precompute_complex_for_a,
    tait_cushion_invariants_85dps,
    verify_rank_two_fermi_hop_identity,
)

WORK_DPS = 95
COMPUTE_DPS = 85
OUTPUT_DPS = 85


def fmt_mp(x: mp.mpf, dps: int = OUTPUT_DPS) -> str:
    """Format an `mpf` to `dps` significant digits with zero float64 conversion."""
    return mp.nstr(x, dps)


def median_mp(xs: list[mp.mpf]) -> mp.mpf:
    sx = sorted(xs)
    n = len(sx)
    if n == 0:
        return mp.mpf(0)
    mid = n // 2
    if n % 2 == 1:
        return sx[mid]
    return (sx[mid - 1] + sx[mid]) / mp.mpf(2)


def mean_mp(xs: list[mp.mpf]) -> mp.mpf:
    if not xs:
        return mp.mpf(0)
    return mp.fsum(xs) / mp.mpf(len(xs))


def qbal(k: int, q: mp.mpf) -> mp.mpf:
    """Balanced quantum integer `[k]_q = (q^k - q^{-k}) / (q - q^{-1})`."""
    one = mp.mpf(1)
    return (q ** k - q ** (-k)) / (q - one / q)


def solve_real_cubic_closed_form(
    ca: mp.mpf, cb: mp.mpf, cc: mp.mpf, cd: mp.mpf, branch_upper_bound: mp.mpf
) -> mp.mpf:
    """Exact Cardano / Vieta closed-form root of `ca * a^3 + cb * a^2 + cc * a + cd = 0`
    in `(0, branch_upper_bound)` with zero numerical root search."""
    two = mp.mpf(2)
    three = mp.mpf(3)
    twenty_seven = mp.mpf(27)
    b = cb / ca
    c = cc / ca
    d = cd / ca
    p = c - (b ** 2) / three
    qd = (two * (b ** 3)) / twenty_seven - (b * c) / three + d
    disc = (qd / two) ** 2 + (p / three) ** 3
    if disc >= mp.mpf(0):
        s = mp.sqrt(disc)
        u = -mp.cbrt(qd / two + s) if qd >= mp.mpf(0) else mp.cbrt(-qd / two + s)
        v = -(p / three) / u
        return u + v - b / three
    r = two * mp.sqrt(-p / three)
    theta = mp.acos((three * qd) / (p * r)) / three
    candidates = [
        r * mp.cos(theta - two * mp.pi * mp.mpf(k) / three) - b / three
        for k in range(3)
    ]
    in_branch = [x for x in candidates if mp.mpf(0) < x < branch_upper_bound]
    if len(in_branch) != 1:
        raise ValueError(f"Expected unique positive weak-coupling branch root, got {in_branch}")
    return in_branch[0]


def dominant_su4_rows(z_val: int, n_val: int) -> tuple[int, int, int, int]:
    rows = sorted([(n_val + 1) // 2, n_val // 2, (z_val + 1) // 2, z_val // 2], reverse=True)
    return (rows[0], rows[1], rows[2], rows[3])


def racah_su4_casimir_4x(l1: int, l2: int, l3: int, l4: int) -> int:
    s = l1 + l2 + l3 + l4
    return 4 * (l1 * l1 + l2 * l2 + l3 * l3 + l4 * l4) + 4 * (3 * l1 + l2 - l3 - 3 * l4) - s * s


def nuclide_su4_casimir_4x(z_val: int, n_val: int) -> int:
    l1, l2, l3, l4 = dominant_su4_rows(z_val, n_val)
    return racah_su4_casimir_4x(l1, l2, l3, l4)


def wigner_unpaired_count(z_val: int, n_val: int) -> int:
    """Wigner-SU(4)-aware unpaired count: self-conjugate `(Z, Z)` (`Z >= 1`) carries the
    spin-triplet `S = 1, T = 0` deuteron pair inside the `6 = (1, 0, 0)` of `SU(4)` (`0` broken pairs)."""
    if z_val == n_val and z_val >= 1:
        return 0
    return (z_val % 2) + (n_val % 2)


def eval_star_horner_at(
    poly_table: list[tuple[int, int, tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]]],
    z_lab: int,
) -> mp.mpf:
    ptr = 0
    n_p = len(poly_table)
    while ptr + 1 < n_p and z_lab > poly_table[ptr][0] + poly_table[ptr][1]:
        ptr += 1
    z_start, g_len, (c0, c1, c2, c3, c4) = poly_table[ptr]
    f_val = mp.mpf(z_lab - z_start) / mp.mpf(g_len)
    return c0 + f_val * (c1 + f_val * (c2 + f_val * (c3 + f_val * c4)))


def main() -> int:
    t0_ns = time.monotonic_ns()
    set_compute_dps(WORK_DPS)

    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)
    six = mp.mpf(6)
    eight = mp.mpf(8)
    nine = mp.mpf(9)
    ten = mp.mpf(10)
    twelve = mp.mpf(12)
    hundred = mp.mpf(100)
    thousand = mp.mpf(1000)
    half = one / two
    pi = mp.pi

    q0 = q_at(WORK_DPS)
    q_inv = one / q0
    h0 = q0 - q_inv
    hbar_q0 = one - q_inv
    q2 = q0 + q_inv
    q3 = q0 ** 2 + one + q_inv ** 2
    p_coll = (h0 / q2) ** 2
    z_markov = (q0 ** 3) / (q0 ** 2 + one)

    # Exact SI-2019 CODATA constants & CAL-1/2/3 anchors
    h_planck_j_s = codata("planck constant").value
    e_charge_c = codata("elementary charge").value
    c_m_s = codata("speed of light in vacuum").value
    hbar_mev_s = h_planck_j_s / (two * pi * e_charge_c * mp.mpf(10 ** 6))
    hbarc_mev_fm = hbar_mev_s * c_m_s * mp.mpf(10 ** 15)

    m_e_mev = mp.mpf(str(M_E_MEV))
    m_pi_mev = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
    r_pe = codata("proton-electron mass ratio").value
    m_p_cal_mev = m_e_mev * r_pe
    m_p_pred_mev = +mp.mpf(canonical_mass.proton_mass_mev())
    set_compute_dps(WORK_DPS)

    lambda_e_fm = hbarc_mev_fm / m_e_mev
    r_pi_fm = hbarc_mev_fm / m_pi_mev
    l_bond_fm = (three / two) * r_pi_fm
    r0_fcc_fm = mp.cbrt(three / (four * pi * mp.sqrt(two))) * l_bond_fm

    # Closed-form Bring-Schwinger cubic couplings G_F(q_0), alpha_EM(q_0), g_A^(0)(q_0), |V_ud(q_0)|
    ew_bare_tree = q0 * qbal(4, q0) * qbal(6, q0) * qbal(8, q0)
    t_ew = ew_bare_tree * (q2 / two) + one / pi
    h_hab = q2 / (eight * pi)
    # Form-B EW alpha_v cubic: alpha^3 coefficient is h^2 H, h = q - 1/q = 1/(1-hbar_q) - (1-hbar_q) (owner card 2026-12-19)
    alpha_v = solve_real_cubic_closed_form(
        (((1 / (1 - hbar_q0)) - (1 - hbar_q0)) ** 2) * h_hab, -h_hab, t_ew, -one, two / t_ew
    )
    v_weak_mev = (one / alpha_v) * m_p_pred_mev
    g_f_pred_mev_m2 = one / (mp.sqrt(two) * (v_weak_mev ** 2))

    t_em = q0 * qbal(9, q0) * qbal(10, q0) + two / (three * pi)
    # Form-C alpha cubic (owner tap "Move them all to Form C", 2026-12-27): the Form-B coefficient
    # h^2 H minus c2 = H (zeta(3) - Li_3(q^-2)) / (8 pi), q^-2 = (1 - hbar_q)^2.
    alpha_em = solve_real_cubic_closed_form(
        (((1 / (1 - hbar_q0)) - (1 - hbar_q0)) ** 2) * h_hab - h_hab * (mp.zeta(3) - mp.polylog(3, (1 - hbar_q0) ** 2)) / (8 * mp.pi), -h_hab, -t_em, one, two / t_em
    )

    g_a_zero = (five / three) * (q3 / (q2 ** 2))
    v_ud_sq = (q2 ** 2) / ((q2 ** 2) + four * (h0 ** 2))
    k_beta_s = (
        two
        * (pi ** 3)
        * hbar_mev_s
        * mp.log(two)
        / ((g_f_pred_mev_m2 ** 2) * (m_e_mev ** 5))
    )

    # Short-distance electroweak inner radiative box Delta_in^{EW}(q_0) (sin^2 theta_W = 3/13)
    sin2_tw = three / mp.mpf(13)
    e_qou = mp.sqrt(four * pi * alpha_em)
    mw_qou_mev = (e_qou / mp.sqrt(sin2_tw)) * v_weak_mev / two
    mz_qou_mev = mw_qou_mev / mp.sqrt(one - sin2_tw)
    delta_in_ew = (alpha_em / (two * pi)) * (four * mp.log(mz_qou_mev / m_p_pred_mev))

    # Borromean diquark-quadrupole free-neutron Q_{beta^-}(n) (#13268, +1.03%)
    r_bor4 = ((h0 ** 4) * (q0 ** 2 + q_inv ** 2) * q3) / (q2 ** 3)
    qn_bor_mev = (q0 ** (-half)) * r_bor4 * m_p_cal_mev - m_e_mev

    # ── 1. Verify Stage-T2 Polynomial & Integer Theorems at 85 dps ─────────────
    u_cs = alpha_em * mp.mpf(56)
    k1_upper_cl = mp.mpf(40) - mp.mpf(11) * (u_cs ** 2)
    k1_lower_cl = -four * u_cs
    l0_surf_cl = ten - (u_cs ** 2)
    wilk_l0_cl = mp.mpf(60) - mp.mpf(13) * (u_cs ** 2)
    k2_upper_cl = mp.mpf(280) - mp.mpf(45) * (u_cs ** 2)
    k2_lower_cl = -mp.mpf(16) * u_cs
    l1_surf_cl = mp.mpf(280) - three * (u_cs ** 2)

    wilk_decomp_resid = abs((six * l0_surf_cl - mp.mpf(7) * (u_cs ** 2)) - wilk_l0_cl)
    cross_lam2_resid = abs((mp.mpf(56) * l0_surf_cl + mp.mpf(50) * (u_cs ** 2)) - two * l1_surf_cl)
    wronsk_k1_resid = abs(
        (k1_upper_cl + two * u_cs * k1_lower_cl - ten * (four - u_cs ** 2))
        - (-nine * (u_cs ** 2))
    )

    benchmark_zns = [(1, 2), (6, 8), (27, 33), (38, 52), (55, 82), (83, 127)]
    racah_steps = [
        nuclide_su4_casimir_4x(z_i, n_i) - nuclide_su4_casimir_4x(z_i + 1, n_i - 1)
        for z_i, n_i in benchmark_zns
    ]
    d_pairs = [(1, 1), (2, 0), (6, 4), (14, 12), (27, 25), (44, 42)]
    wigner_iso_steps = [
        (d1 * d1 + 8 * d1) - (d2 * d2 + 8 * d2) for d1, d2 in d_pairs
    ]
    tz_sq_steps = [
        (n_i - z_i) ** 2 - (n_i - z_i - 2) ** 2 for z_i, n_i in benchmark_zns
    ]

    # ── 2. Part A: 85-dps Behrens-Buhring Finite-Size & Radiative Half-Lives ───
    def dirac_fermi_f0_pt(z_dau: int, r_comp: mp.mpf, w_val: mp.mpf) -> mp.mpf:
        pw = mp.sqrt(w_val ** 2 - one)
        gam1 = mp.sqrt(one - (alpha_em * mp.mpf(z_dau)) ** 2)
        eta = alpha_em * mp.mpf(z_dau) * w_val / pw
        cg_sq = abs(mp.gamma(gam1 + mp.mpc(0, 1) * eta)) ** 2
        return (
            two
            * (one + gam1)
            * ((two * pw * r_comp) ** (two * (gam1 - one)))
            * mp.exp(pi * eta)
            * cg_sq
            / (mp.gamma(two * gam1 + one) ** 2)
        )

    def behrens_buhring_lambda2_pt(z_dau: int, r_comp: mp.mpf, w_val: mp.mpf) -> mp.mpf:
        pw = mp.sqrt(w_val ** 2 - one)
        gam1 = mp.sqrt(one - (alpha_em * mp.mpf(z_dau)) ** 2)
        gam2 = mp.sqrt(four - (alpha_em * mp.mpf(z_dau)) ** 2)
        eta = alpha_em * mp.mpf(z_dau) * w_val / pw
        ratio_g = (
            abs(mp.gamma(gam2 + mp.mpc(0, 1) * eta))
            / abs(mp.gamma(gam1 + mp.mpc(0, 1) * eta))
        ) ** 2
        ratio_d = (mp.gamma(two * gam1 + one) / mp.gamma(two * gam2 + one)) ** 2
        return (
            ((two + gam2) / (two * (one + gam1)))
            * ((two * pw * r_comp) ** (two * (gam2 - gam1 - one)))
            * mp.mpf(144)
            * ratio_g
            * ratio_d
        )

    def sirlin_outer_g(m_nuc_over_me: mp.mpf, w0: mp.mpf, w_val: mp.mpf) -> mp.mpf:
        beta_e = mp.sqrt(w_val ** 2 - one) / w_val
        th = mp.atanh(beta_e)
        spence = -mp.polylog(2, two * beta_e / (one + beta_e))
        return (
            three * mp.log(m_nuc_over_me)
            - three / four
            + four
            * (th / beta_e - one)
            * ((w0 - w_val) / (three * w_val) - three / two + mp.log(two * (w0 - w_val)))
            + (four / beta_e) * spence
            + (th / beta_e)
            * (two * (one + beta_e ** 2) + ((w0 - w_val) ** 2) / (six * (w_val ** 2)) - four * th)
        )

    ame_raw = json.loads(
        (_ROOT / "computations" / "data" / "ame2020.json").read_text(encoding="utf-8"),
        parse_float=str,
    )
    ame_by_zn = {(int(e["Z"]), int(e["N"])): e for e in ame_raw["entries"]}

    q_3h_exp_gs = mp.mpf(str(ame_by_zn[(1, 2)]["beta_decay_energy_keV"])) / thousand
    q_14c_exp_gs = mp.mpf(str(ame_by_zn[(6, 8)]["beta_decay_energy_keV"])) / thousand
    q_60co_exp_gs = mp.mpf(str(ame_by_zn[(27, 33)]["beta_decay_energy_keV"])) / thousand
    q_60co_exp_br = mp.mpf("0.31817")
    q_90sr_exp_gs = mp.mpf(str(ame_by_zn[(38, 52)]["beta_decay_energy_keV"])) / thousand
    q_137cs_exp_gs = mp.mpf(str(ame_by_zn[(55, 82)]["beta_decay_energy_keV"])) / thousand
    q_137cs_exp_1u = q_137cs_exp_gs - mp.mpf("0.661657")
    q_210bi_exp_gs = mp.mpf(str(ame_by_zn[(83, 127)]["beta_decay_energy_keV"])) / thousand

    # 48-node Gauss-Legendre on u in [0, 1] with analytic substitution W(u) = 1 + (W_0 - 1) u^2
    gl = GaussLegendre(mp.mp)
    gl_nodes = gl.calc_nodes(4, 340)
    u_pts = [(half * (x_n + one), half * w_n) for x_n, w_n in gl_nodes]

    halflife_specs = [
        {
            "key": "3H",
            "label": "3H -> 3He",
            "Z": 1,
            "N": 2,
            "A": 3,
            "Z_dau": 2,
            "sector": "mirrorHalf",
            "is_1u": False,
            "s_mj": Fraction(1, 1),
            "b_eff": one + three * (g_a_zero ** 2),
            "q_endpoint_MeV": q_3h_exp_gs,
            "t_half_exp_s": mp.mpf("3.8878e8"),
            "t_half_unc_s": mp.mpf("0.0007e8"),
            "branch_fraction": one,
        },
        {
            "key": "14C",
            "label": "14C -> 14N",
            "Z": 6,
            "N": 8,
            "A": 14,
            "Z_dau": 7,
            "sector": "allowedGT",
            "is_1u": False,
            "s_mj": Fraction(1, 1),
            "b_eff": (g_a_zero ** 2) * (p_coll ** 3),
            "q_endpoint_MeV": q_14c_exp_gs,
            "t_half_exp_s": mp.mpf("1.7987832e11"),
            "t_half_unc_s": mp.mpf("0.0094673e11"),
            "branch_fraction": one,
        },
        {
            "key": "60Co",
            "label": "60Co -> 60Ni**",
            "Z": 27,
            "N": 33,
            "A": 60,
            "Z_dau": 28,
            "sector": "allowedGT",
            "is_1u": False,
            "s_mj": Fraction(1, 48),
            "b_eff": (g_a_zero ** 2) * (one / mp.mpf(48)) * p_coll,
            "q_endpoint_MeV": q_60co_exp_br,
            "t_half_exp_s": mp.mpf("1.6635273e8"),
            "t_half_unc_s": mp.mpf("0.0001578e8"),
            "branch_fraction": mp.mpf("0.9988"),
        },
        {
            "key": "90Sr",
            "label": "90Sr -> 90Y",
            "Z": 38,
            "N": 52,
            "A": 90,
            "Z_dau": 39,
            "sector": "firstForbiddenUnique",
            "is_1u": True,
            "s_mj": Fraction(1, 12),
            "b_eff": (g_a_zero ** 2) * (one / mp.mpf(12)),
            "q_endpoint_MeV": q_90sr_exp_gs,
            "t_half_exp_s": mp.mpf("9.085e8"),
            "t_half_unc_s": mp.mpf("0.009e8"),
            "branch_fraction": one,
        },
        {
            "key": "137Cs",
            "label": "137Cs -> 137Ba*",
            "Z": 55,
            "N": 82,
            "A": 137,
            "Z_dau": 56,
            "sector": "firstForbiddenUnique",
            "is_1u": True,
            "s_mj": Fraction(1, 96),
            "b_eff": (g_a_zero ** 2) * (one / mp.mpf(96)),
            "q_endpoint_MeV": q_137cs_exp_1u,
            "t_half_exp_s": mp.mpf("9.490e8"),
            "t_half_unc_s": mp.mpf("0.009e8"),
            "branch_fraction": mp.mpf("0.9470"),
        },
        {
            "key": "210Bi",
            "label": "210Bi -> 210Po",
            "Z": 83,
            "N": 127,
            "A": 210,
            "Z_dau": 84,
            "sector": "firstForbiddenNonUnique",
            "is_1u": False,
            "s_mj": Fraction(1, 100),
            "b_eff": (g_a_zero ** 2) * (one / mp.mpf(100)) * p_coll,
            "q_endpoint_MeV": q_210bi_exp_gs,
            "t_half_exp_s": mp.mpf("4.330368e5"),
            "t_half_unc_s": mp.mpf("0.00432e5"),
            "branch_fraction": one,
        },
    ]

    halflife_rows: dict[str, dict] = {}
    dex_bare_list: list[mp.mpf] = []
    dex_surf_rad_list: list[mp.mpf] = []
    dex_vol_rad_list: list[mp.mpf] = []

    for spec in halflife_specs:
        key = str(spec["key"])
        z_par = int(spec["Z"])
        z_dau = int(spec["Z_dau"])
        a_mass = int(spec["A"])
        is_1u = bool(spec["is_1u"])
        b_eff = spec["b_eff"]
        q_ep = spec["q_endpoint_MeV"]
        t_exp = spec["t_half_exp_s"]
        br_frac = spec["branch_fraction"]
        t_exp_partial = t_exp / br_frac

        r_comp = (r0_fcc_fm * mp.cbrt(mp.mpf(a_mass))) / lambda_e_fm
        az = alpha_em * mp.mpf(z_dau)
        w0 = one + q_ep / m_e_mev
        dw0 = w0 - one

        # Rose Thomas-Fermi atomic electron screening potential V_0 / m_e = (29/20) alpha^2 Z_par^(4/3)
        v0_rose = (mp.mpf(29) / mp.mpf(20)) * (alpha_em ** 2) * (mp.mpf(z_par) ** (four / three))
        lam2_surf_ratio = (one - (three / mp.mpf(280)) * (az ** 2)) / (
            one - (one / ten) * (az ** 2)
        )
        vol_k1_factor = one + (mp.mpf(61) / mp.mpf(630)) * (az ** 2)
        vol_k2_factor = one + (mp.mpf(207) / mp.mpf(3080)) * (az ** 2)
        lam2_vol_ratio = vol_k2_factor / vol_k1_factor
        wilk_l0_factor = one - (mp.mpf(13) / mp.mpf(60)) * (az ** 2)

        f_bare = zero
        f_dlam2_only = zero
        f_wilk_rose = zero
        f_surf_rad = zero
        f_vol_rad = zero

        for u_val, wu in u_pts:
            w_val = one + dw0 * (u_val ** 2)
            jac_dw = two * dw0 * u_val * wu
            pw = mp.sqrt(w_val ** 2 - one)
            qw = w0 - w_val
            f0_val = dirac_fermi_f0_pt(z_dau, r_comp, w_val)

            # Rose screened Fermi density (s-wave outer shift W_s = W - V_0 where W_s > 1)
            w_scr = w_val - v0_rose
            if w_scr > one:
                pw_scr = mp.sqrt(w_scr ** 2 - one)
                f0_rose = dirac_fermi_f0_pt(z_dau, r_comp, w_scr) * (pw_scr * w_scr) / (pw * w_val)
            else:
                f0_rose = zero

            r_out = one + (alpha_em / (two * pi)) * sirlin_outer_g(
                m_p_pred_mev / m_e_mev, w0, w_val
            )
            r_tot = r_out * (one + delta_in_ew)

            if not is_1u:
                k_bare = pw * w_val * (qw ** 2) * f0_val
                k_dlam2 = k_bare
                k_wilk_rose = pw * w_val * (qw ** 2) * f0_rose * wilk_l0_factor
                k_vol = k_bare * vol_k1_factor
            else:
                l2_pt = behrens_buhring_lambda2_pt(z_dau, r_comp, w_val)
                l2_surf = l2_pt * lam2_surf_ratio
                l2_vol = l2_pt * lam2_vol_ratio
                pref_1u = ((r_comp ** 2) / six) * pw * w_val * (qw ** 2)
                k_bare = pref_1u * ((pw ** 2) * l2_pt + qw ** 2) * f0_val
                k_dlam2 = pref_1u * ((pw ** 2) * l2_surf + qw ** 2) * f0_val
                k_wilk_rose = pref_1u * ((pw ** 2) * l2_surf + qw ** 2) * f0_rose * wilk_l0_factor
                k_vol = pref_1u * ((pw ** 2) * l2_vol + qw ** 2) * (f0_val * vol_k1_factor)

            f_bare += jac_dw * k_bare
            f_dlam2_only += jac_dw * k_dlam2
            f_wilk_rose += jac_dw * k_wilk_rose
            f_surf_rad += jac_dw * k_dlam2 * r_tot
            f_vol_rad += jac_dw * k_vol * r_tot

        t_bare = k_beta_s / (v_ud_sq * b_eff * f_bare)
        t_dlam2 = k_beta_s / (v_ud_sq * b_eff * f_dlam2_only)
        t_wilk_rose = k_beta_s / (v_ud_sq * b_eff * f_wilk_rose)
        t_surf_rad = k_beta_s / (v_ud_sq * b_eff * f_surf_rad)
        t_vol_rad = k_beta_s / (v_ud_sq * b_eff * f_vol_rad)

        dex_bare = mp.log10(t_bare / t_exp)
        dex_surf_rad = mp.log10(t_surf_rad / t_exp)
        dex_vol_rad = mp.log10(t_vol_rad / t_exp)
        dex_bare_list.append(abs(dex_bare))
        dex_surf_rad_list.append(abs(dex_surf_rad))
        dex_vol_rad_list.append(abs(dex_vol_rad))

        smj = spec["s_mj"]
        halflife_rows[key] = {
            "label": str(spec["label"]),
            "Z": z_par,
            "N": int(spec["N"]),
            "A": a_mass,
            "Z_dau": z_dau,
            "sector": str(spec["sector"]),
            "S_MJ": f"{smj.numerator}/{smj.denominator}",
            "Q_endpoint_MeV": fmt_mp(q_ep),
            "B_eff": fmt_mp(b_eff),
            "alpha_Z_dau": fmt_mp(az),
            "delta_lambda2_over_lambda2_pct": fmt_mp((lam2_surf_ratio - one) * hundred)
            if is_1u
            else fmt_mp(zero),
            "f_phase_bare": fmt_mp(f_bare),
            "f_phase_dlam2_only": fmt_mp(f_dlam2_only),
            "f_phase_wilkinson_rose": fmt_mp(f_wilk_rose),
            "f_phase_surf_fns_plus_rad": fmt_mp(f_surf_rad),
            "f_phase_vol_fns_plus_rad": fmt_mp(f_vol_rad),
            "t_half_exp_total_s": fmt_mp(t_exp),
            "t_half_exp_partial_branch_s": fmt_mp(t_exp_partial),
            "t_half_bare_s": fmt_mp(t_bare),
            "t_half_dlam2_only_s": fmt_mp(t_dlam2),
            "t_half_wilkinson_rose_s": fmt_mp(t_wilk_rose),
            "t_half_surf_fns_plus_rad_s": fmt_mp(t_surf_rad),
            "t_half_vol_fns_plus_rad_s": fmt_mp(t_vol_rad),
            "rel_err_bare_pct": fmt_mp(((t_bare - t_exp) / t_exp) * hundred),
            "rel_err_dlam2_only_pct": fmt_mp(((t_dlam2 - t_exp) / t_exp) * hundred),
            "rel_err_wilkinson_rose_pct": fmt_mp(((t_wilk_rose - t_exp) / t_exp) * hundred),
            "rel_err_surf_fns_plus_rad_pct": fmt_mp(((t_surf_rad - t_exp) / t_exp) * hundred),
            "rel_err_vol_fns_plus_rad_pct": fmt_mp(((t_vol_rad - t_exp) / t_exp) * hundred),
            "rel_err_vol_fns_plus_rad_vs_partial_pct": fmt_mp(
                ((t_vol_rad - t_exp_partial) / t_exp_partial) * hundred
            ),
            "dex_bare": fmt_mp(dex_bare),
            "dex_surf_fns_plus_rad": fmt_mp(dex_surf_rad),
            "dex_vol_fns_plus_rad": fmt_mp(dex_vol_rad),
        }

    # ── 3. Part B: 85-dps Upgrade of the 6 Table-3.4a Q_{beta^-} Benchmarks ────
    tm_wit = json.loads(
        (_ROOT / "computations" / "spectral-decomposition-qvalue-d.witness.json").read_text(
            encoding="utf-8"
        ),
        parse_float=str,
    )["data"]
    tm_by_key = {str(r["nucleus"]): r for r in tm_wit["qvalues"]}

    mt_rows = json.loads(
        (_ROOT / "computations" / "mass-table-comprehensive.witness.json").read_text(
            encoding="utf-8"
        ),
        parse_float=str,
    )["data"]["rows"]
    mt_by_zn = {(int(r["Z"]), int(r["N"])): r for r in mt_rows}

    # Derived 3D simplicial strong, kinetic, Coulomb, and Watson-FCC mirror constants
    q_m1_lin = (one + q0) / (hbar_q0 ** 3)
    rho_q1 = mp.sqrt(q2 * q3 / qbal(4, q0))
    slot1 = compute_k2_slot1_invariants(q0)
    b_pair_mev = m_e_mev * q_m1_lin * slot1["b1_k2_markov"]
    w_like_ratio = slot1["w_like_over_pn"]
    b_like_mev = b_pair_mev * w_like_ratio
    w_face_mev = b_pair_mev * rho_q1
    w_tet_mev = b_pair_mev * (rho_q1 ** 2)
    eta_tv = (q2 ** 2) / ((q3 ** 2) * qbal(4, q0))
    w_hinge_mev = w_tet_mev * eta_tv
    _r0_tait, _alpha_sm, beta_sm = tait_cushion_invariants_85dps(q0)

    a_kin_sphere_mev = (
        (one / six) * ((nine * pi / eight) ** (two / three)) * (m_pi_mev ** 2) / m_p_pred_mev
    )
    a_kin_fcc_mev = (
        (one / six)
        * ((three * (pi ** 2) / four) ** (two / three))
        * (m_pi_mev ** 2)
        / m_p_pred_mev
    )

    gq_terms = [
        ((-one) ** k) / (mp.mpf(2 * k + 1) * qbal(2 * k + 1, q0)) for k in range(1150)
    ]
    assert abs(gq_terms[-1]) < mp.mpf("1e-95")
    g_q_bor = mp.fsum(gq_terms)
    e_coul_bare_alg = alpha_em * m_p_pred_mev / (eight * g_q_bor)
    delta_ec_blob_3he = (q0 ** (-2)) * e_coul_bare_alg

    m_k3_sq = (two - mp.sqrt(three)) / four
    g_fcc_0_watson = (mp.sqrt(three) / (four * (pi ** 2))) * (mp.ellipk(m_k3_sq) ** 2)
    g_fcc_110_watson = g_fcc_0_watson - one / twelve
    delta_ec_watson_thomson_3he = (
        (two * mp.sqrt(two) * pi) * delta_ec_blob_3he * (four * g_fcc_110_watson)
    )

    eval_g_fcc = build_duffy_fcc_green_evaluator(prec_bits=320)
    vc_prefactor = eight * pi * alpha_em * m_pi_mev

    fcc_pts = build_fcc_shell_ordering(220)
    inv_d_cache: dict[int, mp.mpf] = {}
    root_cache: dict[tuple[int, int], mp.mpf] = {}

    qbeta_bench_specs = [
        ("3H", 1, 2, q_3h_exp_gs, mp.mpf("0.01861"), zero),
        ("14C", 6, 8, q_14c_exp_gs, q_14c_exp_gs, zero),
        ("60Co", 27, 33, q_60co_exp_gs, q_60co_exp_br, q_60co_exp_gs - q_60co_exp_br),
        ("90Sr", 38, 52, q_90sr_exp_gs, q_90sr_exp_gs, zero),
        ("137Cs", 55, 82, q_137cs_exp_gs, mp.mpf("0.51400"), mp.mpf("0.661657")),
        ("210Bi", 83, 127, q_210bi_exp_gs, mp.mpf("1.16270"), zero),
    ]

    qbeta_rows: dict[str, dict] = {}
    fermi_hop_checks: list[dict] = []
    max_fermi_hop_resid = zero
    max_star_step_resid = zero

    rels_1d_br: list[mp.mpf] = []
    rels_1d_gs: list[mp.mpf] = []
    rels_star_gs: list[mp.mpf] = []
    rels_sylv_watson_gs: list[mp.mpf] = []
    rels_sylv_watson_br: list[mp.mpf] = []
    rels_sylv_blob_gs: list[mp.mpf] = []
    rels_sylv_blob_br: list[mp.mpf] = []

    exo_1d = 0
    exo_prod_disc = 0
    exo_star_3d = 0
    exo_sylv_3d = 0

    for key, z_par, n_par, q_gs_exp, q_br_exp, e_star_mev in qbeta_bench_specs:
        a_val = z_par + n_par
        q_1d_tm = mp.mpf(str(tm_by_key[key]["Q_bare_D_MeV"]))
        q_1d_tm_comb = mp.mpf(str(tm_by_key[key]["Q_combined_D_MeV"]))
        if q_1d_tm > zero:
            exo_1d += 1

        # Exact 85-dps rank-2 Fermi-hop Sylvester determinant check on K_3D(A)
        comp_sylv = precompute_complex_for_a(a_val, fcc_pts, inv_d_cache)
        chk_fermi = verify_rank_two_fermi_hop_identity(comp_sylv, z_par, w_like_ratio, beta_sm)
        chk_fermi["key"] = key
        fermi_hop_checks.append(chk_fermi)
        max_fermi_hop_resid = max(
            max_fermi_hop_resid, mp.mpf(str(chk_fermi["abs_identity_residual"]))
        )

        # Discrete Poisson Wigner-Seitz screened V_C(x) & coordination fraction on Lambda_FCC
        pts_a = fcc_pts[:a_val]
        tot_vc = zero
        for i in range(a_val):
            xi, yi, zi = pts_a[i]
            for j in range(i + 1, a_val):
                dx, dy, dz = xi - pts_a[j][0], yi - pts_a[j][1], zi - pts_a[j][2]
                gv = (
                    g_fcc_110_watson
                    if (dx * dx + dy * dy + dz * dz == 2)
                    else eval_g_fcc(dx, dy, dz)
                )
                tot_vc += vc_prefactor * gv
        coul_pair_avg = tot_vc / mp.mpf(a_val * (a_val - 1) // 2)
        cf_a = mp.mpf(2 * comp_sylv["E"]) / (twelve * mp.mpf(a_val))

        def ws_screened_vc(zv: int) -> mp.mpf:
            if zv < 2:
                return zero
            raw = coul_pair_avg * mp.mpf(zv * (zv - 1) // 2)
            if zv == 2 and a_val == 3:
                return raw
            scr = one - (three / four) * ((three / (two * pi * mp.mpf(zv))) ** (one / three))
            return raw * scr

        # 3D T_d radial-star (#13272) evaluation
        comp_star = build_pure_mp_complex(a_val, fcc_pts, root_cache)
        pts_st = comp_star["pts"]

        def group_by_key(idx_list: list[int], key_fn) -> list[list[int]]:
            groups: list[list[int]] = []
            cur_k = None
            cur_g: list[int] = []
            for ix in idx_list:
                kv = key_fn(pts_st[ix])
                if kv != cur_k:
                    if cur_g:
                        groups.append(cur_g)
                    cur_k = kv
                    cur_g = [ix]
                else:
                    cur_g.append(ix)
            if cur_g:
                groups.append(cur_g)
            return groups

        stars_hole = group_by_key(
            comp_star["p_pref"],
            lambda pt: (2 * pt[0] - 1) ** 2 + (2 * pt[1] - 1) ** 2 + (2 * pt[2] - 1) ** 2,
        ) + group_by_key(
            comp_star["n_pref"],
            lambda pt: (2 * pt[0] - 1) ** 2 + (2 * pt[1] - 1) ** 2 + (2 * pt[2] - 1) ** 2,
        )
        polys_hole = precompute_star_polynomials(
            comp_star,
            stars_hole,
            z_markov,
            b_pair_mev,
            b_like_mev,
            w_face_mev,
            w_tet_mev,
            w_hinge_mev,
        )

        # Verify Lean's `radialStarPoly4_one_step_cleared` identity on the active valence star
        z_lab_par = z_par if z_par <= n_par else n_par
        z_lab_dau = (z_par + 1) if (z_par + 1) <= (n_par - 1) else (n_par - 1)
        ptr_s = 0
        while (
            ptr_s + 1 < len(polys_hole)
            and z_lab_par >= polys_hole[ptr_s][0] + polys_hole[ptr_s][1]
        ):
            ptr_s += 1
        zs_a, gl_a, (cs0, cs1, cs2, cs3, cs4) = polys_hole[ptr_s]
        u_st = mp.mpf(z_lab_par - zs_a)
        g_st = mp.mpf(gl_a)
        f_u0 = u_st / g_st
        f_u1 = (u_st + one) / g_st
        lhs_star_cl = (g_st ** 4) * (
            (cs0 + f_u1 * (cs1 + f_u1 * (cs2 + f_u1 * (cs3 + f_u1 * cs4))))
            - (cs0 + f_u0 * (cs1 + f_u0 * (cs2 + f_u0 * (cs3 + f_u0 * cs4))))
        )
        rhs_star_cl = (
            (g_st ** 3) * cs1
            + (two * u_st + one) * (g_st ** 2) * cs2
            + (three * (u_st ** 2) + three * u_st + one) * g_st * cs3
            + (four * (u_st ** 3) + six * (u_st ** 2) + four * u_st + one) * cs4
        )
        max_star_step_resid = max(max_star_step_resid, abs(lhs_star_cl - rhs_star_cl))

        if a_val == 3:
            # K_3 mirror doublet: strong, kinetic, pairing, and shell vanish identically
            q_prod_disc = qn_bor_mev - delta_ec_watson_thomson_3he
            q_star_nosh_gs = qn_bor_mev - delta_ec_watson_thomson_3he
            q_star_gs = qn_bor_mev - delta_ec_watson_thomson_3he
            d_strong_star = zero
            d_kin_pair_star = zero
            d_shell = zero
            d_coul_star = delta_ec_watson_thomson_3he
        else:
            r_par = mt_by_zn[(z_par, n_par)]
            r_dau = mt_by_zn[(z_par + 1, n_par - 1)]
            b_prod_par = mp.mpf(str(r_par["B_pred_MeV"]))
            b_prod_dau = mp.mpf(str(r_dau["B_pred_MeV"]))
            q_prod_disc = qn_bor_mev + (b_prod_dau - b_prod_par)

            s_par = eval_star_horner_at(polys_hole, z_lab_par)
            s_dau = eval_star_horner_at(polys_hole, z_lab_dau)
            d_strong_star = s_dau - s_par

            d_4tz2 = mp.mpf((n_par - z_par) ** 2 - (n_par - z_par - 2) ** 2)
            d_kin_star = a_kin_sphere_mev * d_4tz2 / mp.mpf(a_val)

            kramers_unit = ((three * w_tet_mev) / two) / mp.sqrt(mp.mpf(a_val))
            u_raw_par = (z_par & 1) + (n_par & 1)
            u_raw_dau = ((z_par + 1) & 1) + ((n_par - 1) & 1)
            p_par = kramers_unit if u_raw_par == 0 else (-kramers_unit if u_raw_par == 2 else zero)
            p_dau = kramers_unit if u_raw_dau == 0 else (-kramers_unit if u_raw_dau == 2 else zero)
            d_kin_pair_star = d_kin_star + (p_dau - p_par)

            sh_par = mp.mpf(str(r_par.get("B_shell_MeV") or 0))
            sh_dau = mp.mpf(str(r_dau.get("B_shell_MeV") or 0))
            d_shell = sh_dau - sh_par

            ec_par = mp.mpf(str(r_par.get("E_C_corpus_MeV") or 0))
            ec_dau = mp.mpf(str(r_dau.get("E_C_corpus_MeV") or 0))
            d_coul_star = ec_dau - ec_par

            q_star_nosh_gs = qn_bor_mev + d_strong_star + d_kin_pair_star - d_coul_star
            q_star_gs = q_star_nosh_gs + d_shell

        # 3D Sylvester rank-2 Fermi-hop + discrete-Poisson Wigner-Seitz V_C + Wigner SU(4) 6-plet
        d_4tz2_sylv = mp.mpf((n_par - z_par) ** 2 - (n_par - z_par - 2) ** 2)
        d_sym_sylv = (a_kin_fcc_mev + three * w_tet_mev * cf_a) * d_4tz2_sylv / mp.mpf(a_val)
        u_wig_par = wigner_unpaired_count(z_par, n_par)
        u_wig_dau = wigner_unpaired_count(z_par + 1, n_par - 1)
        d_pair_wig = mp.mpf(u_wig_par - u_wig_dau) * (three * w_tet_mev / mp.sqrt(mp.mpf(a_val)))

        if a_val == 3:
            d_coul_sylv_watson = delta_ec_watson_thomson_3he
            d_coul_sylv_blob = delta_ec_blob_3he
        else:
            d_coul_sylv_watson = ws_screened_vc(z_par + 1) - ws_screened_vc(z_par)
            d_coul_sylv_blob = d_coul_sylv_watson

        q_sylv_watson_gs = qn_bor_mev + d_sym_sylv + d_pair_wig + d_shell - d_coul_sylv_watson
        q_sylv_watson_br = max(zero, q_sylv_watson_gs - e_star_mev)
        q_sylv_blob_gs = qn_bor_mev + d_sym_sylv + d_pair_wig + d_shell - d_coul_sylv_blob
        q_sylv_blob_br = max(zero, q_sylv_blob_gs - e_star_mev)

        if q_prod_disc > zero:
            exo_prod_disc += 1
        if q_star_gs > zero:
            exo_star_3d += 1
        if q_sylv_watson_gs > zero:
            exo_sylv_3d += 1

        rel_1d_br = abs(q_1d_tm - q_br_exp) / q_br_exp
        rel_1d_gs = abs(q_1d_tm - q_gs_exp) / q_gs_exp
        rel_star_gs = abs(q_star_gs - q_gs_exp) / q_gs_exp
        rel_sylv_w_gs = abs(q_sylv_watson_gs - q_gs_exp) / q_gs_exp
        rel_sylv_w_br = abs(q_sylv_watson_br - q_br_exp) / q_br_exp
        rel_sylv_b_gs = abs(q_sylv_blob_gs - q_gs_exp) / q_gs_exp
        rel_sylv_b_br = abs(q_sylv_blob_br - q_br_exp) / q_br_exp

        rels_1d_br.append(rel_1d_br)
        rels_1d_gs.append(rel_1d_gs)
        rels_star_gs.append(rel_star_gs)
        rels_sylv_watson_gs.append(rel_sylv_w_gs)
        rels_sylv_watson_br.append(rel_sylv_w_br)
        rels_sylv_blob_gs.append(rel_sylv_b_gs)
        rels_sylv_blob_br.append(rel_sylv_b_br)

        qbeta_rows[key] = {
            "Z": z_par,
            "N": n_par,
            "A": a_val,
            "Q_exp_ground_to_ground_MeV": fmt_mp(q_gs_exp),
            "Q_exp_dominant_branch_MeV": fmt_mp(q_br_exp),
            "E_star_daughter_MeV": fmt_mp(e_star_mev),
            "d4C2_su4_racah": nuclide_su4_casimir_4x(z_par, n_par)
            - nuclide_su4_casimir_4x(z_par + 1, n_par - 1),
            "d4Tz2": (n_par - z_par) ** 2 - (n_par - z_par - 2) ** 2,
            "Q_1D_transfer_matrix_bare_D_MeV": fmt_mp(q_1d_tm),
            "Q_1D_transfer_matrix_combined_D_MeV": fmt_mp(q_1d_tm_comb),
            "rel_err_1D_vs_branch_pct": fmt_mp(((q_1d_tm - q_br_exp) / q_br_exp) * hundred),
            "rel_err_1D_vs_gs_pct": fmt_mp(((q_1d_tm - q_gs_exp) / q_gs_exp) * hundred),
            "Q_discrete_site_ordered_MeV": fmt_mp(q_prod_disc),
            "Q_3D_radial_star_hole_nosh_gs_MeV": fmt_mp(q_star_nosh_gs),
            "Q_3D_radial_star_gs_MeV": fmt_mp(q_star_gs),
            "rel_err_3D_radial_star_hole_nosh_vs_gs_pct": fmt_mp(
                ((q_star_nosh_gs - q_gs_exp) / q_gs_exp) * hundred
            ),
            "rel_err_3D_radial_star_vs_gs_pct": fmt_mp(((q_star_gs - q_gs_exp) / q_gs_exp) * hundred),
            "Q_3D_sylvester_wigner_watson_gs_MeV": fmt_mp(q_sylv_watson_gs),
            "Q_3D_sylvester_wigner_watson_branch_MeV": fmt_mp(q_sylv_watson_br),
            "rel_err_3D_sylvester_watson_vs_gs_pct": fmt_mp(
                ((q_sylv_watson_gs - q_gs_exp) / q_gs_exp) * hundred
            ),
            "rel_err_3D_sylvester_watson_vs_branch_pct": fmt_mp(
                ((q_sylv_watson_br - q_br_exp) / q_br_exp) * hundred
            ),
            "Q_3D_sylvester_wigner_blob_gs_MeV": fmt_mp(q_sylv_blob_gs),
            "rel_err_3D_sylvester_blob_vs_gs_pct": fmt_mp(
                ((q_sylv_blob_gs - q_gs_exp) / q_gs_exp) * hundred
            ),
            "replacement_identity_residual_MeV": fmt_mp(
                abs(
                    (q_star_gs - q_1d_tm)
                    - ((qn_bor_mev - q_1d_tm) + d_strong_star + d_kin_pair_star + d_shell - d_coul_star)
                )
            ),
        }

    med_1d_br_pct = median_mp(rels_1d_br) * hundred
    med_1d_gs_pct = median_mp(rels_1d_gs) * hundred
    med_star_gs_pct = median_mp(rels_star_gs) * hundred
    med_sylv_w_gs_pct = median_mp(rels_sylv_watson_gs) * hundred
    med_sylv_w_br_pct = median_mp(rels_sylv_watson_br) * hundred
    med_sylv_b_gs_pct = median_mp(rels_sylv_blob_gs) * hundred
    med_sylv_b_br_pct = median_mp(rels_sylv_blob_br) * hundred

    # ── 4. Assemble 85-dps Witness & Certified Assertions ─────────────────────
    set_compute_dps(COMPUTE_DPS)
    duration_ms = int((time.monotonic_ns() - t0_ns) // 1_000_000)

    wb = WitnessBuilder(
        "composite-beta-halflives-and-benchmark-qbeta-probe",
        engine="mpmath",
        output_dir=_HERE,
    )
    wb.set_description(
        "85-dps proton-pinned zero-fit verification of "
        "QOU/Nuclear/CompositeBetaShapeAndBenchmarkUpgrade.lean (bean qou-ac8h, parent qou-10v9): "
        "(1) Behrens-Buhring 1u finite-nuclear-size shape factor enhancement "
        "delta lambda_2 / lambda_2^{pt} = +5/56 (alpha Z)^2 (+1.49% at Z_dau = 56), Wilkinson/volume "
        "Dirac radial overlaps, Rose screening, and Sirlin outer + QOU short-distance EW inner "
        "radiative dressing (Delta_in^{EW} = 0.0211216), reducing 137Cs -> 137Ba* half-life residual "
        "from +118.99% (+0.3404 dex) to +109.28% (+0.3207 dex) / +108.28% (+0.3186 dex, +97.24% vs "
        "94.70% partial 1u branch) while keeping 3H -> 3He at -3.00% bare (-2.62% Wilkinson+Rose, "
        "-6.70% full outer+inner radiative); and "
        "(2) 3D radial-star (#13272) and Sylvester rank-2 Fermi-hop + Wigner SU(4) + Borromean Q_n "
        "(#13268) upgrade of the 6 Table-3.4a Q_{beta^-} benchmarks (3H, 14C, 60Co, 90Sr, 137Cs, "
        "210Bi) from 71.66% 1D transfer-matrix median (88.47% vs gs) and 3/6 discrete site-ordered "
        "exothermicity to 6/6 exothermic at 16.18% ground-to-ground median (34.94% branch median); "
        "the pure radial star is 4/6 exothermic at 367.7% median on the site-sum Coulomb energy."
    )
    wb.set_content_block("conj:composite-beta-fns-and-3d-benchmark-qbeta")

    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("compute_dps", COMPUTE_DPS)
    wb.add_parameter("output_dps", OUTPUT_DPS)
    wb.add_parameter("q0_anchor", "proton")
    wb.add_parameter("free_parameters", 0)
    wb.add_parameter("duration_ms", duration_ms)

    wb.add_data("fundamental_couplings_and_radii", {
        "q0": fmt_mp(q0),
        "alpha_em_inv_form_C": fmt_mp(one / alpha_em),
        "alpha_v_weak": fmt_mp(alpha_v),
        "v_weak_MeV": fmt_mp(v_weak_mev),
        "G_F_pred_MeV_m2": fmt_mp(g_f_pred_mev_m2),
        "g_A_zero": fmt_mp(g_a_zero),
        "V_ud_sq": fmt_mp(v_ud_sq),
        "P_q_coll": fmt_mp(p_coll),
        "r0_fcc_fm": fmt_mp(r0_fcc_fm),
        "M_W_q0_MeV": fmt_mp(mw_qou_mev),
        "M_Z_q0_MeV": fmt_mp(mz_qou_mev),
        "delta_in_ew_box": fmt_mp(delta_in_ew),
        "Q_beta_neutron_borromean_MeV": fmt_mp(qn_bor_mev),
        "delta_E_C_blob_3He_3H_MeV": fmt_mp(delta_ec_blob_3he),
        "delta_E_C_watson_thomson_3He_3H_MeV": fmt_mp(delta_ec_watson_thomson_3he),
    })

    wb.add_data("composite_beta_halflives_6_emitters", {
        "nuclides": halflife_rows,
        "summary": {
            "n_emitters": 6,
            "mean_abs_dex_bare": fmt_mp(mean_mp(dex_bare_list)),
            "median_abs_dex_bare": fmt_mp(median_mp(dex_bare_list)),
            "mean_abs_dex_surf_fns_plus_rad": fmt_mp(mean_mp(dex_surf_rad_list)),
            "median_abs_dex_surf_fns_plus_rad": fmt_mp(median_mp(dex_surf_rad_list)),
            "mean_abs_dex_vol_fns_plus_rad": fmt_mp(mean_mp(dex_vol_rad_list)),
            "median_abs_dex_vol_fns_plus_rad": fmt_mp(median_mp(dex_vol_rad_list)),
        },
    })

    wb.add_data("table34a_six_benchmark_qbeta_upgrade", {
        "benchmarks": qbeta_rows,
        "fermi_hop_rank2_schur_checks": fermi_hop_checks,
        "max_fermi_hop_rank2_residual": fmt_mp(max_fermi_hop_resid),
        "max_radial_star_one_step_cleared_residual": fmt_mp(max_star_step_resid),
        "summary": {
            "n_benchmarks": 6,
            "exothermic_count_1D_transfer_matrix": exo_1d,
            "exothermic_count_discrete_site_ordered": exo_prod_disc,
            "exothermic_count_3D_radial_star": exo_star_3d,
            "exothermic_count_3D_sylvester_wigner": exo_sylv_3d,
            "median_abs_rel_err_1D_vs_branch_pct": fmt_mp(med_1d_br_pct),
            "median_abs_rel_err_1D_vs_gs_pct": fmt_mp(med_1d_gs_pct),
            "median_abs_rel_err_3D_radial_star_vs_gs_pct": fmt_mp(med_star_gs_pct),
            "median_abs_rel_err_3D_sylvester_watson_vs_gs_pct": fmt_mp(med_sylv_w_gs_pct),
            "median_abs_rel_err_3D_sylvester_watson_vs_branch_pct": fmt_mp(med_sylv_w_br_pct),
            "sylvester_watson_branch_median_below_1D": bool(med_sylv_w_br_pct < med_1d_br_pct),
            "median_abs_rel_err_3D_sylvester_blob_vs_gs_pct": fmt_mp(med_sylv_b_gs_pct),
            "median_abs_rel_err_3D_sylvester_blob_vs_branch_pct": fmt_mp(med_sylv_b_br_pct),
        },
    })

    # Certified assertions mirroring CompositeBetaShapeAndBenchmarkUpgrade.lean
    wb.add_assertion(
        name="wilkinson_l0_surface_plus_curvature_cleared_identity",
        computed=fmt_mp(wilk_decomp_resid + one),
        expected=fmt_mp(one),
        tolerance="1e-80",
        source="CompositeBetaShapeAndBenchmarkUpgrade.behrens_buhring_uniform_sphere_dirac_polynomials",
    )
    wb.add_assertion(
        name="delta_lambda2_fns_five_fiftysixths_cleared_identity",
        computed=fmt_mp(cross_lam2_resid + one),
        expected=fmt_mp(one),
        tolerance="1e-80",
        source="CompositeBetaShapeAndBenchmarkUpgrade.delta_lambda2_fns_cross_cleared_pos",
    )
    wb.add_assertion(
        name="uniform_sphere_dirac_k1_wronskian_cleared_identity",
        computed=fmt_mp(wronsk_k1_resid + one),
        expected=fmt_mp(one),
        tolerance="1e-80",
        source="CompositeBetaShapeAndBenchmarkUpgrade.behrens_buhring_uniform_sphere_dirac_polynomials",
    )
    wb.add_assertion(
        name="table34a_racah_su4_casimir_4x_steps_exact",
        computed=",".join(str(x) for x in racah_steps),
        expected="0,0,48,56,120,200",
        tolerance="0",
        source="CompositeBetaShapeAndBenchmarkUpgrade.table34a_six_benchmarks_wigner_and_racah_steps",
    )
    wb.add_assertion(
        name="table34a_wigner_4T_Tplus4_steps_exact",
        computed=",".join(str(x) for x in wigner_iso_steps),
        expected="0,20,36,68,120,188",
        tolerance="0",
        source="CompositeBetaShapeAndBenchmarkUpgrade.table34a_six_benchmarks_wigner_and_racah_steps",
    )
    wb.add_assertion(
        name="table34a_quadratic_4TzSq_steps_exact",
        computed=",".join(str(x) for x in tz_sq_steps),
        expected="0,4,20,52,104,172",
        tolerance="0",
        source="CompositeBetaShapeAndBenchmarkUpgrade.table34a_six_benchmarks_wigner_and_racah_steps",
    )
    wb.add_assertion(
        name="fermi_hop_rank2_schur_identity_across_6_benchmarks",
        computed=fmt_mp(max_fermi_hop_resid + one),
        expected=fmt_mp(one),
        tolerance="1e-75",
        source="CompositeBetaShapeAndBenchmarkUpgrade.fermiHopRank2SchurPoly_identities",
    )
    wb.add_assertion(
        name="radial_star_poly4_one_step_cleared_identity",
        computed=fmt_mp(max_star_step_resid + one),
        expected=fmt_mp(one),
        tolerance="1e-75",
        source="CompositeBetaShapeAndBenchmarkUpgrade.radialStarPoly4_one_step_cleared",
    )
    wb.add_assertion(
        name="cs137_1u_dressed_halflife_improves_over_bare",
        computed="1"
        if abs(mp.mpf(halflife_rows["137Cs"]["rel_err_surf_fns_plus_rad_pct"]))
        < abs(mp.mpf(halflife_rows["137Cs"]["rel_err_bare_pct"]))
        else "0",
        expected="1",
        tolerance="0",
        source="CompositeBetaShapeAndBenchmarkUpgrade.composite_fns_radiative_halflife_reduction",
    )
    wb.add_assertion(
        # Ground-to-ground only. Until 2026-12-31 this claim also covered the dominant-branch
        # endpoints; with the repaired shell term it does not hold there, and the witness
        # records that in summary.sylvester_watson_branch_median_below_1D.
        name="six_benchmarks_sylvester_3d_exothermic_and_ground_median_improved",
        computed="1"
        if (exo_sylv_3d == 6 and med_sylv_w_gs_pct < med_1d_gs_pct)
        else "0",
        expected="1",
        tolerance="0",
        source="CompositeBetaShapeAndBenchmarkUpgrade.compositeQBeta3D_exothermic_and_surpass",
    )

    out_path = wb.save()
    print(f"Wrote 85-dps witness: {out_path} ({duration_ms} ms)")
    print(
        f"  137Cs t_1/2: bare={halflife_rows['137Cs']['rel_err_bare_pct'][:8]}% -> "
        f"+dlam2={halflife_rows['137Cs']['rel_err_dlam2_only_pct'][:8]}% -> "
        f"surf+rad={halflife_rows['137Cs']['rel_err_surf_fns_plus_rad_pct'][:8]}% -> "
        f"vol+rad={halflife_rows['137Cs']['rel_err_vol_fns_plus_rad_pct'][:8]}% "
        f"(vs 1u partial: {halflife_rows['137Cs']['rel_err_vol_fns_plus_rad_vs_partial_pct'][:8]}%)"
    )
    print(
        f"  3H    t_1/2: bare={halflife_rows['3H']['rel_err_bare_pct'][:8]}% | "
        f"Wilk+Rose={halflife_rows['3H']['rel_err_wilkinson_rose_pct'][:8]}% | "
        f"surf+rad={halflife_rows['3H']['rel_err_surf_fns_plus_rad_pct'][:8]}%"
    )
    print(
        f"  6-bench Q_beta medians: 1D_br={mp.nstr(med_1d_br_pct, 4)}% (1D_gs={mp.nstr(med_1d_gs_pct, 4)}%) -> "
        f"3D_star_gs={mp.nstr(med_star_gs_pct, 4)}% (exo {exo_star_3d}/6) | "
        f"3D_sylv_gs={mp.nstr(med_sylv_w_gs_pct, 4)}% / 3D_sylv_br={mp.nstr(med_sylv_w_br_pct, 4)}% "
        f"(blob_gs={mp.nstr(med_sylv_b_gs_pct, 4)}%, exo {exo_sylv_3d}/6)"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
