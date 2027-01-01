import { proof } from "../../schema/builders";

export default proof({
  label: "prf:spacetime-aw3-unimodular-td-pachner",
  of: "thm:spacetime-aw3-unimodular-td-pachner",
  title:
    "Proof of the Askey--Wilson $q$-Heun accessory bijection, unimodular $T_d$ cometric cancellation, and shaped $2 \\leftrightarrow 3$ Pachner Regge cocycle theorem",
  uses: [
    "thm:spacetime-aw3-unimodular-td-pachner",
    "prop:q-cell-fcc-deficit-closed-form",
    "prop:huygens-q-geodesic-caustic-and-belt-folding",
  ],
  lean: {
    ref: "qou:QOU.Spacetime.OpenInterfaceClosures.spacetime_open_interface_closures_package",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Machine-checked item by item in `QOU/Spacetime/OpenInterfaceClosures.lean`: Item 1 (`tl3_rep_exact_relations`, `tl3_e2_and_hecke_sigma_bridge`, `hecke_h3_skein_and_braid`, `hecke_sigma2_skein_and_det`, `aw3_zhedanov_q_commutator_closure`), Item 2 (`bring_joukowski_bar_folding`, `bring_branch_points_fold_to_three`, `aw3_kite_head_accessory_trace`, `takemura_q_heun_accessory_shift_and_bijection`), Item 3 (`td_unimodular_cometric_cancels_linear_drift`, `td_unimodular_vs_raw_linear_drift_contrast`, `fefferman_lightcone_diagonalization`, `polynomial_quantum_stress_separation`), Item 4 (`kashaev_luo_vartanov_pachner_2_3_angle_cocycle`, `pachner_2_3_regge_action_jump`), bundled in `spacetime_open_interface_closures_package`.",
    },
  ],
});
