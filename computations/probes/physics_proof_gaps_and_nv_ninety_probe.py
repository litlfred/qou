#!/usr/bin/env python3
"""85-dps strictly proton-pinned verification probe for Beans `qou-ijoi` & `qou-lyp3`:
  1. `qou-ijoi` (12 physics-tied proof gaps): Convention-D quark transfer-matrix traced volumes
     `V_hat_D(uud)` and `V_hat_D(udd)` (`neutron_proton_splitting` closed-form port), `H_2(q)`
     bare vs `B_3`-dressed Markov-trace kernel disjointness (`atomic_lp_stability`),
     noncommutative `H_3(q)` figure-eight `(sigma_1 sigma_2^-1)^2` normal form in the `(2,1)`
     Specht irrep (`lepton-mass-tower-canonical`), and `T(2,8)` / Madelung shell closures.
  2. `qou-lyp3` (`n-v-tower-depth-ninety`): three-way Bring/EM `90` coincidence, integer-depth
     `L = 90` uniqueness at proton-pinned `q_0^{(p)}`, and reconciliation of the legacy
     `N_v^{(0)} = 120 q_0^{90}` leading-order ansatz (`-5805.8 ppm`) with the modern
     `ElectroweakConditionalDischarge` cubic fixed point (`-29.37 ppb`, `-0.11 sigma`).

Discipline (STRICT):
  - `WORK_DPS = 115`, `OUT_DPS = 85`, `q0Anchor = "proton"` (`q_at(115)`), muon pin on hold;
  - Zero `float64` (`perf_counter_ns()` integer timings, `Fraction` exact rationals, `mpmath` 115-dps);
  - Zero inline CODATA / PDG / AME literals (`qou_substrate.codata.codata` exclusively);
  - Zero fitting (`selectedCandidate = "none"`, `NO FITTING EXCEPT CAL-1/2/3`).
"""

from __future__ import annotations

from fractions import Fraction
from pathlib import Path
import sys
import time

_THIS = Path(__file__).resolve()
_ROOT = _THIS.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "computations",
    _ROOT / "computations" / "substrate",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import mpmath as mp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 115
OUT_DPS = 85
set_compute_dps(WORK_DPS)
mp.mp.dps = WORK_DPS


def fmt85(val: mp.mpf) -> str:
    return mp.nstr(val, OUT_DPS, strip_zeros=False)


def _frac_to_mpf(fr: Fraction) -> mp.mpf:
    return mp.mpf(fr.numerator) / mp.mpf(fr.denominator)


def _qbal_mpf(q: mp.mpf, n: int) -> mp.mpf:
    return (mp.power(q, n) - mp.power(q, -n)) / (q - 1 / q)


def _mat2_mul(a: list[list[mp.mpf]], b: list[list[mp.mpf]]) -> list[list[mp.mpf]]:
    return [
        [a[0][0] * b[0][0] + a[0][1] * b[1][0], a[0][0] * b[0][1] + a[0][1] * b[1][1]],
        [a[1][0] * b[0][0] + a[1][1] * b[1][0], a[1][0] * b[0][1] + a[1][1] * b[1][1]],
    ]


def _mat2_norm1(a: list[list[mp.mpf]]) -> mp.mpf:
    return abs(a[0][0]) + abs(a[0][1]) + abs(a[1][0]) + abs(a[1][1])


def main() -> int:
    t_start_ns = time.perf_counter_ns()

    # 1. Read CODATA-2022 benchmarks exclusively via qou_substrate.codata (zero inline literals)
    c_me = codata("electron mass energy equivalent in MeV")
    c_mp = codata("proton mass energy equivalent in MeV")
    c_mn = codata("neutron mass energy equivalent in MeV")
    c_gf = codata("Fermi coupling constant")

    me_mev = c_me.value
    mp_mev = c_mp.value
    mn_mev = c_mn.value
    gf_gev2 = c_gf.value
    gf_unc = c_gf.uncertainty or mp.mpf(0)

    # Experimental weak scale v_exp (MeV) from G_F = 1 / (sqrt(2) * v^2)
    v_exp_mev = mp.mpf(1000) / mp.sqrt(mp.sqrt(2) * gf_gev2)
    v_exp_rel_unc = mp.mpf("0.5") * (gf_unc / gf_gev2)
    ratio_ve_exp = v_exp_mev / me_mev

    # 2. Proton-pinned q0 (115-dps working precision)
    q0 = q_at(WORK_DPS)
    h0 = q0 - 1 / q0
    hbar_q0 = 1 - 1 / q0
    pi_mp = mp.pi
    catalan_g = mp.catalan

    # 3. Convention-D quark transfer-matrix traced volumes (qou-ijoi: neutron_proton_splitting port)
    z_d = (q0**3) / (q0**2 + 1)

    def _transfer(c_val: mp.mpf, d_val: mp.mpf) -> list[list[mp.mpf]]:
        return [[c_val * h0 + d_val, c_val], [c_val, d_val]]

    m0_uud = _mat2_mul(_transfer(mp.mpf(1), mp.mpf(0)), _transfer(mp.mpf(1), -h0 / 2))
    m1_uud = _transfer(mp.mpf(1), -h0 / 2)
    v_uud_transfer = (z_d * m0_uud[1][0] + m0_uud[1][1]) * (z_d * m1_uud[1][0] + m1_uud[1][1])
    v_uud_closed = ((q0**4 + q0**2 + 2) * (q0**4 + 1)) / (4 * q0 * ((q0**2 + 1) ** 2))

    m0_udd = _mat2_mul(_transfer(mp.mpf(1), -h0 / 2), _transfer(mp.mpf(1), -h0 / 2))
    m1_udd = _transfer(mp.mpf(1), -h0)
    v_udd_transfer = (z_d * m0_udd[1][0] + m0_udd[1][1]) * (z_d * m1_udd[1][0] + m1_udd[1][1])
    v_udd_closed = (q0**2 + 1) / (4 * (q0**3))

    uud_closed_err = abs(v_uud_transfer - v_uud_closed)
    udd_closed_err = abs(v_udd_transfer - v_udd_closed)

    phi_uud = mp.log(v_uud_closed)
    phi_udd = mp.log(v_udd_closed)
    delta_phi_d = abs(phi_udd - phi_uud)
    delta_m_np_model = (mp.mpf(8) * catalan_g * me_mev) * delta_phi_d
    delta_m_np_exp = mn_mev - mp_mev

    # Check Lean's certified 2e-15 LawvereCut.Cut Q brackets for V_D(uud) & V_D(udd)
    d15 = 10**15
    uud_cut_lo = Fraction(540702540575408, d15)
    uud_cut_hi = Fraction(540702540575410, d15)
    udd_cut_lo = Fraction(408037997876293, d15)
    udd_cut_hi = Fraction(408037997876295, d15)

    # 4. H_2(q) bare vs B_3-dressed Markov-trace kernel disjointness (qou-ijoi: atomic_lp_stability)
    u_s_bare_norm = (q0**2) / (q0**2 + 1)
    u_a_bare_norm = mp.mpf(1) / (q0**2 + 1)
    bare_pairing_at_ann = (1 / q0) * u_s_bare_norm - q0 * u_a_bare_norm
    dressed_pairing_at_ann = (q0 ** (-5)) * u_s_bare_norm - (q0**5) * u_a_bare_norm
    vandermonde_expected = -q0 * (q0**4 - q0 ** (-4)) / (q0**2 + 1)
    vandermonde_err = abs(dressed_pairing_at_ann - vandermonde_expected)

    # 5. Noncommutative H_3(q0) 2x2 standard irrep (2,1) check of figure-eight (sigma_1 * sigma_2^-1)^2
    # Standard 2D Specht/Hoefsmit representation of H_3(q0):
    # sigma_1 = [[q0, 0], [0, -1/q0]], sigma_2 = 1/[2]_q * [[-1/q0, sqrt(...)], [sqrt(...), q0]]
    # Or lower-triangular rational representation: sigma_1 = [[q0, 0], [1, -1/q0]], sigma_2 = [[-1/q0, q0], [0, q0]]!
    # Check: tr(sigma_1) = h0, det(sigma_1) = -1 => sigma_1^2 = h0*sigma_1 + I!
    # tr(sigma_2) = h0, det(sigma_2) = -1 => sigma_2^2 = h0*sigma_2 + I!
    # Check braid relation sigma_1*sigma_2*sigma_1 == sigma_2*sigma_1*sigma_2:
    sig1 = [[q0, mp.mpf(0)], [mp.mpf(1), -1 / q0]]
    sig2 = [[-1 / q0, mp.mpf(1)], [mp.mpf(0), q0]]
    braid_lhs = _mat2_mul(_mat2_mul(sig1, sig2), sig1)
    braid_rhs = _mat2_mul(_mat2_mul(sig2, sig1), sig2)
    braid_rel_err = _mat2_norm1(
        [[braid_lhs[i][j] - braid_rhs[i][j] for j in range(2)] for i in range(2)]
    )
    comm_diff = _mat2_norm1(
        [
            [_mat2_mul(sig1, sig2)[i][j] - _mat2_mul(sig2, sig1)[i][j] for j in range(2)]
            for i in range(2)
        ]
    )

    sig2_inv = [[sig2[0][0] - h0, sig2[0][1]], [sig2[1][0], sig2[1][1] - h0]]
    prod_1_2inv = _mat2_mul(sig1, sig2_inv)
    fe_lhs = _mat2_mul(prod_1_2inv, prod_1_2inv)
    s2_s1 = _mat2_mul(sig2, sig1)
    s1_s2 = _mat2_mul(sig1, sig2)
    fe_rhs = [
        [
            s2_s1[i][j]
            - (h0**2) * s1_s2[i][j]
            - h0 * sig2[i][j]
            + (h0**3) * sig1[i][j]
            + (h0**2 if i == j else mp.mpf(0))
            for j in range(2)
        ]
        for i in range(2)
    ]
    fe_noncomm_err = _mat2_norm1([[fe_lhs[i][j] - fe_rhs[i][j] for j in range(2)] for i in range(2)])

    # 6. qou-lyp3: L = 90 integer-depth minimizer & modern EW Bring-Schwinger fixed-point bridge
    # Modern EW fixed-point Nv_mp = v_model / m_p (ElectroweakConditionalDischarge):
    ew_tree = (
        (q0 / 2)
        * _qbal_mpf(q0, 2)
        * _qbal_mpf(q0, 4)
        * _qbal_mpf(q0, 6)
        * _qbal_mpf(q0, 8)
    )
    ew_zero_mode = mp.mpf(1) / pi_mp
    ew_t0 = ew_tree + ew_zero_mode
    ew_hab = (q0 + 1 / q0) / (mp.mpf(8) * pi_mp)
    ew_ch = (hbar_q0**2) * ew_hab

    # Solve N^3 - T*N^2 + H*N - cH = 0 for N = v_model / m_p
    nv_mp = ew_t0 - ew_hab / ew_t0
    for _ in range(30):
        f_nv = (nv_mp**3) - ew_t0 * (nv_mp**2) + ew_hab * nv_mp - ew_ch
        df_nv = 3 * (nv_mp**2) - 2 * ew_t0 * nv_mp + ew_hab
        nv_mp = nv_mp - f_nv / df_nv

    mp_over_me = mp_mev / me_mev
    r_ve_model = nv_mp * mp_over_me  # v_model / m_e
    v_model_mev = nv_mp * mp_mev
    ew_cubic_ppb = (v_model_mev - v_exp_mev) / v_exp_mev * (mp.mpf(10) ** 9)
    ew_cubic_sigma = ((v_model_mev - v_exp_mev) / v_exp_mev) / v_exp_rel_unc

    lo_89 = mp.mpf(40) * (q0**89)
    lo_90 = mp.mpf(40) * (q0**90)
    lo_91 = mp.mpf(40) * (q0**91)
    rel_89 = (lo_89 - r_ve_model) / r_ve_model
    rel_90 = (lo_90 - r_ve_model) / r_ve_model
    rel_91 = (lo_91 - r_ve_model) / r_ve_model

    elapsed_ns = time.perf_counter_ns() - t_start_ns

    wb = (
        WitnessBuilder(
            "physics-proof-gaps-and-nv-ninety-probe",
            engine="mpmath+fractions",
            output_dir=_THIS.parent,
        )
        .set_description(
            "85-dps strictly proton-pinned verification for Beans qou-ijoi (12 physics-tied proof "
            "gaps: Convention-D quark traced volumes, H_2 bare/dressed kernel disjointness, "
            "noncommutative H_3 figure-eight normal form) and qou-lyp3 (tower depth L=90 "
            "three-way Bring/EM coincidence, integer-depth uniqueness, & EW cubic bridge)."
        )
        .set_audit_only("docs/audits/2026-11-28-drain-ijoi-physics-sorry-and-lyp3.md")
    )
    wb.add_parameter("q0", fmt85(q0))
    wb.add_parameter("compute_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("selectedCandidate", "none")

    wb.add_assertion(
        "convention_d_quark_transfer_matches_closed_form_to_105_dps",
        computed=fmt85(max(uud_closed_err, udd_closed_err)),
        expected="0",
        tolerance="1e-105",
        source="PhysicsProofGapsClosure.conventionD_quark_traced_volumes_closed_form",
    )
    wb.add_assertion(
        "convention_d_quark_volumes_inside_2e15_lawvere_cuts_and_ordered",
        computed="1"
        if (
            _frac_to_mpf(uud_cut_lo) < v_uud_closed < _frac_to_mpf(uud_cut_hi)
            and _frac_to_mpf(udd_cut_lo) < v_udd_closed < _frac_to_mpf(udd_cut_hi)
            and mp.mpf(0) < v_udd_closed < v_uud_closed < mp.mpf(1)
        )
        else "0",
        expected="1",
        tolerance="0.1",
        source="PhysicsProofGapsClosure.conventionD_quark_volumes_proton_cuts_certified",
    )
    wb.add_assertion(
        "h2_bare_annihilator_nonvanishing_on_dressed_channel",
        computed=fmt85(max(abs(bare_pairing_at_ann), vandermonde_err)),
        expected="0",
        tolerance="1e-105",
        source="PhysicsProofGapsClosure.h2_no_normalized_simultaneous_annihilator",
    )
    wb.add_assertion(
        "hecke_h3_noncomm_irrep_satisfies_braid_and_figure_eight_normal_form",
        computed=fmt85(max(braid_rel_err, fe_noncomm_err)),
        expected="0",
        tolerance="1e-105",
        source="PhysicsProofGapsClosure.hecke_h3_figure_eight_reduction_noncomm (with non-commuting 2D H_3(q_0) matrices)",
    )
    wb.add_assertion(
        "hecke_h3_2d_irrep_genuinely_noncommutative_at_proton_q0",
        computed="1" if comm_diff > mp.mpf("0.5") else "0",
        expected="1",
        tolerance="0.1",
        source="||sigma_1 sigma_2 - sigma_2 sigma_1||_1 > 0.5 at q_0^{(p)}",
    )
    wb.add_assertion(
        "nv_ninety_unique_integer_depth_within_5pct_at_proton_q0",
        computed="1"
        if (
            abs(rel_90) < mp.mpf("0.006")
            and rel_89 < mp.mpf("-0.10")
            and rel_91 > mp.mpf("0.10")
            and mp.mpf(481839) < r_ve_model < mp.mpf(481841)
        )
        else "0",
        expected="1",
        tolerance="0.1",
        source="NVTowerDepthNinetyBridge.ninety_unique_integer_depth_proton_q0",
    )

    wb.add_data(
        "convention_d_quark_traced_volumes_proton_q0",
        {
            "z_D_q0": fmt85(z_d),
            "V_hat_D_uud": fmt85(v_uud_closed),
            "V_hat_D_udd": fmt85(v_udd_closed),
            "phi_D_uud_ln": fmt85(phi_uud),
            "phi_D_udd_ln": fmt85(phi_udd),
            "abs_delta_phi_D": fmt85(delta_phi_d),
            "delta_m_np_model_mev": fmt85(delta_m_np_model),
            "delta_m_np_codata22_mev": fmt85(delta_m_np_exp),
            "uud_lawvere_cut_q": [str(uud_cut_lo), str(uud_cut_hi)],
            "udd_lawvere_cut_q": [str(udd_cut_lo), str(udd_cut_hi)],
        },
    )
    wb.add_data(
        "h2_kernel_and_h3_noncomm_figure_eight_proton_q0",
        {
            "u_s_bare_annihilator": fmt85(u_s_bare_norm),
            "u_a_bare_annihilator": fmt85(u_a_bare_norm),
            "dressed_pairing_at_bare_annihilator": fmt85(dressed_pairing_at_ann),
            "h3_2d_commutator_l1_norm": fmt85(comm_diff),
            "h3_2d_figure_eight_normal_form_err": fmt85(fe_noncomm_err),
        },
    )
    wb.add_data(
        "nv_tower_depth_ninety_vs_ew_cubic_proton_q0",
        {
            "bring_V_plus_E": 90,
            "S5_minus_V": 90,
            "five_cycles_times_18": 90,
            "em_tree_classical_9_times_10": 90,
            "nv_mp_cubic_fixed_point": fmt85(nv_mp),
            "r_ve_model_v_over_me": fmt85(r_ve_model),
            "r_ve_codata22_v_over_me": fmt85(ratio_ve_exp),
            "leading_40_q0_pow_89": fmt85(lo_89),
            "leading_40_q0_pow_90": fmt85(lo_90),
            "leading_40_q0_pow_91": fmt85(lo_91),
            "rel_err_L89_vs_model": fmt85(rel_89),
            "rel_err_L90_vs_model": fmt85(rel_90),
            "rel_err_L91_vs_model": fmt85(rel_91),
            "ew_cubic_v_mev": fmt85(v_model_mev),
            "ew_cubic_ppb_vs_codata22": fmt85(ew_cubic_ppb),
            "ew_cubic_sigma_vs_codata22": fmt85(ew_cubic_sigma),
            "elapsed_ns": elapsed_ns,
        },
    )

    saved_path = wb.save(
        {
            "q0Anchor": "proton",
            "q0AnchorReason": (
                "Owner ruling 2026-11-28: strictly proton-pinned q0 (q_at(115)); "
                "muon pin on hold until rederivation."
            ),
        }
    )
    built = wb.build()
    print(
        f"Wrote {saved_path.relative_to(_ROOT)} "
        f"(allPassed={built['allPassed']}, assertions={len(built['assertions'])}, elapsed_ns={elapsed_ns})"
    )
    return 0 if built["allPassed"] else 1


if __name__ == "__main__":
    raise SystemExit(main())
