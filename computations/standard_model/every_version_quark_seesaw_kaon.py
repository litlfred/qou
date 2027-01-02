#!/usr/bin/env python3
"""Every version of three choices that were kept because they match: the framing of the quark mixing
matrix, the exponent k_R of the right-handed scale M_R = M_Z (q^2 - 1)^(-k_R), and the fusion pair (a, b)
of the kaon-to-pion ratio sqrt([a][b]).

No version is removed and none is ranked. Measured values enter only where a source witness already holds
them (the quark-mass ratios of the second quark matrix, the meson factors of the rare decays); nothing is
compared with a measurement here.
"""

from __future__ import annotations

import sys
from itertools import product
from pathlib import Path

import mpmath as mp

ROOT = Path(__file__).resolve().parents[2]
sys.path[:0] = [str(ROOT / "computations"), str(ROOT / "computations" / "substrate"),
                str(ROOT / "computations" / "probes" / "neutrino_scale_running")]

import _path_bridge  # noqa: F401, E402
from _precision import fmt, set_compute_dps  # noqa: E402
from probe import integrate  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

DPS = 50
set_compute_dps(DPS)
SM = ROOT / "computations" / "standard_model"
STEPS = ("au", "cu", "ad", "cd")


def cayley(z, w):
    """(1 + K)(1 - K)^{-1} for the two-step skew-Hermitian matrix K."""
    one = mp.eye(3)
    gen = mp.matrix([[0, z, 0], [-mp.conj(z), 0, w], [0, -mp.conj(w), 0]])
    return (one + gen) * (one - gen) ** -1


def quark_matrix(au, cu, ad, cd):
    return cayley(mp.mpc(0, au), mp.mpc(0, -cu)).H * cayley(mp.mpf(ad), mp.mpf(cd))


def quark_numbers(v):
    m = {f"V_{n}": abs(v[i, j]) for n, i, j in
         (("ud", 0, 0), ("us", 0, 1), ("ub", 0, 2), ("cb", 1, 2), ("td", 2, 0), ("ts", 2, 1), ("tb", 2, 2))}
    m["V_td_over_V_ts"] = m["V_td"] / m["V_ts"]
    m["J"] = mp.im(v[0, 1] * v[1, 2] * mp.conj(v[0, 2]) * mp.conj(v[1, 1]))
    m["sin_2beta"] = mp.sin(2 * mp.arg(-(v[1, 0] * mp.conj(v[1, 2])) / (v[2, 0] * mp.conj(v[2, 2]))))
    m["gamma_deg"] = mp.degrees(mp.arg(-(v[0, 0] * mp.conj(v[0, 2])) / (v[1, 0] * mp.conj(v[1, 2]))))
    return m


def rare_laws(arm, ref):
    """The four rare rates as functions of the matrix, with the loop and meson factors read off one stored arm."""
    def parts(v):
        lu, lc, lt = (v[i, 0] * mp.conj(v[i, 1]) for i in range(3))
        u = lu / abs(lu)
        return mp.re(lc / u), lt / u

    br = {k: mp.mpf(arm[f"BR_{k}_pure_QOU_85dps"]) for k in
          ("Bs_to_mumu", "Bd_to_mumu", "Kp_to_pip_nunu", "KL_to_pi0_nunu")}
    gn = mp.mpf(arm["Grossman_Nir_upper_bound_from_Kp_85dps"]) / br["Kp_to_pip_nunu"]
    rc, t = parts(ref)
    top = mp.sqrt(br["KL_to_pi0_nunu"]) / abs(mp.im(t))
    charm = (-mp.sqrt(gn * br["Kp_to_pip_nunu"] - br["KL_to_pi0_nunu"]) - top * mp.re(t)) / rc

    def rates(v):
        c, s = parts(v)
        kl = (top * mp.im(s)) ** 2
        r = {"Bs_to_mumu": br["Bs_to_mumu"] * abs(v[2, 2] * v[2, 1]) ** 2 / abs(ref[2, 2] * ref[2, 1]) ** 2,
                "Bd_to_mumu": br["Bd_to_mumu"] * abs(v[2, 2] * v[2, 0]) ** 2 / abs(ref[2, 2] * ref[2, 0]) ** 2,
                "Kp_to_pip_nunu": (kl + (top * mp.re(s) + charm * c) ** 2) / gn, "KL_to_pi0_nunu": kl}
        return {**r, "Bd_over_Bs": r["Bd_to_mumu"] / r["Bs_to_mumu"], "Grossman_Nir_pct": 100 * kl / (gn * r["Kp_to_pip_nunu"])}
    return rates


def spread(rows, keys):
    return {k: {"min": fmt(min(r[k] for r in rows), 20), "max": fmt(max(r[k] for r in rows), 20)} for k in keys}


def out(rows):
    return {n: {k: x if isinstance(x, (int, list)) else fmt(x, 25) for k, x in r.items()} for n, r in rows.items()}


def main() -> int:
    q = q_at(DPS)
    v, h, two = mp.sqrt(q), q - 1 / q, q + 1 / q
    three, w = two**2 - 1, q**2 - 1

    wb = WitnessBuilder("every-version-quark-seesaw-kaon", engine="mpmath", output_dir=SM)
    wb.set_description("Every version of the quark-mixing framing (32 and 9), the right-handed scale exponent (8) and the "
                       "kaon-pion fusion pair (15); none removed, none ranked.")

    def source(name, folder=SM):
        return wb.add_upstream(folder / f"{name}.witness.json")["data"]

    # 1. Quark mixing: v^k on any subset of the four steps, and the asymmetric first down step 2(q - 1)/[2].
    base = dict(zip(STEPS, (h / (two * three), h / (2 * two * three), h / two, (h / two) ** 2), strict=True))
    quark, defect = {}, mp.mpf(0)
    rare = source("f9-rare-fcnc-golden-modes-and-grossman-nir")["rare_decay_golden_mode_arms_85dps"]
    rates = rare_laws(rare["Stage3A_ribbon_0010"], quark_matrix(base["au"], base["cu"], v * base["ad"], base["cd"]))

    def add(name, label, steps):
        nonlocal defect
        m = quark_matrix(*steps)
        defect = max(defect, mp.mnorm(m.H * m - mp.eye(3)))
        quark[name] = {**label, **quark_numbers(m), **rates(m)}

    for k in (0, 1, -1):
        for bits in product((0, 1), repeat=4):
            if (k == 0) == (not any(bits)):
                add(f"k{'m1' if k < 0 else k}_{''.join(map(str, bits))}", {"k": k, "framed_steps": list(bits)},
                    [v ** (k * b) * base[s] for b, s in zip(bits, STEPS, strict=True)])
    add("asymmetric", {"k": 0, "framed_steps": [0, 0, 0, 0]}, [base["au"], base["cu"], 2 * (q - 1) / two, base["cd"]])
    wb.add_data("quark_framing", out(quark))
    wb.add_data("quark_framing_ranges", spread(quark.values(), [k for k in quark["asymmetric"] if k not in ("k", "framed_steps")]))

    # The matrix built from quark-mass ratios: a factor q^e on the 2-3 down step, two treatments of the masses.
    # "no_measured_mass" takes the two first-generation steps from q alone; the other two use measured light masses.
    stored = source("ckm-full-3gen-jarlskog")["candidate_arms"]["arms"][1]["inputs"]
    flavor = source("flavor-vub-vus-mkmpi-and-twostage-mb-closure")
    heavy = {k: mp.mpf(x) for k, x in flavor["pillar2_unified_twostage_sweedler_and_4loop_qcd_quarks"].items() if k.endswith("_85dps")}
    mc, mb, mt = (heavy[f"qou_{x}_4loop_at_2gev_85dps"] for x in ("mc", "mb", "mt"))
    cu4 = mp.sqrt(mc / (three * mt)) / 2
    cd4 = mp.sqrt(heavy["ms_k7_2gev_MeV_85dps"] / 1000 / mb) / (2 * two * three)
    mu_gev, md_over_ms = mp.mpf("0.00216"), mp.mpf("4.70") / mp.mpf("93.5")  # PDG 2024, as the stored rows use them
    masses = {"two_loop": [mp.mpf(stored["w12_im"]), -mp.mpf(stored["w23_im"]), mp.mpf(stored["z12_re"]), mp.mpf(stored["z23_re"])],
              "four_loop": [mp.sqrt(mu_gev / mc) / 2, cu4, mp.sqrt(md_over_ms) / 2, cd4],
              "no_measured_mass": [base["au"], cu4, 2 * (q - 1) / two, cd4]}
    arms4 = flavor["pillar3_bring_framed_and_4loop_qcd_ckm_closure"]["arms"]
    wb_mass = {}
    for name, steps in masses.items():
        for e in (-1, 0, 1):
            m = quark_matrix(*steps[:3], q**e * steps[3])
            defect = max(defect, mp.mnorm(m.H * m - mp.eye(3)))
            wb_mass[f"{name}_e{'m1' if e < 0 else e}"] = {"e": e, **quark_numbers(m)}
    wb.add_data("quark_mass_ratio_framing", out(wb_mass))

    # 2. The exponent k_R.
    s = {k: mp.mpf(x) for k, x in source("weinberg-dim5-rg-and-chiral-ckm-alpha")["derived_scales_and_couplings_85dps"].items()}
    arms = source("weinberg-dim5-rg-and-chiral-ckm-alpha")["seesaw_neutrino_spectrum_arms"]["arms"]
    tree14 = next(mp.mpf(a["m3_meV"]) for a in arms if a["arm_id"] == "LR_k14_ribbon_q0_mtau_tree_no_RG")
    two_stage = source("weinberg-two-stage-chiral-threshold")["calibration_and_electroweak_scales"]
    alpha_s = mp.mpf(source("strong-coupling-upward-rg-audit")["published_arm"]["published_alpha_s_MZ"]["alpha_s_MZ"])
    inv_em = mp.mpf(two_stage["inv_alpha_EM_MZ_qou_internal_85dps"])
    y0 = [s[f"{g}_mz"] ** 2 for g in ("g1", "g2", "g3", "yt", "yb", "ytau")] + [s["lam_h_plancherel_ir"], mp.mpf(0), mp.mpf(0)]
    rung = -mp.log(w)
    seesaw = {}
    for k in range(0, 16, 2):
        y = integrate(y0, 2 * k * rung, 10 * k or 1, 1, False)
        tree = tree14 * w ** (k - 14)  # m_3 = m_D^2 / M_R
        seesaw[f"k{k}"] = {"k_R": k, "M_R_GeV": s["mz_gev"] * w**-k, "M_4C_GeV": s["mz_gev"] * w ** -(mp.mpf(k) / 2),
                           "m3_eV_no_running": tree / 1000,
                           "m3_eV_with_running": tree * mp.exp(-y[7]) * y[5] / y0[5] / 1000,
                           "sin2_theta_W_btest": mp.mpf(1) / 4 + (1 / alpha_s - 5 * k * rung / (2 * mp.pi)) / (3 * inv_em)}
    wb.add_data("seesaw_exponent", out(seesaw))

    # 3. The fusion pair (a, b), 1 <= a < b <= 6, and the numbers that use R = [a][b].
    em = source("kaon-pion-selection-and-completeness", ROOT / "computations" / "eightfold_way")
    alpha_pi = mp.mpf(em["calibration_and_substrate"]["alpha_over_pi_derived_85dps"])

    def qint(n):
        return (q**n - q**-n) / h

    em_term = alpha_pi * (1 + mp.log(2 - 1 / q))
    kaon = {}
    for a in range(1, 6):
        for b in range(a + 1, 7):
            r = qint(a) * qint(b)
            eps = (r - 1) / (r + 1)
            s12, s23 = h / two / (1 - eps**2 / (qint(2) * qint(4))), 2 * (h / two) ** 2
            skew = mp.matrix([[0, s12, 0], [-s12, 0, s23], [0, -s23, 0]])
            m = (mp.eye(3) - skew) * (mp.eye(3) + skew) ** -1
            kaon[f"p{a}{b}"] = {"pair": [a, b], "lowest_channel": b - a + 1, "highest_channel": a + b - 1, "ratio_core": mp.sqrt(r),
                                "ratio_with_em_term": mp.sqrt(r + em_term), "ms_over_mhat": 2 * r - 1,
                                "V_ud_star": abs(m[0, 0]), "V_us_star": abs(m[0, 1])}
    wb.add_data("kaon_pion_pair", out(kaon))
    wb.add_data("kaon_pion_pair_ranges", spread(kaon.values(), ("ratio_core", "ms_over_mhat", "V_us_star")))

    # Cross-checks against the witnesses that hold one version each.
    def same(name, got, ref, tol, src):
        wb.add_assertion(name, fmt(abs(got / mp.mpf(ref) - 1), 20), "0", tol, source=src)

    wb.add_assertion("every_quark_matrix_unitary", fmt(defect, 20), "0", "1e-45", source="f9_complex_tridiagonal_cayley_unitarity_and_su3")
    bring = {a["arm_id"]: a for a in source("bring-curve-ckm-closure")["candidate_arms"]["arms"]}
    for mine, arm in (("k0_0000", "stage2_wave14_jm_h5_unframed"), ("k1_0010", "stage3_wave15_ribbon_framed_ad"),
                      ("asymmetric", "stage3_wave15_asym_iwahori_ad"), ("k1_0011", "stage3_wave15_ribbon_down_sector"),
                      ("k1_0111", "stage3_wave15_ribbon_down_and_cu")):
        same(f"quark_{mine}", quark[mine]["J"], bring[arm]["jarlskog_J_CP_85dps"], "1e-30", "bring-curve-ckm-closure witness")
    for mine, arm in (("asymmetric", "Stage3B_asym_iwahori"), ("k1_1110", "Stage3A_twin_1110")):
        for rate in ("Bs_to_mumu", "Bd_to_mumu", "Kp_to_pip_nunu", "KL_to_pi0_nunu"):
            same(f"rate_{mine}_{rate}", quark[mine][rate], rare[arm][f"BR_{rate}_pure_QOU_85dps"], "1e-20", "f9-rare-fcnc witness")
    for mine, arm in (("four_loop_e0", "qcd_4loop_2gev_tbm_unframed_baseline"), ("four_loop_e1", "qcd_4loop_2gev_tbm_q0_framed_twostage"),
                      ("no_measured_mass_e1", "bring_3B_plus_qou_twostage_4loop_q0_framed_zero_pdg")):
        ref = next(a for a in arms4 if a["arm_id"] == arm)
        same(f"quark_mass_{mine}", wb_mass[mine]["V_ub"], ref["moduli_85dps"]["V_ub"], "1e-20", "flavor-vub-vus witness")
    same("seesaw_k14_scale", seesaw["k14"]["M_R_GeV"], s["mr_k14_gev"], "1e-10", "weinberg-dim5 witness")
    same("kaon_34_core", kaon["p34"]["ratio_core"], next(c["strong_ratio_85dps"] for c in em["two_row_fusion_ladder_15_pairs"]["candidates"] if c["pair"] == [3, 4]), "1e-30", "kaon-pion-selection witness")
    tri = source("electroweak-unitarity-triangle")["skew_cayley_3x3_ckm_unitarity"]
    same("kaon_34_V_us_star", kaon["p34"]["V_us_star"], tri["V_us_star_85dps"], "1e-30", "electroweak-unitarity-triangle witness")
    wb.add_caveat("The framing exponent could be any integer; the tables stop at |k| = 1. The pairs stop at b = 6, the bound the published scan used.")
    wb.save({"q0Anchor": "proton", "q0Value": fmt(q, 50)})
    for block in (quark, wb_mass, seesaw, kaon):
        for n, r in block.items():
            print(n, *(mp.nstr(x, 5) for x in r.values() if isinstance(x, mp.mpf)))
    bad = [a.name for a in wb.assertions if not a.passed]
    print("failed:", bad)
    return 1 if bad else 0


if __name__ == "__main__":
    raise SystemExit(main())
