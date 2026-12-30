import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:oq-su2-q-laplacian-eigenbasis",
  title: "A biorthogonal eigenbasis of the q-Laplacian on O_q(SU(2))",
  lean: { ref: "qou:QOU.FluidDynamics.ComponentLap.peterWeyl_every_item" },
  proofs: ["prf:oq-su2-q-laplacian-eigenbasis"],
  uses: ["prop:weight-block-ladder-q-laplacian", "meqou-foundations:prop:oq-su2-haar-functional"],
  cites: ["klimyk-schmudgen1997"],
  tags: ["q-laplacian", "peter-weyl", "little-q-jacobi", "quantum-su2"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.FluidDynamics.ComponentLap.peterWeyl_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21249." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). Restated over a commutative ring (bean qou-aq30). Lean, sorry-free: `q_ns_component_lap` (`lap_mono_zeta_pow`, `cdiag_sub_isUnit`, `coeff_compPoly_isUnit`, `lap_compPoly`, `compPoly_span`), `q_ns_component_lap_quadrants` (`lap_ag_zeta_pow`, `lap_db_zeta_pow`, `lap_dg_zeta_pow`), `q_ns_component_haar_biorth` (`haar_lap_transpose`), `q_ns_peter_weyl_haar_complete` (`lap_peterWeylVec`, `torus_peterWeylVec`, `haarState_peterWeylVec_eq_zero_of_ne_dual`, `coeff_mem_of_weight_pairing_mem`, `haarState_peterWeylVec_dual_isUnit`, `peterWeylBasis`, `peterWeylBasis_repr_apply`), `q_ns_block_pairing_nondegenerate`, `q_ns_block_self_adjoint` (`lap_block_self_adjoint`, `blockPoly_orthogonal`, `blockPoly_norm_isUnit`, the last sentence)." },
  ],
});
