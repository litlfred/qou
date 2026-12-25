#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps mpmath re-evaluation of the rho-dependent rows of five
# 2026-12-25 bridge audits at the current paper ratio rho = 2[3]_q[4]_q - 1 (balanced
# q-integers, proton pin q0), replacing the retired chiral premise P7 value 27.1965.
"""Current-rho rows for the 2026-12-25 bridges (docs/audits/2026-12-25-retired-strange-ratio-relabel.md).

Reads the committed witnesses of the five probes (no probe is modified) and re-evaluates every
quantity that depends on m_s/m_hat, holding every other input at its witnessed 85-digit value:

* three-flavour susceptibility   chi_3 = chi_2 * I2 / (I2 + 2/rho),  I2 = (1+z)^2/z
  (exact identity of the Leutwyler-Smilga formula used by the probes);
* axion m_a f_a ~ chi_3^(1/2) and photon-coupling slopes ~ chi_3^(-1/2);
* screening chi_YM / chi_3 ~ (I2 + 2/rho);
* strange sigma term: each kaon channel ~ f_s(K) = rho/(1+rho), the eta_8 channel
  ~ f_s(eta_8) = 4 rho/(2 + 4 rho) (the probe's formula, linear in f_s per channel).

Every old value is first reproduced from the witness (check `reproduces_old`), then the new
value is computed with the same formula. Output: current_rho_rows.json beside this file.
"""
from __future__ import annotations

import json
from pathlib import Path

import mpmath as mp

WORK_DPS = 85
ROOT = Path(__file__).resolve().parents[3]
SM = ROOT / "computations" / "standard_model"
OLD_RHO_STR = "27.1964998258"


def W(name: str) -> dict:
    return json.loads((SM / f"{name}.witness.json").read_text())


def qn(q, n):
    return (q**n - q**-n) / (q - 1 / q)


def s(x, d=12):
    return mp.nstr(x, d)


def main() -> None:
    with mp.workdps(WORK_DPS):
        quarter = mp.mpf(1) / 4
        old_rho = mp.mpf(OLD_RHO_STR)
        wv = W("witten-veneziano-u1a-and-topological-susceptibility-bridge")["data"]
        q0 = mp.mpf(wv["upstream_qou_inputs_85dps"]["q0_proton_pin"])
        rho = 2 * qn(q0, 3) * qn(q0, 4) - 1
        half_step_3q3sq = 3 * (q0 + 1 + 1 / q0) ** 2
        out: dict = {
            "q0": s(q0, 40),
            "rho_current_2_q3_q4_minus_1": s(rho, 40),
            "rho_retired_P7_witnessed": s(old_rho, 15),
            "retired_P7_half_step_3_q0p1pq0inv_sq": s(half_step_3q3sq, 15),
            "retired_P7_balanced_3_q3_sq": s(3 * qn(q0, 3) ** 2, 15),
        }
        checks = []

        def I3(z, r):
            return (1 + z) ** 2 / z + 2 / r

        # --- Witten-Veneziano / Leutwyler-Smilga (z = 1/2) ---
        z = mp.mpf(1) / 2
        I2 = (1 + z) ** 2 / z
        ls = wv["leutwyler_smilga_full_qcd_and_screening"]["qou_stage3F_z_half"]["arms"]
        wv_rows = {}
        for arm, v in ls.items():
            c2 = mp.mpf(v["chi_QCD_Nf2_fourth_root_MeV_85dps"]) ** 4
            old3 = mp.mpf(v["chi_QCD_Nf3_fourth_root_MeV_85dps"])
            rep = (c2 * I2 / I3(z, old_rho)) ** quarter
            checks.append(abs(rep / old3 - 1) < mp.mpf(10) ** -30)
            new3 = (c2 * I2 / I3(z, rho)) ** quarter
            scr_old = mp.mpf(v["dynamical_quark_screening_chiYM_over_chi_qcd_nf3_85dps"])
            wv_rows[arm] = {
                "chi2_14_MeV": s(c2 ** quarter),
                "chi3_14_old_MeV": s(old3),
                "chi3_14_current_rho_MeV": s(new3),
                "pull_vs_Borsanyi2016_75p6pm1p8": s((new3 - mp.mpf("75.6")) / mp.mpf("1.8"), 6),
                "screening_old": s(scr_old),
                "screening_current_rho": s(scr_old * I3(z, rho) / I3(z, old_rho)),
            }
        out["witten_veneziano_z_half"] = wv_rows

        # --- QCD axion (z = 1/2) ---
        ax = W("qcd-axion-mass-theta-potential-and-ksvz-dfsz-bridge")["data"]
        a = ax["qcd_axion_arms"]["qou_stage3F_z_half"]
        assert mp.mpf(a["rs_ms_over_mhat_85dps"]) == old_rho
        ax_rows = {}
        for arm, v in a["arms"].items():
            m2 = mp.mpf(v["ma_fa_Nf2_ueV_1e12GeV_85dps"])
            m3_old = mp.mpf(v["ma_fa_Nf3_ueV_1e12GeV_85dps"])
            checks.append(abs(m2 * mp.sqrt(I2 / I3(z, old_rho)) / m3_old - 1) < mp.mpf(10) ** -30)
            m3 = m2 * mp.sqrt(I2 / I3(z, rho))
            row = {
                "ma_fa_old": s(m3_old),
                "ma_fa_current_rho": s(m3),
                "pull_vs_GdC16_5p70pm0p07": s((m3 - mp.mpf("5.70")) / mp.mpf("0.07"), 6),
            }
            for key in ("KSVZ_NLO_slope_1e_minus_10_GeVinv_per_eV_85dps", "DFSZ_NLO_slope_1e_minus_10_GeVinv_per_eV_85dps"):
                if key in v:
                    row[key.split("_1e")[0] + "_current_rho"] = s(mp.mpf(v[key]) * m3_old / m3)
            ax_rows[arm] = row
        out["qcd_axion_z_half"] = ax_rows

        # --- Kaon bag / topological closure (doublet arm, z = 0.4779) ---
        bk = W("qou-kaon-bag-parameter-bk-and-topological-bridge")["data"]
        assert mp.mpf(bk["qou_inputs_85dps"]["ms_over_mhat_QOU"]) == old_rho
        bk_rows = {}
        for arm, v in bk["partB_topological_susceptibility_qou_85dps"]["unquenched_full_QCD_QOU"]["arms"].items():
            zz = mp.mpf(v["z_mu_over_md"])
            c2 = mp.mpf(v["chi_2f_MeV4_85dps"])
            old3 = mp.mpf(v["chi_3f_14_MeV_85dps"])
            J2 = (1 + zz) ** 2 / zz
            checks.append(abs((c2 * J2 / I3(zz, old_rho)) ** quarter / old3 - 1) < mp.mpf(10) ** -30)
            bk_rows[arm] = {
                "z": s(zz, 15),
                "chi3_14_old_MeV": s(old3),
                "chi3_14_current_rho_MeV": s((c2 * J2 / I3(zz, rho)) ** quarter),
            }
        out["kaon_bag_topological"] = bk_rows

        # --- Strange sigma term (cloudy bag) ---
        sg = W("qou-proton-gluon-momentum-and-strange-sigma-bridge")
        assert mp.mpf(sg["upstream_qou_inputs_85dps"]["ms_over_mhat"]) == old_rho
        fK = lambda r: r / (1 + r)
        fE = lambda r: 4 * r / (2 + 4 * r)
        kK, kE = fK(rho) / fK(old_rho), fE(rho) / fE(old_rho)
        sg_rows = {}
        for arm, v in sg["strange_sigma_term_cbm_arms"].items():
            K = sum(mp.mpf(v[c]) for c in ("channel_Lambda_K_MeV_85dps", "channel_Sigma_K_MeV_85dps", "channel_SigmaStar_K_MeV_85dps"))
            E = mp.mpf(v["channel_N_eta8_MeV_85dps"])
            old = mp.mpf(v["strange_sigma_total_MeV_85dps"])
            checks.append(abs((K + E) / old - 1) < mp.mpf(10) ** -30)
            new = K * kK + E * kE
            sg_rows[arm] = {
                "sigma_s_old_MeV": s(old),
                "sigma_s_current_rho_MeV": s(new),
                "pull_vs_lattice_41p3pm7p7": s((new - mp.mpf("41.3")) / mp.mpf("7.7"), 6),
            }
        out["strange_sigma"] = {"f_s_K_current": s(fK(rho), 15), "f_s_eta8_current": s(fE(rho), 15), "arms": sg_rows}

        out["reproduces_old"] = all(checks)
        out["n_checks"] = len(checks)
        path = Path(__file__).with_name("current_rho_rows.json")
        path.write_text(json.dumps(out, indent=2) + "\n")
        print(json.dumps(out, indent=2))
        assert out["reproduces_old"]


if __name__ == "__main__":
    main()
