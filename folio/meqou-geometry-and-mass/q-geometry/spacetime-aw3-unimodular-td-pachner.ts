import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:spacetime-aw3-unimodular-td-pachner",
  lean: {
    ref: "qou:QOU.Spacetime.OpenInterfaceClosures.spacetime_open_interface_closures_package",
  },
  title:
    "Askey--Wilson $q$-Heun accessory bijection on $(2, 1)$ kite heads, unimodular $T_d$ cometric cancellation of linear anisotropy drift, and the shaped $2 \\leftrightarrow 3$ Pachner Regge cocycle",
  uses: [
    "meqou-foundations:def:categorical-reeb",
    "meqou-foundations:def:categorical-q-reeb-flow",
    "thm:reeb-hodge-continuum-maxwell-limit",
    "prop:q-cell-fcc-deficit-closed-form",
    "prop:huygens-q-geodesic-caustic-and-belt-folding",
    "prop:colour-cubic-inversion-symmetry",
  ],
  cites: [
    "zhedanov1991",
    "takemura2018",
    "baseilhac-tsujimoto-vinet-zhedanov2019",
    "kashaev-luo-vartanov2016",
    "pachner1991",
    "regge1961",
    "bring1786",
  ],
  proofs: ["prf:spacetime-aw3-unimodular-td-pachner"],
  tags: [
    "askey-wilson-algebra",
    "q-heun-equation",
    "temperley-lieb",
    "reeb-metric",
    "tetrahedral-homogenization",
    "pachner-moves",
    "regge-calculus",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Stage-T2 machine-checked over arbitrary `[CommRing R]` (`0` `sorry`, `0` custom axioms, `0` `Matrix`/`Module`/`LinearMap`/`[Field]`/`field_simp` imports, `0` `ℝ`/`ℂ` imports, `0` `classical`) in `QOU/Spacetime/OpenInterfaceClosures.lean`: `tl3_rep_exact_relations`, `tl3_e2_and_hecke_sigma_bridge`, `hecke_h3_skein_and_braid`, `hecke_sigma2_skein_and_det`, `aw3_zhedanov_q_commutator_closure`, `aw3_kite_head_accessory_trace`, `bring_joukowski_bar_folding`, `bring_branch_points_fold_to_three`, `takemura_q_heun_accessory_shift_and_bijection` (closing `open:q-heun-accessory-holonomy-map` on `(2,1)` kite heads, RT-06), `td_unimodular_cometric_cancels_linear_drift`, `td_unimodular_vs_raw_linear_drift_contrast`, `fefferman_lightcone_diagonalization`, `polynomial_quantum_stress_separation` (closing `open:uniaxial-viscosity-reconciliation`, RT-07), `kashaev_luo_vartanov_pachner_2_3_angle_cocycle`, `pachner_2_3_regge_action_jump`, and `spacetime_open_interface_closures_package`. Companion 85-dps witness: `computations/spacetime/pachner-2-3-regge-cocycle.witness.json` (bean `qou-w4s4`).",
    },
  ],
});
