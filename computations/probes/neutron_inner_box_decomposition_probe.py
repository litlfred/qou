#!/usr/bin/env python3
"""Inner radiative correction Delta_R^V to neutron decay: term-by-term model status (bean qou-serz).

Companion of `QOU/Transcendental/StandardModel/NeutronInnerRadiativeBox.lean`.

Decomposition (Sirlin, RMP 50 (1978) 573; Marciano-Sirlin, PRL 96 (2006) 032002, eq. 4):

    Delta_R^V = (alpha/2pi) [ 3 ln(M_Z/m_p) + 6 Qbar ln(M_Z/m_A) + 2 C_Born + A_g ] + rest

with Qbar = (Q_u + Q_d)/2 = Y/2 (Lean `doubletAvgCharge_eq`). The gamma-W box enters through the
6 Qbar log, C_Born and A_g; Seng-Gorchtein-Patel-Ramsey-Musolf (PRL 121 (2018) 241804, eqs. 9-17)
replace those three by a dispersion integral over the structure function F_3^(0), which needs
nucleon elastic form factors and neutrino-scattering data.

What the model supplies:
  * alpha (Form C, master atlas; conditional row) - the overall factor;
  * the coefficient 3 of the first log (gauge structure; no hadronic input);
  * 6 Qbar = 3Y, which is 1 only if the quark hypercharge Y = 1/3; Y is OPEN in the corpus
    (`flavor-charge-assignments`), so this coefficient is conditional.
What it does not supply: M_Z (sin^2 theta_W running is open, 48 % off in sm8w_ewsb_vew_mh_mz_rg),
m_A, C_Born, A_g, the higher-order rest. Taking them from the literature is importing an empirical
term (fitting); they appear below ONLY on the comparison side, to size each term.

Comparison inputs (never upstream of a model number):
  M_Z = 91.1880 GeV (PDG 2024), m_p = 0.93827208816 GeV (CODATA 2022), m_A = 1.2 GeV,
  C_Born = 0.829, A_g = -0.34 (Marciano-Sirlin 2006), Delta_R^V = 0.02361(38) (MS 2006),
  Delta_R^V = 0.02467(22) (Seng et al. 2018), tau_n = 878.4(5) s (PDG 2024).
"""
from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import json
import sys
import time
from pathlib import Path

_ROOT = Path(__file__).resolve().parents[2]
for _p in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
    "computations/probes",
):
    sys.path.insert(0, str(_ROOT / _p))

import mpmath as mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
from qou_substrate.codata import value_str as _codata_value  # noqa: E402  (CODATA 2022 table)

COMPUTE_DPS = 40
OUTPUT_DPS = 30


def fmt(x, dps: int = OUTPUT_DPS) -> str:
    return mp.nstr(x, dps)


def main() -> int:
    t0 = time.time()
    set_compute_dps(COMPUTE_DPS)
    one = mp.mpf(1)
    hundred = mp.mpf(100)
    two_pi = 2 * mp.pi
    q0 = q_at(COMPUTE_DPS)

    wb = WitnessBuilder("neutron-inner-box-decomposition-probe", engine="mpmath").set_description(
        "Inner radiative correction Delta_R^V to neutron decay, term by term: which pieces the model "
        "supplies (alpha, the log coefficients, the latter conditional on the open quark hypercharge) "
        "and which stay outside (M_Z, m_A, C_Born, A_g). Literature values only on the comparison side."
    )
    wb.add_parameter("compute_dps", COMPUTE_DPS)
    wb.add_parameter("q0_anchor", "proton")
    wb.add_parameter("zero_fitting", True)

    # Model alpha (Form C).
    atlas = json.loads((_ROOT / "computations/master-atlas-80dps.witness.json").read_text())
    alpha_inv = mp.mpf(atlas["data"]["observables"]["alpha_em_inv_form_c_bloch_b3"]["pred"])
    a2p = one / alpha_inv / two_pi

    # Model-side coefficients, as functions of the quark hypercharge Y (Lean Section 1).
    Y = mp.mpf(1) / 3  # conditional: hypercharge open in the corpus
    qbar = Y / 2
    c_short = mp.mpf(3)
    c_axial = 6 * qbar
    c_total = 3 * (1 + 2 * qbar)
    wb.add_assertion(
        name="axial_log_coeff_is_3Y",
        computed=fmt(c_axial),
        expected=fmt(3 * Y),
        tolerance="1e-35",
        source="NeutronInnerRadiativeBox.axialLogCoeff_eq",
    )
    wb.add_assertion(
        name="total_leading_log_is_4_at_Y_one_third",
        computed=fmt(c_total),
        expected="4",
        tolerance="1e-35",
        source="NeutronInnerRadiativeBox.leadingLogCoeff_eq_four_iff (2alpha/pi enhancement)",
    )

    # Comparison side: literature scales and hadronic constants.
    MZ = mp.mpf(_NI.str("M_Z_GEV_PDG2024"))
    mpr = mp.mpf(_codata_value("proton mass energy equivalent in MeV")) / 1000  # GeV, CODATA 2022
    mA = mp.mpf("1.2")
    CB = mp.mpf("0.829")
    Ag = mp.mpf("-0.34")
    d_ms = mp.mpf("0.02361")
    d_seng = mp.mpf("0.02467")

    t_short = a2p * c_short * mp.log(MZ / mpr)
    t_axial = a2p * c_axial * mp.log(MZ / mA)
    t_born = a2p * 2 * CB
    t_ag = a2p * Ag
    leading = t_short + t_axial + t_born + t_ag
    rest_ms = d_ms - leading
    wb.add_data(
        "terms_with_literature_scales",
        {
            "alpha_over_2pi_model": fmt(a2p),
            "short_3ln_MZ_over_mp": fmt(t_short, 12),
            "axial_6Qbar_ln_MZ_over_mA": fmt(t_axial, 12),
            "born_2C_Born": fmt(t_born, 12),
            "A_g": fmt(t_ag, 12),
            "sum_leading": fmt(leading, 12),
            "Delta_R_V_marciano_sirlin_2006": "0.02361",
            "rest_implied_MS2006": fmt(rest_ms, 12),
            "Delta_R_V_seng_2018": "0.02467",
            "box_share_of_seng_minus_short": fmt((d_seng - t_short) / d_seng, 12),
            "note": "M_Z, m_A, C_Born, A_g are literature comparison values; none is derived in the corpus.",
        },
    )

    # Sensitivities: what an open input moves.
    dY = a2p * 3 * mp.log(MZ / mA)  # d Delta / d Y
    v_weak = mp.mpf(
        json.loads((_ROOT / "computations/accuracy/accuracy-headlines.witness.json").read_text())["data"][
            "v_weak_pred_GeV"
        ]
    )
    shift_vweak = a2p * c_total * mp.log(v_weak / MZ)  # Lean innerBracket_scale with k = v/M_Z
    wb.add_data(
        "sensitivities",
        {
            "dDelta_dY": fmt(dY, 12),
            "shift_if_Y_off_by_0.01": fmt(dY * mp.mpf("0.01"), 12),
            "v_weak_model_GeV": fmt(v_weak, 15),
            "shift_if_MZ_replaced_by_model_v_weak": fmt(shift_vweak, 12),
            "note": "Replacing M_Z by the only model electroweak scale (v_weak, conditional) moves "
                    "Delta_R^V by ~0.46 %; choosing the scale would be choosing the answer.",
        },
    )

    # Comparison: tau_n conditional row with each inner value (diagnostic only).
    outer = json.loads(
        (_ROOT / "computations/probes/neutron-outer-rc-and-ft-ratio-probe.witness.json").read_text()
    )["data"]["tau_n_with_outer"]
    tau_out = mp.mpf(outer["tau_n_fC_outer_s"])
    tau_exp = mp.mpf("878.4")
    rows = {}
    for name, d in (("none", mp.mpf(0)), ("MS2006", d_ms), ("Seng2018", d_seng), ("leading_only", leading)):
        tau = tau_out / (one + d)
        rows[name] = {"tau_n_s": fmt(tau, 12), "rel_err_pct": fmt((tau / tau_exp - one) * hundred, 8)}
    rows["note"] = (
        "Diagnostic: the inner factor is not a model number; even with it, |V_ud| and g_A misses remain "
        "(attribution in neutron-outer-rc-and-ft-ratio-probe). The tau_n/Ft ratio needs no Delta_R^V."
    )
    wb.add_data("tau_n_comparison_diagnostic", rows)

    out = wb.save({"q0Anchor": "proton", "q0Value": mp.nstr(q0, 50)})
    print(
        f"alpha/2pi {fmt(a2p, 10)}; terms short {fmt(t_short, 6)} axial {fmt(t_axial, 6)} "
        f"born {fmt(t_born, 6)} A_g {fmt(t_ag, 6)} sum {fmt(leading, 6)}; dDelta/dY {fmt(dY, 6)}; "
        f"M_Z->v_weak shift {fmt(shift_vweak, 6)}; tau_n rel err none/MS/Seng {rows['none']['rel_err_pct']}/{rows['MS2006']['rel_err_pct']}/{rows['Seng2018']['rel_err_pct']} %",
        flush=True,
    )
    print(f"Saved witness -> {out} (elapsed {time.time() - t0:.2f}s)", flush=True)
    return 0


if __name__ == "__main__":
    sys.exit(main())
