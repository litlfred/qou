import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tetrahedron-edge-q-weyl-bridge",
  of: "prop:tetrahedron-edge-q-weyl-bridge",
  title: "Proof of the tetrahedral edge $q$-Weyl algebra and symplectic gluing proposition",
  uses: [
    "prop:tetrahedron-edge-q-weyl-bridge",
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:categorical-lagrangian",
    "meqou-foundations:def:categorical-action",
    "meqou-geometry-and-mass:def:quantum-bloch-group",
    "prop:quantum-dilog-convergence",
  ],
  lean: {
    ref: "qou:QOU.Nuclear.TetrahedronEdgeQWeylBridge.tetrahedron_edge_q_weyl_bridge_package",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-01",
      body: "Proved item-by-item in `QOU/Nuclear/TetrahedronEdgeQWeylBridge.lean` (`0` `sorry`, standard axioms `[propext, Classical.choice, Quot.sound]`): Item 1 via `prod_cyclic_rot1`, `trialityEquiv`, `z_mul_zpp_eq`, `ahatOp'_eq_neg_z_mul_ahatOp`, `ahatOp''_eq_neg_qHalf_zp_mul_ahatOp'`, `ahatOp_eq_neg_zpp_mul_ahatOp''`, `ahatOp_smul_eq_zero_iff`, and `standardShiftQWeylTetrahedron`; Item 2 via `jet1_qweyl_iff_derivation` and `jet2_qweyl_iff_heisenberg`; Item 3 via `seqZinv_comp_seqZpp`, `ahat_bDeltaN_eq_qPow_rem`, `qPow_dvd_ahat_bDeltaN`, `ahat_bDeltaInf_eq_zero`, and `eulerDeriv_tetBulkDilog`; Item 4 via `mul_transpose_sub_apply_eq_sympPair`, `all_sympPair_eq_zero_iff_isSymm`, `weylMonomial_mul`, `weylMonomial_braiding`, `weylMonomial_commute_iff_zpow_eq_one`, `glued_weylMonomials_commute_iff_isSymm`, and `clearedNahmForm_symm_of_commuting_glued_monomials`.",
    },
  ],
});
