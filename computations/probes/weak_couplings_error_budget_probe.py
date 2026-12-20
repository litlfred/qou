#!/usr/bin/env python3
"""Error budget of the conditional free-neutron lifetime and of the one-weight no-go (qou-wk5c).

Diagnostic only: every measured number below is a comparison target or a labelled input of the
standard rate law. None enters a model value, a Lean statement or a proof.

1. tau_n budget. The scored tau_n^{f_C,out} (outer dressing only) is split multiplicatively into
   (a) the inner radiative term Delta_R^V the model does not yet produce (Czarnecki-Marciano-Sirlin
       2018, arXiv:1802.01804, 0.02467; bean qou-serz), and
   (b) the coupling factor |V_ud|^2 (1 + 3 g_A^2): model (Cayley, (2,1) depletion) against PDG 2024
       (|V_ud| = 0.97373, lambda = 1.2754),
   with the rest the product leaves. It also reports tau_n with g_A^(0) (1 + delta_RC^lambda) across the
   Cirigliano et al. 2022 band [1.4, 2.6] %.
2. One-weight no-go. On a two-sector spin-up nucleon state (Lean
   QOU.StandardModel.NucleonTwoSectorState) the state supplies one weight P_b. The magnetic row
   is P_b = 1/[3]_q, the axial 5/3 row is P_b = 1/3 (Gstate_one_sub). For each state the
   moment ratio and g_A it gives with charge magnetons are reported (forward values only).

Model values are read from computations/master-atlas-80dps.witness.json (80 dps).
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

_ROOT = Path(__file__).resolve().parents[2]
for _p in ("tools/qou-substrate/python", "schemas/witness-schema/python", "computations"):
    sys.path.insert(0, str(_ROOT / _p))

import mpmath as mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table (qou-rlqb)

DPS = 50
ATLAS = _ROOT / "computations" / "master-atlas-80dps.witness.json"


def s(x: mp.mpf, n: int = 30) -> str:
    return mp.nstr(x, n, strip_zeros=False)


def main() -> int:
    set_compute_dps(DPS)
    atlas = json.loads(ATLAS.read_text())
    obs = atlas["data"]["observables"]
    q0 = mp.mpf(atlas["data"]["anchors"]["q0_proton_80dps"])
    pred = {k: mp.mpf(obs[k]["pred"]) for k in (
        "g_a_zero", "v_ud_cayley", "tau_n_outer_s", "tau_n_coulomb_s", "mu_p_mu_n")}

    # Comparison targets and labelled rate-law inputs (never upstream of a model value).
    tau_exp = mp.mpf("878.4")
    lam_pdg = mp.mpf("1.2754")
    vud_pdg = mp.mpf("0.97373")
    delta_inner = mp.mpf("0.02467")
    mu_ratio_exp = mp.mpf(_codata_value("proton mag. mom. to nuclear magneton ratio")) / mp.mpf(_codata_value("neutron mag. mom. to nuclear magneton ratio"))

    one, three = mp.mpf(1), mp.mpf(3)
    g_a, vud = pred["g_a_zero"], pred["v_ud_cayley"]
    tau_out = pred["tau_n_outer_s"]

    tau_inner = tau_out / (one + delta_inner)
    cpl_model = vud ** 2 * (one + three * g_a ** 2)
    cpl_pdg = vud_pdg ** 2 * (one + three * lam_pdg ** 2)
    f_vud = vud_pdg ** 2 / vud ** 2  # factor on tau: tau scales as 1/couplings
    f_ga = (one + three * lam_pdg ** 2) / (one + three * g_a ** 2)
    tau_all = tau_inner * cpl_model / cpl_pdg
    band = {}
    for d in ("0.014", "0.020", "0.026"):
        g = g_a * (one + mp.mpf(d))
        t = tau_inner * cpl_model / (vud ** 2 * (one + three * g ** 2))
        band[d] = {"tau_n_s": s(t, 12), "rel_err_pct": s((t / tau_exp - one) * 100, 8)}

    log_total = mp.log(tau_out / tau_exp)
    shares = {
        "inner_Delta_R_V": mp.log(one + delta_inner) / log_total,
        "V_ud_squared": mp.log(f_vud) / log_total,
        "one_plus_3gA2": mp.log(f_ga) / log_total,
        "rest": mp.log(tau_all / tau_exp) / log_total,
    }

    b3 = q0 ** 2 + one + q0 ** -2
    states = {}
    for name, p_b in (("magnetic_row_Pb_inv_q3", one / b3), ("classical_Pb_one_third", one / three)):
        p_a = one - p_b
        g_state = 3 * p_a - p_b
        states[name] = {
            "P_b": s(p_b, 20),
            "G_state": s(g_state, 20),
            "mu_ratio_charge_magnetons": s((one + 3 * g_state) / (one - 3 * g_state), 20),
            "g_A_at_depletion_q3_over_q2sq": s(g_state * b3 / (q0 + one / q0) ** 2, 20),
        }

    wb = WitnessBuilder("weak-couplings-error-budget-probe", engine="mpmath").set_description(
        "Diagnostic error budget of the conditional tau_n rows (inner radiative term vs couplings) "
        "and of the one-weight no-go (the state gives one weight; the second is a magneton ratio or an operator deformation). "
        "Measured values are comparison targets or labelled rate-law inputs only."
    )
    wb.add_parameter("dps", DPS)
    wb.add_parameter("source_witness", "computations/master-atlas-80dps.witness.json")
    wb.add_parameter("zero_fitting", True)
    wb.add_assertion(
        name="budget_product_closes",
        computed=s((one + delta_inner) * f_vud * f_ga * (tau_all / tau_exp) - tau_out / tau_exp, 10),
        expected="0",
        tolerance="1e-40",
        source="tau_out/tau_exp = (1+Delta_R^V) * (V_ud ratio) * (1+3gA^2 ratio) * rest",
    )
    wb.add_assertion(
        name="atlas_tau_coulomb_over_outer_is_outer_factor",
        computed=str(bool(pred["tau_n_coulomb_s"] > tau_out)),
        expected="True",
        tolerance="0",
        source="master-atlas-80dps tau_n rows",
    )
    wb.add_data("tau_n_budget", {
        "tau_n_outer_model_s": s(tau_out, 15),
        "tau_n_after_inner_Delta_R_V_s": s(tau_inner, 15),
        "rel_err_after_inner_pct": s((tau_inner / tau_exp - one) * 100, 10),
        "tau_factor_V_ud_sq_pdg_over_model": s(f_vud, 15),
        "tau_factor_1p3gA2_pdg_over_model": s(f_ga, 15),
        "tau_n_with_pdg_couplings_s": s(tau_all, 15),
        "rel_err_rest_pct": s((tau_all / tau_exp - one) * 100, 10),
        "log_shares_of_total_miss": {k: s(v, 8) for k, v in shares.items()},
        "g_A_zero_times_1_plus_delta_RC_lambda": band,
        "status": "Diagnostic (labelled comparison); Delta_R^V and PDG couplings are not model outputs",
    })
    wb.add_data("one_weight_no_go_magneton", {
        **states,
        "codata_mu_ratio": s(mu_ratio_exp, 20),
        "lean": "QOU.StandardModel.NucleonTwoSectorState.twoSector_reads_one_G, Gstate_one_sub",
        "status": "Diagnostic; a derived second weight (magneton ratio or q-tensor operator) is open",
    })
    out = wb.save({"q0Anchor": "proton", "q0Value": s(q0, 50)})
    print(f"tau_n: outer {s(tau_out, 8)} s -> after inner {s(tau_inner, 8)} s "
          f"({s((tau_inner / tau_exp - one) * 100, 4)} %) -> PDG couplings {s(tau_all, 8)} s "
          f"({s((tau_all / tau_exp - one) * 100, 4)} %)")
    for k, v in states.items():
        print(k, v)
    print(f"Saved witness -> {out}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
