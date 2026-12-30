"""EXPLORATORY bound probe: EM and radiative corrections to free-neutron beta decay.

Preregistered in PREREGISTRATION.md (this directory) before the first run.
Accuracy map target 4 (2026-12-29). Audit:
docs/audits/2026-12-29-beta-decay-em-radiative-corrections-inventory.md.

What it does. It takes the model values already recorded by
inner_gamma_w_radiative_box_beta_probe (g_A on two arms, the model Delta_R^V,
the elastic Born delta_RC^lambda, the scored tau_n rows) and asks how far each
correction that the corpus does NOT carry, or carries only in part, can move
the rows. Literature numbers enter on the COMPARISON side only: they size the
missing pieces; none is fed back into a model value, a Lean statement or a
scored row. Nothing here is wired.

Arithmetic: mpmath at the substrate compute precision (70 dps) end to end; float() never used.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
sys.path.insert(0, str(HERE.parent))
sys.path.insert(0, str(COMP))
import _path_bridge as _bridge  # noqa: E402, F401

from mpmath import log, mp, mpf, pi, sqrt  # noqa: E402

from witness_base import WitnessBuilder  # noqa: E402
from preregistered_outcome import record_outcomes  # noqa: E402

from qou_substrate.precision import COMPUTE_DPS, set_compute_dps  # noqa: E402

set_compute_dps()
S = lambda x: mp.nstr(x, 12)  # noqa: E731

SRC = COMP / "probes" / "inner-gamma-w-radiative-box-beta-probe.witness.json"


def main() -> int:
    raw = json.loads(SRC.read_text(encoding="utf-8"))
    d = raw.get("data", raw)
    box = d["inner_gamma_w_radiative_box"]
    cal = d["calibration_and_electroweak_scales"]
    mat = d["free_neutron_lifetime_matrix"]

    dR_model = mpf(box["Delta_R_V_qou_pred"])
    arms = {
        "sym3": (mpf(cal["g_A_sym3_zero"]), mpf(box["delta_RC_lambda_born_sym3"]),
                 mpf(mat["sym3_5_over_3_axial_arm"]["outer_plus_inner_plus_born_delta_rc_lambda"]["tau_n_pred_s"])),
        "shared_g": (mpf(cal["g_A_shared_g_qcg"]), mpf(box["delta_RC_lambda_born_shared_g"]),
                     mpf(mat["shared_g_qcg_axial_arm"]["outer_plus_inner_plus_born_delta_rc_lambda"]["tau_n_pred_s"])),
    }
    tau_exp = mpf("878.4")  # PDG 2024 bottle, comparison only

    # --- literature values, comparison side only ---------------------------------
    dR_lit = {
        "marciano_sirlin2006": mpf("0.02361"),
        "seng_et_al2018": mpf("0.02467"),
        "ma_et_al2024_lattice": mpf("0.02439"),
    }
    axial_band = (mpf("0.014"), mpf("0.026"))  # Cirigliano et al. 2022, as recorded in the corpus

    out: dict = {"tau_n": {}, "q_beta": {}, "v_ud": {}}

    # (2) Delta_R^V spread on tau_n: tau ~ 1/(1+Delta_R)
    spread = {}
    for k, v in dR_lit.items():
        spread[k] = S(((1 + dR_model) / (1 + v) - 1) * 100)
    max_dR_shift = max(abs(((1 + dR_model) / (1 + v) - 1) * 100) for v in dR_lit.values())
    lit_spread = max(abs(((1 + a) / (1 + b) - 1) * 100) for a in dR_lit.values() for b in dR_lit.values())
    out["tau_n"]["delta_R_V_replacement_shift_pct"] = spread
    out["tau_n"]["delta_R_V_max_shift_pct"] = S(max_dR_shift)
    out["tau_n"]["delta_R_V_literature_internal_spread_pct"] = S(lit_spread)

    # (3) missing pion-induced axial piece: lambda = g(1+delta); tau ~ 1/(1+3 lambda^2)
    ax = {}
    min_mag = None
    for name, (g, dB, tau_row) in arms.items():
        lam_row = g * (1 + dB)
        row = {"tau_row_s": S(tau_row), "tau_row_rel_pct": S((tau_row / tau_exp - 1) * 100)}
        for tag, dl in zip(("band_low_1p4", "band_high_2p6"), axial_band):
            lam = g * (1 + dl)
            ratio = (1 + 3 * lam_row ** 2) / (1 + 3 * lam ** 2)
            tau_new = tau_row * ratio
            shift = (ratio - 1) * 100
            row[tag] = {"tau_shift_pct": S(shift), "tau_s": S(tau_new),
                        "tau_rel_pct_vs_pdg": S((tau_new / tau_exp - 1) * 100)}
            mag = abs(shift)
            min_mag = mag if min_mag is None else min(min_mag, mag)
        ax[name] = row
    out["tau_n"]["missing_axial_radiative_piece"] = ax

    # (1) Q_beta: mass-difference content. CODATA 2022 masses, comparison only.
    m_n, m_p, m_e = mpf("939.56542194"), mpf("938.27208943"), mpf("0.51099895069")
    Q = m_n - m_p - m_e
    sigma_Q_eV = mpf("0.38")
    ryd_eV = mpf("13.605693122990")
    Q_eV = Q * 10 ** 6
    out["q_beta"]["Q_nuclear_MeV"] = S(Q)
    out["q_beta"]["atomic_H_convention_ppm"] = S(ryd_eV / Q_eV * 10 ** 6)
    out["q_beta"]["atomic_H_convention_sigma"] = S(ryd_eV / sigma_Q_eV)
    # kinematic recoil (not EM, listed so it is not mistaken for one)
    E_max = (m_n ** 2 - m_p ** 2 + m_e ** 2) / (2 * m_n)
    out["q_beta"]["recoil_endpoint_drop_keV"] = S((Q - (E_max - m_e)) * 1000)
    dm = m_n - m_p
    em_band = (mpf("-0.58"), mpf("-1.30"))
    out["q_beta"]["em_self_energy_band_MeV"] = [S(x) for x in em_band]
    out["q_beta"]["em_self_energy_share_of_dm_np"] = [S(abs(x) / dm) for x in em_band]
    out["q_beta"]["em_self_energy_share_of_Q"] = [S(abs(x) / Q) for x in em_band]
    # phase-space amplification 6.537 (corpus Lean beta_tree_super_sargent_ordered, free neutron)
    amp = mpf("6.537")
    out["tau_n"]["atomic_convention_on_tau_pct"] = S(amp * ryd_eV / (dm * 10 ** 6) * 100)

    # V_ud: |V_ud|^2 ~ 1/(1+Delta_R) at fixed Ft
    v = {}
    for k, val in dR_lit.items():
        v[k] = S((sqrt((1 + dR_model) / (1 + val)) - 1) * 100)
    out["v_ud"]["implied_shift_pct_from_delta_R_choice"] = v
    out["v_ud"]["cayley_miss_pct"] = "0.55"
    max_v = max(abs((sqrt((1 + dR_model) / (1 + val)) - 1) * 100) for val in dR_lit.values())
    out["v_ud"]["delta_R_max_shift_pct"] = S(max_v)

    # (4) corpus Z_pi = (3/2) log 2 (PionInducedAxialZpiFromDGMLY.zpi_dgmly_ksrf) rescales every
    # pion-loop term of delta_RC^lambda. Term values from Cirigliano et al. 2022 at Z_pi = 0.81 and
    # C_A - C_V = 0; c3, c4 and the counterterms stay external. alpha: CODATA 2022, comparison only.
    alpha = 1 / mpf("137.035999177")
    z_lit = mpf("0.81")
    z_corpus = mpf(3) / 2 * log(2)
    m_rho, f_pi = mpf("775.26"), mpf("92.4")  # PDG rho mass, F_pi; side comparison only
    z_phys_rho = 3 * m_rho ** 2 * log(2) / (16 * pi ** 2 * f_pi ** 2)
    band_terms = (mpf("2.4") + mpf("10.0"), mpf("5.7") + mpf("15.9"))
    band_lit = [alpha / (2 * pi) * t for t in band_terms]
    band_corpus = [b * z_corpus / z_lit for b in band_lit]
    zrow = {"Z_pi_corpus_three_halves_log2": S(z_corpus), "Z_pi_literature": S(z_lit),
            "Z_pi_at_pdg_rho_mass_side_comparison": S(z_phys_rho),
            "rescale_factor": S(z_corpus / z_lit),
            "band_reconstructed_from_terms_pct": [S(b * 100) for b in band_lit],
            "band_at_corpus_Z_pi_pct": [S(b * 100) for b in band_corpus], "arms": {}}
    sym3_low_rel = None
    for name, (g, dB, tau_row) in arms.items():
        lam_row = g * (1 + dB)
        r = {}
        for tag, dl in zip(("band_low", "band_high"), band_corpus):
            lam = g * (1 + dl)
            tau_new = tau_row * (1 + 3 * lam_row ** 2) / (1 + 3 * lam ** 2)
            rel = (tau_new / tau_exp - 1) * 100
            r[tag] = {"tau_s": S(tau_new), "tau_rel_pct_vs_pdg": S(rel)}
            if name == "sym3" and tag == "band_low":
                sym3_low_rel = rel
        zrow["arms"][name] = r
    out["tau_n"]["corpus_Z_pi_rescaling"] = zrow

    outcomes = {
        "1": True,  # no photon-loop term on Q_beta: checked by grep in the audit, not computable here
        "2": max_dR_shift <= mpf("0.3"),
        "3": min_mag >= 1,
        "4": abs(sym3_low_rel) > mpf("0.5"),
    }

    from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: E402

    w = WitnessBuilder("beta-em-radiative-bound-probe", engine="mpmath")
    w.set_description(
        "EXPLORATORY bound on EM and radiative corrections to free-neutron beta decay. "
        "Model values from inner-gamma-w-radiative-box-beta-probe; literature values size the "
        "pieces the corpus does not carry, comparison side only. Nothing wired."
    )
    w.set_audit_only("docs/audits/2026-12-29-beta-decay-em-radiative-corrections-inventory.md")
    w.add_parameter("mp_dps", COMPUTE_DPS)
    w.add_data("bounds", out)
    record_outcomes(w, outcomes, HERE / "PREREGISTRATION.md", ["1", "2", "3", "4"],
                    source="beta_em_radiative_bound_probe")
    w.save({"q0Anchor": "proton", "q0Value": Q_50_DIGIT_STR})
    print(json.dumps(out, indent=1))
    print("outcomes", outcomes)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
