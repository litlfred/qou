#!/usr/bin/env python3
# polynomial_q_not_applicable: one-loop unification solved from couplings at M_Z; the q-dependence
# enters only through the upstream witnesses.
"""Proton lifetimes of the two-stage left-right cells, from the paper's own couplings.

`proton_decay_and_seesaw_scale_bridge_probe.py` solves for M_R, M_U and alpha_U from the measured
1/alpha_EM(M_Z), sin^2 theta_W(M_Z) and alpha_s(M_Z). This probe solves the same one-loop equations
from the values the paper derives. The lifetime follows from the published one by

    tau / tau_published = (alpha_U,published / alpha_U)^2 (M_U / M_U,published)^4,

because every other factor of the dimension-six width is the same in both.

Derived inputs, fixed before the lifetimes were computed:
  * M_Z and 1/alpha_EM(M_Z): `higgs-quartic-plancherel-rg.witness.json`.
  * sin^2 theta_W(M_Z), MS-bar: `sin2-thetaw-kappa-hat-dgg.witness.json`, conditional on
    conj:wz-carrier-fibre-surface-mass.
  * alpha_s(M_Z): both ends, two and four loops, of the published arm of
    `strong-coupling-upward-rg-audit.witness.json`. Both are reported and neither is selected.

Measured inputs: the published lifetimes also use the measured proton and neutral pion masses, a
lattice value of the matrix element (0.131 GeV^2, Aoki et al. 2017) and literature renormalisation
factors. They cancel in the ratio, so the lifetimes given here still rest on them.

Usage: python3 computations/standard_model/proton_lifetime_derived_couplings_probe.py
"""
from __future__ import annotations

import sys
from pathlib import Path

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _rel in ("tools/qou-substrate/python", "schemas/witness-schema/python"):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

from mpmath import mp, mpf  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 60
OUT_DPS = 40
W_DIR = _HERE.parent
set_compute_dps(WORK_DPS)
CELLS = (
    "typeB_2H_triplet_2101",
    "custodial_minimal_triplet_1101",
    "custodial_minimal_doublet_1110",
)


def solve_cell(inv_alpha, s2, alpha_s, m_z, n_h, n_phi, n_chi, n_delta):
    """(1/alpha_U, log10 M_R, log10 M_U) of the one-loop two-stage chain, 30 b_i as in the F6 probe."""
    u1, u2, u3 = mpf(3) / 5 * (1 - s2) * inv_alpha, s2 * inv_alpha, 1 / alpha_s
    b1_ir, b2_ir, b3 = 120 + 3 * n_h, -100 + 5 * n_h, -210
    b1_uv = -12 + 6 * n_phi + 9 * n_chi + 48 * n_delta
    b2_uv = -100 + 10 * n_phi + 5 * n_chi + 20 * n_delta
    a_uv, a_ir = b1_uv - b2_uv, b1_ir - b2_ir
    c_uv, c_ir = b2_uv - b3, b2_ir - b3
    det = mpf(a_uv * c_ir - a_ir * c_uv)
    t_uv = ((u1 - u2) * c_ir - (u2 - u3) * a_ir) / det
    t_ir = (a_uv * (u2 - u3) - c_uv * (u1 - u2)) / det
    ln10 = mp.log(10)
    return (
        u3 - b3 * (t_uv + t_ir),
        (mp.log(m_z) + 60 * mp.pi * t_ir) / ln10,
        (mp.log(m_z) + 60 * mp.pi * (t_ir + t_uv)) / ln10,
    )


def main() -> int:
    wb = WitnessBuilder("proton-lifetime-derived-couplings", engine="mpmath", output_dir=W_DIR)
    wb.set_output_dps(OUT_DPS)
    f6 = wb.add_upstream(W_DIR / "electroweak-f6-f7-running-bridge.witness.json")["data"]
    pub = wb.add_upstream(W_DIR / "proton-decay-and-seesaw-scale-bridge.witness.json")["data"]
    higgs = wb.add_upstream(W_DIR / "higgs-quartic-plancherel-rg.witness.json")["data"]
    weak = wb.add_upstream(W_DIR / "sin2-thetaw-kappa-hat-dgg.witness.json")["data"]
    strong = wb.add_upstream(W_DIR / "strong-coupling-upward-rg-audit.witness.json")["data"]

    cells = f6["f6_two_stage_custodial_lr_85dps"]["cells"]
    tau_pub = pub["proton_decay_four_cells_85dps"]
    cal = higgs["calibration_and_electroweak_scales"]
    flow = strong["published_arm"]["flow"]

    with mp.workdps(WORK_DPS):
        def out(x):
            return fmt(x, OUT_DPS)

        m_z = mpf(cal["M_Z_q0_GeV_85dps"])
        inv_alpha = mpf(cal["inv_alpha_EM_MZ_q0_85dps"])
        s2 = mpf(weak["result"]["s2hat_Z_MSbar_decoupled"])
        alpha_s = {
            "alpha_s_2loop": mpf(
                flow["pdg_2loop_anchor_plus_exact_lambertw_cks"]["cks_2loop_matching_at_MZ"]["alpha_s_MZ"]
            ),
            "alpha_s_4loop": mpf(
                flow["closed_form_4loop_cks_rundec_msbar"]["cks_3loop_matching_at_MZ"]["alpha_s_MZ"]
            ),
        }
        unify_defect = mpf(0)
        table: dict = {}
        for name in CELLS:
            c = cells[name]
            content = [int(c[k]) for k in ("N_H", "N_Phi", "N_chi", "N_Delta")]
            u_pub = mpf(tau_pub[name]["alpha_U_inv"])
            mu_pub = mpf(tau_pub[name]["log10_MU_GeV"])
            su5_pub, so10_pub = (mpf(tau_pub[name][k]) for k in ("tau_SU5_yr", "tau_SO10_yr"))
            row: dict = {
                "published_measured_couplings": {
                    "tau_SU5_1e34_yr": out(su5_pub / mpf(10) ** 34),
                    "tau_SO10_1e34_yr": out(so10_pub / mpf(10) ** 34),
                }
            }
            for arm, als in alpha_s.items():
                u, log_mr, log_mu = solve_cell(inv_alpha, s2, als, m_z, *content)
                # The strong coupling runs with one coefficient over both stages.
                u3_at_mu = 1 / als + mpf(210) * (log_mu * mp.log(10) - mp.log(m_z)) / (60 * mp.pi)
                unify_defect = max(unify_defect, abs(u - u3_at_mu))
                ratio = (u / u_pub) ** 2 * mpf(10) ** (4 * (log_mu - mu_pub))
                row[arm] = {
                    "alpha_U_inv": out(u),
                    "log10_MR_GeV": out(log_mr),
                    "log10_MU_GeV": out(log_mu),
                    "tau_over_published": out(ratio),
                    "tau_SU5_1e34_yr": out(ratio * su5_pub / mpf(10) ** 34),
                    "tau_SO10_1e34_yr": out(ratio * so10_pub / mpf(10) ** 34),
                }
            table[name] = row

        # The solver at the F6 probe's own inputs must return that probe's cells.
        refs = f6["comparison_boundary"]
        measured = [
            mpf(refs[k])
            for k in ("pdg2024_alpha_em_inv_MZ", "pdg2024_sin2_theta_W_MSbar_MZ", "pdg2024_alpha_s_MZ")
        ]
        solver_defect = mpf(0)
        for name in CELLS:
            c = cells[name]
            content = [int(c[k]) for k in ("N_H", "N_Phi", "N_chi", "N_Delta")]
            u, _, _ = solve_cell(*measured, m_z, *content)
            solver_defect = max(solver_defect, abs(u - mpf(c["exact_unification_alpha_U_inv"])))

        wb.set_description(
            "Proton lifetimes tau(p -> e+ pi0) of three two-stage left-right cells, solved at one loop from "
            "the paper's own 1/alpha_EM(M_Z), sin^2 theta_W(M_Z) and alpha_s(M_Z) (two- and four-loop ends)."
        )
        wb.set_content_block("prose:proton-decay-and-rare-fcnc-falsifiers")
        wb.add_caveat(
            "Measured inputs: the proton and neutral pion masses, a lattice matrix element and literature "
            "renormalisation factors enter through the published lifetimes. The couplings are derived; "
            "sin^2 theta_W(M_Z) is conditional on conj:wz-carrier-fibre-surface-mass."
        )
        wb.add_assertion(
            name="solver_reproduces_f6_cells", computed=fmt(solver_defect, 20), expected="0",
            tolerance="1e-25", source="electroweak-f6-f7-running-bridge.witness.json",
        )
        wb.add_assertion(
            name="couplings_meet_at_MU", computed=fmt(unify_defect, 20), expected="0",
            tolerance="1e-45", source="one-loop running of alpha_3 over both stages",
        )
        wb.add_data("selected", "none")
        wb.add_data("fitted_parameters", 0)
        wb.add_data("derived_inputs", {
            "M_Z_GeV": out(m_z), "inv_alpha_EM_MZ": out(inv_alpha), "sin2_theta_W_MZ_MSbar": out(s2),
            **{k: out(v) for k, v in alpha_s.items()},
        })
        wb.add_data("cells", table)
        path = wb.save({"q0Anchor": "proton", "work_dps": WORK_DPS, "out_dps": OUT_DPS})
    for name, row in table.items():
        print(name, {a: (r["tau_SU5_1e34_yr"][:7], r["tau_SO10_1e34_yr"][:7]) for a, r in row.items()})
    print("defects", mp.nstr(solver_defect, 5), mp.nstr(unify_defect, 5), "->", path)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
