import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tetrahedron-edge-q-weyl-bridge",
  lean: {
    ref: "qou:QOU.Nuclear.TetrahedronEdgeQWeylBridge.tetrahedron_edge_q_weyl_bridge_complete",
    validation: "validated",
  },
  title:
    "Tetrahedral edge $q$-Weyl algebra $\\mathcal{W}_q(\\Delta)$: $\\mathbb{Z}_3$ triality, tangent Heisenberg shadow, block annihilation, and Neumann--Zagier symplectic gluing",
  uses: [
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:categorical-lagrangian",
    "meqou-foundations:def:categorical-action",
    "meqou-geometry-and-mass:def:quantum-bloch-group",
    "prop:quantum-dilog-convergence",
  ],
  cites: [
    "kashaev1998",
    "chekhov-fock1999",
    "dimofte-gaiotto-gukov2013",
    "neumann-zagier1985",
  ],
  proofs: ["prf:tetrahedron-edge-q-weyl-bridge"],
  tags: [
    "tetrahedron",
    "q-weyl-algebra",
    "quantum-dilogarithm",
    "neumann-zagier",
    "symplectic-gluing",
    "triality",
    "ahat-polynomial",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-01",
      body: "Proved over arbitrary `[CommRing R]` (`0` `sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports, `0` analytic `log`) in `QOU/Nuclear/TetrahedronEdgeQWeylBridge.lean`: `QWeylTetrahedron`, `prod_cyclic_rot1`, `prod_cyclic_rot2`, `trialityEquiv`, `ahatOp'_eq_neg_z_mul_ahatOp`, `ahatOp''_eq_neg_qHalf_zp_mul_ahatOp'`, `ahatOp_eq_neg_zpp_mul_ahatOp''`, `ahatOp_smul_eq_zero_iff`, `standardShiftQWeylTetrahedron`, `jet1_qweyl_iff_derivation`, `jet2_qweyl_iff_heisenberg`, `seqZinv_comp_seqZpp`, `ahat_bDeltaN_eq_qPow_rem`, `qPow_dvd_ahat_bDeltaN`, `ahat_bDeltaInf_eq_zero`, `eulerDeriv_tetBulkDilog`, `weylMonomial_braiding`, `all_sympPair_eq_zero_iff_isSymm`, `glued_weylMonomials_commute_iff_isSymm`, `clearedNahmForm_symm_of_commuting_glued_monomials`, and `tetrahedron_edge_q_weyl_bridge_package`.",
    },
  ],
});
