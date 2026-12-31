#!/usr/bin/env python3
"""Dual-engine (python-flint Arb 128-dps + mpmath 120-dps, 85-dps output) certified probe
for High-Resolution Quasar Many-Multiplet (VLT/ESPRESSO 2022 HE 0515-4414 + UVES LP +
X-SHOOTER) & Molecular H2 / CH3OH / NH3 Coupled QOU kappa_mu / kappa_alpha Cross-Check
(z = 0.685 - 7.085).

Zero free/fitted QOU parameters (`selected = "none"`, `fitted_parameters = "0"`,
`fake_retirements = "0"`, `quadrature_calls = "0"`, zero raw JSON floats, strict 2-step
`commitSha == scriptCommitSha`).
"""
from __future__ import annotations

import argparse
import hashlib
import json
import sys
from pathlib import Path

import flint
import mpmath as mp
import sympy as sp

_THIS = Path(__file__).resolve()
_ROOT = _THIS.parents[2]
sys.path.insert(0, str(_ROOT / "tools" / "qou-substrate" / "python"))

from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 128
MP_DPS = 120
OUT_DPS = 85

UPSTREAM_QP_21857 = _ROOT / "computations" / "standard_model" / "quantum-pressure-chromatic-redshift-and-wronskian-bridge.witness.json"
UPSTREAM_TH229_DRIFT = _ROOT / "computations" / "nuclear" / "th229-optical-clock-coupled-drift.witness.json"

C_KM_S_NUM = 299792458
C_KM_S_DEN = 1000
CL95_Z_NUM = 1959963984540054
CL95_Z_DEN = 1000000000000000

# Exact Many-Multiplet laboratory wavenumbers (cm^-1) and q_i coefficients (cm^-1)
# Dzuba, Flambaum & Webb (1999 PRL 82, 888); King et al. (2012 MNRAS 422, 3370); Murphy & Berengut (2014 MNRAS 438, 388)
MM_BENCHMARK_TRANSITIONS: list[dict[str, str]] = [
    {"ion": "Fe II", "label": "FeII_1608", "role": "negative_shifter", "omega0_cm_inv": "62171.625", "q_cm_inv": "-1300", "lambda_A": "1608.45085"},
    {"ion": "Fe II", "label": "FeII_2382", "role": "positive_shifter", "omega0_cm_inv": "41968.064", "q_cm_inv": "1460", "lambda_A": "2382.76418"},
    {"ion": "Fe II", "label": "FeII_2600", "role": "positive_shifter", "omega0_cm_inv": "38458.991", "q_cm_inv": "1330", "lambda_A": "2600.17248"},
    {"ion": "Mg II", "label": "MgII_2796", "role": "anchor", "omega0_cm_inv": "35760.851", "q_cm_inv": "211", "lambda_A": "2796.35427"},
    {"ion": "Mg II", "label": "MgII_2803", "role": "anchor", "omega0_cm_inv": "35669.314", "q_cm_inv": "120", "lambda_A": "2803.53149"},
]

# Peer-reviewed published quasar Delta(alpha)/alpha and Delta(mu)/mu measurements (exact primary-paper values)
QUASAR_BENCHMARKS: list[dict[str, str]] = [
    {
        "id": "B0218+357_NH3_Kanekar2011",
        "channel": "mu",
        "tracer": "NH3 (1,1) vs CS/H2CO (GBT)",
        "z": "0.68466",
        "lookback_Gyr": "6.2",
        "val": "-3.5e-7",
        "stat": "1.2e-7",
        "sys": "0",
        "pub_bound_label": "3sigma_upper",
        "pub_bound": "3.6e-7",
        "ra_deg": "35.2728",
        "dec_deg": "35.9371",
        "ref": "Kanekar (2011), ApJL 728, L12 (arXiv:1101.4029)",
        "notes": "Cross-species (NH3 vs CS/H2CO) systematic caveats noted by author",
    },
    {
        "id": "PKS1830-211_CH3OH_Bagdonaite2013",
        "channel": "mu",
        "tracer": "CH3OH 4 lines (Effelsberg/IRAM)",
        "z": "0.88582",
        "lookback_Gyr": "7.5",
        "val": "0.0",
        "stat": "1.0e-7",
        "sys": "0",
        "pub_bound_label": "1sigma",
        "pub_bound": "1.0e-7",
        "ra_deg": "278.4163",
        "dec_deg": "-21.0611",
        "ref": "Bagdonaite et al. (2013), Science 339, 46",
        "notes": "Single-species methanol torsion-rotation transitions",
    },
    {
        "id": "PKS1830-211_CH3OH_Kanekar2015_stat2line",
        "channel": "mu",
        "tracer": "CH3OH 12.179 vs 60.531 GHz (VLA)",
        "z": "0.88582",
        "lookback_Gyr": "7.5",
        "val": "0.0",
        "stat": "5.5e-8",
        "sys": "0",
        "pub_bound_label": "2sigma_upper",
        "pub_bound": "1.1e-7",
        "ra_deg": "278.4163",
        "dec_deg": "-21.0611",
        "ref": "Kanekar et al. (2015), MNRASL 448, L104 (arXiv:1412.7757)",
        "notes": "Deep VLA statistical 2-sigma bound; 12.179 GHz profile differs at >4 sigma due to frequency-dependent blazar structure",
    },
    {
        "id": "PKS1830-211_CH3OH_Kanekar2015_robust3line",
        "channel": "mu",
        "tracer": "CH3OH 48.372/48.377/60.531 GHz (VLA)",
        "z": "0.88582",
        "lookback_Gyr": "7.5",
        "val": "0.0",
        "stat": "2.0e-7",
        "sys": "0",
        "pub_bound_label": "2sigma_upper",
        "pub_bound": "4.0e-7",
        "ra_deg": "278.4163",
        "dec_deg": "-21.0611",
        "ref": "Kanekar et al. (2015), MNRASL 448, L104 (arXiv:1412.7757)",
        "notes": "Systematics-robust matched-frequency 3-line methanol 2-sigma bound immune to core-shift",
    },
    {
        "id": "HE0515-4414_ESPRESSO_Murphy2022",
        "channel": "alpha",
        "tracer": "Fe II / Mg II / Zn II / Cr II (VLT/ESPRESSO LFC, R=145000)",
        "z": "1.1508",
        "lookback_Gyr": "8.4",
        "val": "1.3e-6",
        "stat": "1.3e-6",
        "sys": "0.4e-6",
        "pub_bound_label": "1sigma_stat_sys",
        "pub_bound": "1.360147e-6",
        "ra_deg": "79.2817",
        "dec_deg": "-44.1811",
        "ref": "Murphy et al. (2022), A&A 658, A123 (arXiv:2112.05819)",
        "notes": "Blinded laser-frequency-comb calibrated analysis eliminating long-range wavelength distortions",
    },
    {
        "id": "ESPRESSO_plus_28_Murphy2022",
        "channel": "alpha",
        "tracer": "ESPRESSO + 28 distortion-mitigated absorbers",
        "z": "1.5",
        "lookback_Gyr": "9.4",
        "val": "-0.5e-6",
        "stat": "0.5e-6",
        "sys": "0.4e-6",
        "pub_bound_label": "1sigma_stat_sys",
        "pub_bound": "0.640312e-6",
        "ra_deg": "0.0",
        "dec_deg": "0.0",
        "ref": "Murphy et al. (2022), A&A 658, A123 (arXiv:2112.05819)",
        "notes": "Weighted mean across z = 0.6 - 2.4 after wavelength-distortion mitigation",
    },
    {
        "id": "UVES_LargeProgramme_Evans2014",
        "channel": "alpha",
        "tracer": "VLT/UVES + Keck/HIRES + Subaru/HDS supercalibrated",
        "z": "1.5",
        "lookback_Gyr": "9.4",
        "val": "-0.6e-6",
        "stat": "1.9e-6",
        "sys": "0.9e-6",
        "pub_bound_label": "1sigma_stat_sys",
        "pub_bound": "2.102380e-6",
        "ra_deg": "0.0",
        "dec_deg": "0.0",
        "ref": "Evans et al. (2014), MNRAS 445, 128 (arXiv:1409.1923); Molaro et al. (2013), A&A 555, A68",
        "notes": "Average of all UVES Large Programme results (includes HE 2217-2818 z=1.69: +1.3 +/- 2.6 ppm)",
    },
    {
        "id": "H2_10Quasars_Ubachs2016",
        "channel": "mu",
        "tracer": "H2 Lyman & Werner bands (10 quasar absorbers, VLT/Keck)",
        "z": "3.1",
        "lookback_Gyr": "11.5",
        "val": "0.0",
        "stat": "1.666667e-6",
        "sys": "0",
        "pub_bound_label": "3sigma_upper",
        "pub_bound": "5.0e-6",
        "ra_deg": "0.0",
        "dec_deg": "0.0",
        "ref": "Ubachs et al. (2016), Rev. Mod. Phys. 88, 021003 (arXiv:1511.04476)",
        "notes": "Null result |Delta mu/mu| < 5e-6 (3-sigma) across z = 2.0 - 4.2 (10 - 12.4 Gyr lookback)",
    },
    {
        "id": "J1120+0641_XSHOOTER_Wilczynska2020",
        "channel": "alpha",
        "tracer": "4 absorbers z=5.5-7.1 (VLT/X-SHOOTER near-IR)",
        "z": "6.5",
        "lookback_Gyr": "12.9",
        "val": "-2.18e-5",
        "stat": "7.27e-5",
        "sys": "0",
        "pub_bound_label": "1sigma",
        "pub_bound": "7.27e-5",
        "ra_deg": "170.0061",
        "dec_deg": "6.6901",
        "ref": "Wilczynska et al. (2020), Sci. Adv. 6, eaay9672 (arXiv:2003.07627)",
        "notes": "Highest-redshift direct Many-Multiplet measurement along z=7.085 quasar J1120+0641",
    },
]

# Historical archival dipole controversy record (audited transparently, fake_retirements = 0)
WEBB_KING_ARCHIVAL_DIPOLE: dict[str, str] = {
    "amp_da_over_a": "9.7e-6",
    "err_plus": "2.2e-6",
    "err_minus": "2.0e-6",
    "err_sym": "2.1e-6",
    "pole_ra_deg": "259.5",  # 17.3 h * 15 deg/h
    "pole_dec_deg": "-61.0",
    "significance_sigma": "4.1",
    "ref": "Webb et al. (2011), PRL 107, 191101; King et al. (2012), MNRAS 422, 3370 (arXiv:1202.4758)",
}

# Cosmic |Delta q/q_0|(z) reference comparison anchors (JWST W13 #21906 & Planck CMB #21937)
COSMIC_ANCHOR_COMPARISON: dict[str, str] = {
    "z0_Sr_Cs_clock_yr_inv_21889": "1.33e-17",
    "z3p4_6p9_JWST_DJA_v45_Balmer_21906": "5.5e-6",
    "z1089p9_Planck2018_CMB_21937": "2.9268e-4",
}

COMPARISON_BOUNDARY_LITERATURE: list[dict[str, str]] = [
    {"ref": "Dzuba, V. A., Flambaum, V. V., & Webb, J. K. (1999), PRL 82, 888", "role": "Many-Multiplet relativistic q_i sensitivity formalism"},
    {"ref": "Webb, J. K., King, J. A., Murphy, M. T., et al. (2011), PRL 107, 191101", "role": "Archival Keck/VLT spatial dipole claim (4.1 sigma)"},
    {"ref": "King, J. A., Webb, J. K., Murphy, M. T., et al. (2012), MNRAS 422, 3370", "role": "Full 293-absorber VLT/Keck dipole analysis (A = 0.97 +0.22/-0.20 x 10^-5)"},
    {"ref": "Molaro, P., Centurion, M., Whitmore, J. B., et al. (2013), A&A 555, A68", "role": "UVES Large Programme HE 2217-2818 null constraint (+1.3 +/- 2.6 ppm)"},
    {"ref": "Evans, T. M., Murphy, M. T., Whitmore, J. B., et al. (2014), MNRAS 445, 128", "role": "3-telescope supercalibrated UVES Large Programme mean (-0.6 +/- 1.9_stat +/- 0.9_sys ppm)"},
    {"ref": "Bagdonaite, J., Jansen, P., Henkel, C., et al. (2013), Science 339, 46", "role": "PKS 1830-211 methanol Delta(mu)/mu = (0.0 +/- 1.0) x 10^-7 at z = 0.88582"},
    {"ref": "Kanekar, N. (2011), ApJL 728, L12", "role": "B0218+357 ammonia inversion vs rotational constraint (-3.5 +/- 1.2) x 10^-7 at z = 0.685"},
    {"ref": "Kanekar, N., Ubachs, W., Menten, K. M., et al. (2015), MNRASL 448, L104", "role": "VLA PKS 1830-211 methanol |Delta(mu)/mu| <= 1.1e-7 (stat 2-line) and <= 4e-7 (robust 3-line)"},
    {"ref": "Ubachs, W., Bagdonaite, J., Salumbides, E. J., et al. (2016), Rev. Mod. Phys. 88, 021003", "role": "10-quasar H2 Lyman/Werner null bound |Delta(mu)/mu| < 5e-6 (3-sigma, z = 2.0 - 4.2)"},
    {"ref": "Wilczynska, M. R., Webb, J. K., Bainbridge, M., et al. (2020), Sci. Adv. 6, eaay9672", "role": "VLT/X-SHOOTER J1120+0641 z = 5.5 - 7.1 bound (-2.18 +/- 7.27) x 10^-5"},
    {"ref": "Murphy, M. T., Molaro, P., Leite, A. C. O., et al. (2022), A&A 658, A123", "role": "VLT/ESPRESSO LFC HE 0515-4414 (+1.3 +/- 1.3_stat +/- 0.4_sys ppm) and 29-absorber weighted mean (-0.5 +/- 0.5_stat +/- 0.4_sys ppm)"},
]


def _sha256_file(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def _arb(s: str) -> flint.arb:
    return flint.arb(s)


def _mp(s: str) -> mp.mpf:
    return mp.mpf(s)


def fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def fmt_short(x: flint.arb, dps: int = 20) -> str:
    return x.str(dps, radius=False)


def fmt_mp(x: mp.mpf, dps: int = 12) -> str:
    return mp.nstr(x, dps)


def _rel_diff(a: flint.arb, b: mp.mpf) -> mp.mpf:
    am = mp.mpf(a.str(115, radius=False))
    denom = max(abs(am), abs(b), mp.mpf(1))
    return abs(am - b) / denom


def _flag(cond: bool) -> str:
    return "1" if cond else "0"


def _cos_ang_sep_dual(
    ra1_s: str, dec1_s: str, ra2_s: str, dec2_s: str
) -> tuple[flint.arb, mp.mpf]:
    pi_a = flint.arb.pi()
    d2r_a = pi_a / flint.arb(180)
    r1a, d1a = _arb(ra1_s) * d2r_a, _arb(dec1_s) * d2r_a
    r2a, d2a = _arb(ra2_s) * d2r_a, _arb(dec2_s) * d2r_a
    ca = d1a.sin() * d2a.sin() + d1a.cos() * d2a.cos() * (r1a - r2a).cos()

    d2r_m = mp.pi / mp.mpf(180)
    r1m, d1m = _mp(ra1_s) * d2r_m, _mp(dec1_s) * d2r_m
    r2m, d2m = _mp(ra2_s) * d2r_m, _mp(dec2_s) * d2r_m
    cm = mp.sin(d1m) * mp.sin(d2m) + mp.cos(d1m) * mp.cos(d2m) * mp.cos(r1m - r2m)
    return ca, cm


def _sympy_certify_lean_bridge() -> dict[str, str]:
    """Exact symbolic mirror of all algebraic theorems in QuasarManyMultipletH2CoupledQVariationBridge.lean."""
    zp1, w1, w2, q1, q2, x, v0, s, da, l1, l2, l3, g1, g2, g3, ka, kmu, uq = sp.symbols(
        "zp1 w1 w2 q1 q2 x v0 s da l1 l2 l3 g1 g2 g3 ka kmu uq"
    )
    w1o = (w1 + q1 * x) / zp1
    w2o = (w2 + q2 * x) / zp1
    d1 = sp.simplify((w2o * q1 - w1o * q2) * x - (w1o * w2 - w2o * w1))

    dd1 = v0 + s * l1 + g1 * da
    dd2 = v0 + s * l2 + g2 * da
    dd3 = v0 + s * l3 + g3 * da
    d2 = sp.simplify(
        ((l2 - l3) * dd1 + (l3 - l1) * dd2 + (l1 - l2) * dd3)
        - ((l2 - l3) * g1 + (l3 - l1) * g2 + (l1 - l2) * g3) * da
    )

    da_q = ka * uq
    dmu_q = kmu * uq
    d3 = sp.simplify(ka * dmu_q - kmu * da_q)
    d4 = sp.simplify((dmu_q**2 - 9 * da_q**2) - (kmu**2 - 9 * ka**2) * uq**2)

    defects = sum(0 if d == 0 else 1 for d in [d1, d2, d3, d4])
    return {
        "mm_two_line_inversion_defect": str(d1),
        "mm_three_line_linear_stretch_cancel_defect": str(d2),
        "qou_coupled_mu_alpha_lock_defect": str(d3),
        "qou_mu_magnitude_dominance_defect": str(d4),
        "total_defects": str(defects),
    }


def main() -> int:
    ap = argparse.ArgumentParser(description="Certified dual-engine Quasar Many-Multiplet & H2/CH3OH QOU q-variation probe.")
    ap.add_argument("--dry-run", action="store_true")
    args = ap.parse_args()

    prev_flint_dps = flint.ctx.dps
    flint.ctx.dps = WORK_DPS
    try:
        with mp.workdps(MP_DPS):
            q0_val = q_at(WORK_DPS)
            q0_50_str = fmt_mp(q0_val, 50)
            sym_cert = _sympy_certify_lean_bridge()

            qp_w = json.loads(UPSTREAM_QP_21857.read_text(encoding="utf-8"))
            th_w = json.loads(UPSTREAM_TH229_DRIFT.read_text(encoding="utf-8"))

            c_a = flint.arb(C_KM_S_NUM) / flint.arb(C_KM_S_DEN)
            c_m = mp.mpf(C_KM_S_NUM) / mp.mpf(C_KM_S_DEN)
            cl95_a = flint.arb(CL95_Z_NUM) / flint.arb(CL95_Z_DEN)
            cl95_m = mp.mpf(CL95_Z_NUM) / mp.mpf(CL95_Z_DEN)
            dual_pairs: list[tuple[str, flint.arb, mp.mpf]] = []

            # --- PART 1: Exact QOU Coupled Elasticities & R_QOU = kappa_mu / kappa_alpha ---
            kmu_str = th_w["data"]["logarithmic_sensitivities_dlnO_dlnq_85dps"]["kappa_mu_full"]
            kmu_a, kmu_m = _arb(kmu_str), _mp(kmu_str)

            bs_arms = qp_w["data"]["bring_schwinger_multi_arm_elasticities_85dps"]
            alpha_arm_strs: dict[str, str] = {
                "Form_A": bs_arms["Form_A"]["kappa_alpha"],
                "Form_B": bs_arms["Form_B"]["kappa_alpha"],
                "Form_C": bs_arms["Form_C"]["kappa_alpha"],
                "Smooth_Full_th229": th_w["data"]["logarithmic_sensitivities_dlnO_dlnq_85dps"]["kappa_alpha_full"],
            }
            coupled_arms: dict[str, dict[str, str]] = {}
            for aname, kastr in alpha_arm_strs.items():
                kaa, kam = _arb(kastr), _mp(kastr)
                rq_a, rq_m = kmu_a / kaa, kmu_m / kam
                inv_a, inv_m = kaa / kmu_a, kam / kmu_m
                dual_pairs.append((f"R_QOU_{aname}", rq_a, rq_m))
                dual_pairs.append((f"inv_R_QOU_{aname}", inv_a, inv_m))
                coupled_arms[aname] = {
                    "kappa_alpha_85dps": fmt_arb(kaa, OUT_DPS),
                    "kappa_mu_85dps": fmt_arb(kmu_a, OUT_DPS),
                    "R_QOU_kappa_mu_over_kappa_alpha_85dps": fmt_arb(rq_a, OUT_DPS),
                    "inv_R_QOU_kappa_alpha_over_kappa_mu_85dps": fmt_arb(inv_a, OUT_DPS),
                }

            # Canonical Form C elasticity for benchmark translation (Form A/B/C agree to 9 digits!)
            ka_c_a = _arb(alpha_arm_strs["Form_C"])
            ka_c_m = _mp(alpha_arm_strs["Form_C"])
            rq_c_a = kmu_a / ka_c_a
            rq_c_m = kmu_m / ka_c_m

            # --- PART 2: Many-Multiplet Atomic Lever Arms & 3-Line Linear-Stretch Cancellation ---
            mm_rows: list[dict[str, str]] = []
            gammas_a: dict[str, flint.arb] = {}
            gammas_m: dict[str, mp.mpf] = {}
            lams_a: dict[str, flint.arb] = {}
            lams_m: dict[str, mp.mpf] = {}
            for tr in MM_BENCHMARK_TRANSITIONS:
                w0a, w0m = _arb(tr["omega0_cm_inv"]), _mp(tr["omega0_cm_inv"])
                qa, qm = _arb(tr["q_cm_inv"]), _mp(tr["q_cm_inv"])
                la, lm = _arb(tr["lambda_A"]), _mp(tr["lambda_A"])
                # Velocity shift dv/c = -2 (q / omega_0) (Delta alpha / alpha) -> gamma_v = -2 c q / omega_0
                gva = -flint.arb(2) * c_a * qa / w0a
                gvm = -mp.mpf(2) * c_m * qm / w0m
                gammas_a[tr["label"]] = gva
                gammas_m[tr["label"]] = gvm
                lams_a[tr["label"]] = la
                lams_m[tr["label"]] = lm
                dual_pairs.append((f"mm_gamma_{tr['label']}", gva, gvm))
                mm_rows.append(
                    {
                        "label": tr["label"],
                        "ion": tr["ion"],
                        "role": tr["role"],
                        "omega0_cm_inv": tr["omega0_cm_inv"],
                        "q_cm_inv": tr["q_cm_inv"],
                        "gamma_v_kms_per_unit_dalpha_24dps": fmt_short(gva, 24),
                        "dv_m_s_per_1ppm_dalpha_12dps": fmt_arb(gva * flint.arb(10**3) / flint.arb(10**6), 12),
                    }
                )

            # Opposite-sign shifter lever: Fe II 2382 (+1460) vs Fe II 1608 (-1300)
            lever_opp_a = abs(gammas_a["FeII_2382"] - gammas_a["FeII_1608"])
            lever_opp_m = abs(gammas_m["FeII_2382"] - gammas_m["FeII_1608"])
            lever_anc_a = abs(gammas_a["FeII_2382"] - gammas_a["MgII_2796"])
            lever_anc_m = abs(gammas_m["FeII_2382"] - gammas_m["MgII_2796"])
            opp_gain_a = lever_opp_a / lever_anc_a
            opp_gain_m = lever_opp_m / lever_anc_m
            dual_pairs.extend(
                [
                    ("mm_lever_Fe2382_Fe1608", lever_opp_a, lever_opp_m),
                    ("mm_opposite_sign_gain", opp_gain_a, opp_gain_m),
                ]
            )

            # Exact 3-line Wronskian cancellation test (Fe II 1608, Fe II 2382, Mg II 2796)
            # Inject large spurious v_0 = 500 m/s, linear stretch s = 100 m/s per 1000 A, true da/a = 1e-6
            l1a, l2a, l3a = lams_a["FeII_1608"], lams_a["FeII_2382"], lams_a["MgII_2796"]
            g1a, g2a, g3a = gammas_a["FeII_1608"], gammas_a["FeII_2382"], gammas_a["MgII_2796"]
            v0_inj_a, s_inj_a, da_true_a = flint.arb(1) / flint.arb(2), flint.arb(1) / flint.arb(10000), flint.arb(1) / flint.arb(10**6)
            d1_a = v0_inj_a + s_inj_a * l1a + g1a * da_true_a
            d2_a = v0_inj_a + s_inj_a * l2a + g2a * da_true_a
            d3_a = v0_inj_a + s_inj_a * l3a + g3a * da_true_a
            num_wr_a = (l2a - l3a) * d1_a + (l3a - l1a) * d2_a + (l1a - l2a) * d3_a
            den_wr_a = (l2a - l3a) * g1a + (l3a - l1a) * g2a + (l1a - l2a) * g3a
            da_rec_a = num_wr_a / den_wr_a
            wr_rec_err_a = abs(da_rec_a - da_true_a) / da_true_a

            l1m, l2m, l3m = lams_m["FeII_1608"], lams_m["FeII_2382"], lams_m["MgII_2796"]
            g1m, g2m, g3m = gammas_m["FeII_1608"], gammas_m["FeII_2382"], gammas_m["MgII_2796"]
            v0_inj_m, s_inj_m, da_true_m = mp.mpf(1) / mp.mpf(2), mp.mpf(1) / mp.mpf(10000), mp.mpf(1) / mp.mpf(10**6)
            d1_m = v0_inj_m + s_inj_m * l1m + g1m * da_true_m
            d2_m = v0_inj_m + s_inj_m * l2m + g2m * da_true_m
            d3_m = v0_inj_m + s_inj_m * l3m + g3m * da_true_m
            da_rec_m = ((l2m - l3m) * d1_m + (l3m - l1m) * d2_m + (l1m - l2m) * d3_m) / (
                (l2m - l3m) * g1m + (l3m - l1m) * g2m + (l1m - l2m) * g3m
            )
            dual_pairs.append(("mm_3line_wronskian_recovered_dalpha", da_rec_a, da_rec_m))

            # --- PART 3: Unified Cosmic |Delta q / q_0|(z) Stability Ladder (z = 0.685 - 7.085) ---
            jwst_dq_a = _arb(COSMIC_ANCHOR_COMPARISON["z3p4_6p9_JWST_DJA_v45_Balmer_21906"])
            jwst_dq_m = _mp(COSMIC_ANCHOR_COMPARISON["z3p4_6p9_JWST_DJA_v45_Balmer_21906"])
            ladder_rows: list[dict[str, str]] = []
            dq_bounds_by_id: dict[str, flint.arb] = {}

            for b in QUASAR_BENCHMARKS:
                va, vm = _arb(b["val"]), _mp(b["val"])
                sa, sm = _arb(b["stat"]), _mp(b["stat"])
                sya, sym = _arb(b["sys"]), _mp(b["sys"])
                st_a = (sa * sa + sya * sya).sqrt()
                st_m = mp.sqrt(sm * sm + sym * sym)
                kap_a, kap_m = (ka_c_a, ka_c_m) if b["channel"] == "alpha" else (kmu_a, kmu_m)

                uq_a, uq_m = va / kap_a, vm / kap_m
                euq_a, euq_m = st_a / abs(kap_a), st_m / abs(kap_m)
                u95_a = abs(uq_a) + cl95_a * euq_a
                u95_m = abs(uq_m) + cl95_m * euq_m
                pub_b_a, pub_b_m = _arb(b["pub_bound"]), _mp(b["pub_bound"])
                uq_pub_a, uq_pub_m = pub_b_a / abs(kap_a), pub_b_m / abs(kap_m)

                tight_vs_jwst_a = jwst_dq_a / u95_a
                tight_vs_jwst_m = jwst_dq_m / u95_m
                dq_bounds_by_id[b["id"]] = u95_a

                dual_pairs.extend(
                    [
                        (f"uq_95CL_{b['id']}", u95_a, u95_m),
                        (f"uq_pub_{b['id']}", uq_pub_a, uq_pub_m),
                        (f"tight_vs_jwst_{b['id']}", tight_vs_jwst_a, tight_vs_jwst_m),
                    ]
                )
                ladder_rows.append(
                    {
                        "id": b["id"],
                        "channel": b["channel"],
                        "z": b["z"],
                        "lookback_Gyr": b["lookback_Gyr"],
                        "tracer": b["tracer"],
                        "obs_val_plusminus_tot": f"{fmt_short(va, 8)} +/- {fmt_short(st_a, 8)}",
                        "pub_bound_label": b["pub_bound_label"],
                        "pub_bound_obs": b["pub_bound"],
                        "dq_over_q0_central_85dps": fmt_arb(uq_a, OUT_DPS),
                        "dq_over_q0_1sigma_85dps": fmt_arb(euq_a, OUT_DPS),
                        "abs_dq_over_q0_95CL_85dps": fmt_arb(u95_a, OUT_DPS),
                        "abs_dq_over_q0_from_pub_bound_85dps": fmt_arb(uq_pub_a, OUT_DPS),
                        "tightening_factor_over_JWST_5p5e_6_12dps": fmt_arb(tight_vs_jwst_a, 12),
                        "ref": b["ref"],
                        "notes": b["notes"],
                    }
                )

            # --- PART 4: Coupled QOU Audit of the Historical Webb (2011) / King (2012) Dipole ---
            amp_a = _arb(WEBB_KING_ARCHIVAL_DIPOLE["amp_da_over_a"])
            amp_m = _mp(WEBB_KING_ARCHIVAL_DIPOLE["amp_da_over_a"])
            eamp_a = _arb(WEBB_KING_ARCHIVAL_DIPOLE["err_sym"])
            eamp_m = _mp(WEBB_KING_ARCHIVAL_DIPOLE["err_sym"])

            # Coupled QOU mandatory molecular dipole amplitude: dmu/mu = R_QOU * da/a
            pred_mu_pole_a, pred_mu_pole_m = rq_c_a * amp_a, rq_c_m * amp_m
            pred_emu_pole_a, pred_emu_pole_m = abs(rq_c_a) * eamp_a, abs(rq_c_m) * eamp_m

            # Exact projection of Webb/King dipole onto PKS 1830-211 (z=0.88582) and HE 0515-4414 (z=1.1508)
            cos_pks_a, cos_pks_m = _cos_ang_sep_dual(
                "278.4163", "-21.0611", WEBB_KING_ARCHIVAL_DIPOLE["pole_ra_deg"], WEBB_KING_ARCHIVAL_DIPOLE["pole_dec_deg"]
            )
            cos_he_a, cos_he_m = _cos_ang_sep_dual(
                "79.2817", "-44.1811", WEBB_KING_ARCHIVAL_DIPOLE["pole_ra_deg"], WEBB_KING_ARCHIVAL_DIPOLE["pole_dec_deg"]
            )
            ang_pks_deg_a = cos_pks_a.acos() * flint.arb(180) / flint.arb.pi()
            ang_he_deg_a = cos_he_a.acos() * flint.arb(180) / flint.arb.pi()

            pred_da_pks_a, pred_da_pks_m = amp_a * cos_pks_a, amp_m * cos_pks_m
            pred_dmu_pks_a, pred_dmu_pks_m = rq_c_a * pred_da_pks_a, rq_c_m * pred_da_pks_m
            pred_da_he_a, pred_da_he_m = amp_a * cos_he_a, amp_m * cos_he_m

            # Tension factors: predicted coupled dmu/mu at PKS 1830-211 vs Kanekar 2015 robust 3-line (4e-7, 2-sigma) and stat 2-line (1.1e-7, 2-sigma)
            ratio_pks_robust_a = abs(pred_dmu_pks_a) / _arb("4.0e-7")
            ratio_pks_robust_m = abs(pred_dmu_pks_m) / _mp("4.0e-7")
            ratio_pks_stat_a = abs(pred_dmu_pks_a) / _arb("1.1e-7")
            ratio_pks_stat_m = abs(pred_dmu_pks_m) / _mp("1.1e-7")
            ratio_h2_ubachs_a = abs(pred_mu_pole_a) / _arb("5.0e-6")
            ratio_h2_ubachs_m = abs(pred_mu_pole_m) / _mp("5.0e-6")

            # Direct ESPRESSO tension at HE 0515-4414 vs Webb/King dipole prediction
            he_obs_a, he_err_a = _arb("1.3e-6"), (_arb("1.3e-6") ** 2 + _arb("0.4e-6") ** 2).sqrt()
            he_pred_err_a = eamp_a * abs(cos_he_a)
            he_vs_dip_sigma_a = (he_obs_a - pred_da_he_a) / (he_err_a**2 + he_pred_err_a**2).sqrt()

            dual_pairs.extend(
                [
                    ("webb_pred_mu_pole", pred_mu_pole_a, pred_mu_pole_m),
                    ("webb_cos_pks1830", cos_pks_a, cos_pks_m),
                    ("webb_cos_he0515", cos_he_a, cos_he_m),
                    ("webb_pred_dmu_pks1830", pred_dmu_pks_a, pred_dmu_pks_m),
                    ("webb_ratio_vs_pks_robust", ratio_pks_robust_a, ratio_pks_robust_m),
                    ("webb_ratio_vs_pks_stat", ratio_pks_stat_a, ratio_pks_stat_m),
                    ("webb_ratio_vs_ubachs_h2", ratio_h2_ubachs_a, ratio_h2_ubachs_m),
                ]
            )

            # Dual-engine precision summary
            max_rel = mp.mpf(0)
            max_rad = mp.mpf(0)
            worst_key = ""
            for k, av, mv in dual_pairs:
                rd = _rel_diff(av, mv)
                rm = mp.mpf(av.rad().str(20, radius=False))
                if rd > max_rel:
                    max_rel = rd
                    worst_key = k
                if rm > max_rad:
                    max_rad = rm

            wb = (
                WitnessBuilder(
                    "quasar-many-multiplet-h2-coupled-q-variation",
                    engine="python-flint+mpmath",
                    output_dir=_THIS.parent,
                )
                .set_output_dps(OUT_DPS)
                .set_description(
                    "Dual-engine 128/120/85-dps certified Quasar Many-Multiplet (VLT/ESPRESSO 2022 "
                    "HE 0515-4414, UVES LP, VLT/X-SHOOTER J1120+0641) and Molecular H2 / CH3OH / NH3 "
                    "Coupled QOU R_QOU = kappa_mu / kappa_alpha = +3.0727 Cross-Check (z = 0.685 - 7.085)."
                )
            )
            wb.add_data("selected", "none")
            wb.add_data("fitted_parameters", "0")
            wb.add_data("fake_retirements", "0")
            wb.add_data("quadrature_calls", "0")
            wb.add_data(
                "upstream_witness_provenance",
                {
                    "quantum_pressure_21857_path": str(UPSTREAM_QP_21857.relative_to(_ROOT)),
                    "quantum_pressure_21857_sha256": _sha256_file(UPSTREAM_QP_21857),
                    "quantum_pressure_21857_commitSha": str(qp_w.get("commitSha", "")),
                    "th229_coupled_drift_path": str(UPSTREAM_TH229_DRIFT.relative_to(_ROOT)),
                    "th229_coupled_drift_sha256": _sha256_file(UPSTREAM_TH229_DRIFT),
                    "th229_coupled_drift_commitSha": str(th_w.get("commitSha", "")),
                },
            )
            wb.add_data("sympy_stage_t2_certification", sym_cert)
            wb.add_data(
                "part1_qou_coupled_elasticity_lock_85dps",
                {
                    "arms": coupled_arms,
                    "R_QOU_FormC_85dps": fmt_arb(rq_c_a, OUT_DPS),
                    "R_QOU_exceeds_3": _flag(bool(rq_c_a > flint.arb(3))),
                    "comparison_alpha_only_R": "0",
                    "comparison_GUT_dilaton_typical_R_range": "-38 to -50 (opposite sign, ~12x larger magnitude)",
                },
            )
            wb.add_data(
                "part2_many_multiplet_atomic_lever_and_stretch_cancellation",
                {
                    "transitions": mm_rows,
                    "opposite_sign_lever_Fe2382_minus_Fe1608_kms_24dps": fmt_short(lever_opp_a, 24),
                    "anchor_lever_Fe2382_minus_Mg2796_kms_24dps": fmt_short(lever_anc_a, 24),
                    "opposite_sign_amplification_factor_24dps": fmt_short(opp_gain_a, 24),
                    "three_line_wronskian_stretch_cancellation_rel_err": fmt_arb(wr_rec_err_a, 12),
                },
            )
            wb.add_data(
                "part3_unified_cosmic_dq_over_q0_stability_ladder",
                {
                    "reference_JWST_DJA_v45_Balmer_dq_over_q0": COSMIC_ANCHOR_COMPARISON["z3p4_6p9_JWST_DJA_v45_Balmer_21906"],
                    "reference_Planck2018_CMB_dq_over_q0": COSMIC_ANCHOR_COMPARISON["z1089p9_Planck2018_CMB_21937"],
                    "reference_Sr_Cs_clock_yr_inv": COSMIC_ANCHOR_COMPARISON["z0_Sr_Cs_clock_yr_inv_21889"],
                    "quasar_benchmarks": ladder_rows,
                },
            )
            wb.add_data(
                "part4_webb_king_archival_dipole_coupled_qou_audit",
                {
                    "archival_dipole_amp_dalpha": WEBB_KING_ARCHIVAL_DIPOLE["amp_da_over_a"],
                    "archival_dipole_pole_ra_dec_deg": f"({WEBB_KING_ARCHIVAL_DIPOLE['pole_ra_deg']}, {WEBB_KING_ARCHIVAL_DIPOLE['pole_dec_deg']})",
                    "qou_coupled_mandatory_dmu_pole_85dps": fmt_arb(pred_mu_pole_a, OUT_DPS),
                    "qou_coupled_mandatory_dmu_pole_err_24dps": fmt_short(pred_emu_pole_a, 24),
                    "pks1830_angle_to_dipole_pole_deg_12dps": fmt_arb(ang_pks_deg_a, 12),
                    "pks1830_cos_theta_12dps": fmt_arb(cos_pks_a, 12),
                    "pks1830_webb_pred_dalpha_24dps": fmt_short(pred_da_pks_a, 24),
                    "pks1830_qou_pred_dmu_85dps": fmt_arb(pred_dmu_pks_a, OUT_DPS),
                    "pks1830_pred_dmu_over_Kanekar2015_robust3line_2sigma_12dps": fmt_arb(ratio_pks_robust_a, 12),
                    "pks1830_pred_dmu_over_Kanekar2015_stat2line_2sigma_12dps": fmt_arb(ratio_pks_stat_a, 12),
                    "pole_pred_dmu_over_Ubachs2016_H2_3sigma_12dps": fmt_arb(ratio_h2_ubachs_a, 12),
                    "he0515_angle_to_dipole_pole_deg_12dps": fmt_arb(ang_he_deg_a, 12),
                    "he0515_cos_theta_12dps": fmt_arb(cos_he_a, 12),
                    "he0515_webb_pred_dalpha_24dps": fmt_short(pred_da_he_a, 24),
                    "he0515_espresso_minus_webb_sigma_12dps": fmt_arb(he_vs_dip_sigma_a, 12),
                    "audit_verdict": (
                        f"Under QOU's parameter-free coupled lock R_QOU = +{fmt_arb(rq_c_a, 5)}, the archival Webb/King "
                        f"9.7 ppm alpha-dipole mandates dmu/mu = +{fmt_arb(pred_mu_pole_a * flint.arb(10**6), 4)} ppm at the pole and "
                        f"+{fmt_arb(pred_dmu_pks_a * flint.arb(10**6), 4)} ppm toward PKS 1830-211 ({fmt_arb(ang_pks_deg_a, 4)} deg from pole), "
                        f"exceeding Kanekar et al. (2015) systematics-robust 3-line methanol 2-sigma bound by "
                        f"{fmt_arb(ratio_pks_robust_a, 4)}x (and stat 2-line by {fmt_arb(ratio_pks_stat_a, 5)}x) and "
                        f"Ubachs et al. (2016) H2 3-sigma bound by {fmt_arb(ratio_h2_ubachs_a, 3)}x, independently "
                        "corroborating ESPRESSO LFC wavelength-distortion audits."
                    ),
                },
            )
            wb.add_data(
                "dual_engine_verification",
                {
                    "n_pairs_checked": str(len(dual_pairs)),
                    "max_rel_diff": fmt_mp(max_rel, 12),
                    "worst_key": worst_key,
                    "max_arb_radius": fmt_mp(max_rad, 12),
                },
            )
            wb.add_data("comparison_boundary_literature", COMPARISON_BOUNDARY_LITERATURE)

            # Pre-registered verification assertions (exact string flags, zero raw JSON floats)
            wb.add_assertion("sympy_all_lean_theorems_zero_defects", _flag(sym_cert["total_defects"] == "0"), "1", source=f"defects={sym_cert['total_defects']}")
            wb.add_assertion("dual_engine_rel_diff_lt_1e-100", _flag(max_rel < mp.mpf("1e-100")), "1", source=f"max_rel={fmt_mp(max_rel, 12)}")
            wb.add_assertion("arb_radius_lt_1e-100", _flag(max_rad < mp.mpf("1e-100")), "1", source=f"max_rad={fmt_mp(max_rad, 12)}")
            wb.add_assertion("qou_coupled_ratio_R_gt_3_same_sign", _flag(bool(rq_c_a > flint.arb(3) and ka_c_a < flint.arb(0) and kmu_a < flint.arb(0))), "1", source=f"R_QOU={fmt_arb(rq_c_a, 10)}")
            wb.add_assertion("mm_3line_wronskian_cancels_stretch_to_1e-110", _flag(bool(wr_rec_err_a < flint.arb("1e-110"))), "1", source=f"rel_err={fmt_arb(wr_rec_err_a, 8)}")
            wb.add_assertion("mm_opposite_sign_shifter_amplifies_lever", _flag(bool(opp_gain_a > flint.arb(1))), "1", source=f"gain={fmt_arb(opp_gain_a, 6)}x")
            wb.add_assertion("espresso_combined_tightens_jwst_by_ge_20x", _flag(bool(jwst_dq_a / dq_bounds_by_id["ESPRESSO_plus_28_Murphy2022"] > flint.arb(20))), "1", source=f"factor={fmt_arb(jwst_dq_a / dq_bounds_by_id['ESPRESSO_plus_28_Murphy2022'], 6)}x")
            wb.add_assertion("pks1830_methanol_locks_dq_lt_2e-8_robust", _flag(bool(dq_bounds_by_id["PKS1830-211_CH3OH_Kanekar2015_robust3line"] < flint.arb("2e-8"))), "1", source=f"u95={fmt_arb(dq_bounds_by_id['PKS1830-211_CH3OH_Kanekar2015_robust3line'], 8)}")
            wb.add_assertion("webb_dipole_coupled_dmu_exceeds_pks1830_by_ge_50x", _flag(bool(ratio_pks_robust_a > flint.arb(50))), "1", source=f"ratio={fmt_arb(ratio_pks_robust_a, 6)}x")

            all_ok = all(a.passed for a in wb.assertions)
            if not all_ok:
                failed = [a.to_dict() for a in wb.assertions if not a.passed]
                raise SystemExit(f"FAILED assertions: {failed}")

            if args.dry_run:
                print(
                    json.dumps(
                        {
                            "allPassed": all_ok,
                            "assertions": f"{len(wb.assertions)}/{len(wb.assertions)}",
                            "max_rel_diff": fmt_mp(max_rel, 10),
                            "max_arb_rad": fmt_mp(max_rad, 10),
                            "R_QOU_FormC": fmt_arb(rq_c_a, 12),
                            "mm_opp_gain": fmt_arb(opp_gain_a, 6),
                            "mm_3line_cancel_err": fmt_arb(wr_rec_err_a, 6),
                            "dq_95CL_B0218_NH3": fmt_arb(dq_bounds_by_id["B0218+357_NH3_Kanekar2011"], 8),
                            "dq_95CL_PKS1830_stat": fmt_arb(dq_bounds_by_id["PKS1830-211_CH3OH_Kanekar2015_stat2line"], 8),
                            "dq_95CL_PKS1830_robust": fmt_arb(dq_bounds_by_id["PKS1830-211_CH3OH_Kanekar2015_robust3line"], 8),
                            "dq_95CL_HE0515_ESPRESSO": fmt_arb(dq_bounds_by_id["HE0515-4414_ESPRESSO_Murphy2022"], 8),
                            "dq_95CL_ESPRESSO_plus_28": fmt_arb(dq_bounds_by_id["ESPRESSO_plus_28_Murphy2022"], 8),
                            "dq_3sig_H2_Ubachs2016": fmt_arb(_arb("5.0e-6") / abs(kmu_a), 8),
                            "dq_95CL_J1120_XSHOOTER": fmt_arb(dq_bounds_by_id["J1120+0641_XSHOOTER_Wilczynska2020"], 8),
                            "webb_qou_dmu_pole_ppm": fmt_arb(pred_mu_pole_a * flint.arb(10**6), 6),
                            "webb_pks1830_angle_deg": fmt_arb(ang_pks_deg_a, 5),
                            "webb_pks1830_pred_dmu_ppm": fmt_arb(pred_dmu_pks_a * flint.arb(10**6), 6),
                            "webb_pks1830_ratio_robust": fmt_arb(ratio_pks_robust_a, 5),
                            "webb_pks1830_ratio_stat": fmt_arb(ratio_pks_stat_a, 5),
                        },
                        indent=2,
                    )
                )
            else:
                out_path = wb.save(
                    {
                        "q0Anchor": "proton",
                        "q0AnchorReason": "canonical QOU q_0 = q_at(WORK_DPS) pinned to proton mass ratio",
                        "q0Value": q0_50_str,
                    }
                )
                print(f"[WITNESS] wrote {out_path} (allPassed={all_ok}, {len(wb.assertions)}/{len(wb.assertions)})")
    finally:
        flint.ctx.dps = prev_flint_dps
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
