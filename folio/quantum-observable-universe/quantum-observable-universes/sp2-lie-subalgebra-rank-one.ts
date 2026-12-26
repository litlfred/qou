import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sp2-lie-subalgebra-rank-one",
  title: "Every Lie subalgebra of $\\mathfrak{sp}_2 = \\mathfrak{sl}_2$ has Lie rank at most one",
  lean: { ref: "qou:QOU.Atomicity.LieChain.rank_le_one_of_le_sl",
    validation: "not_checked",
  },
  uses: ["def:fundamental-object", "def:tannaka-dual", "def:maximal-torus"],
  cites: ["fulton-harris1991", "demazuregabriel1980"],
  proofs: ["prf:sp2-lie-subalgebra-rank-one"],
  tags: ["lie-rank", "sl2", "symplectic-lie-algebra", "cartan-subalgebra", "atomicity"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QOU.Confinement Lean module with no block (bean qou-luez, epic qou-qm2d). Module: lean/QOU/Confinement/AtomicityLieChain.lean, no sorry and no axiom. Part 1 is QOU.Atomicity.LieChain.rank_le_one_of_le_sl (via rank_eq_of_lieEquiv and QOU.Atomicity.sl2_subalgebra_rank_le_one in AtomicityLieRank.lean, whose key lemma is sl2_ker_ad_le_span). Part 2: (i)⇔(iii) is QOU.Atomicity.sp_fin_one_eq_sl (AtomicitySelfDualToSymplectic.lean), (i)⇔(ii) is QOU.Atomicity.FormInvariance.annihilates_iff_mem_sp (AtomicityFormInvariance.lean, stated there for any l ⊕ l), the bilinear-form sentence is QOU.Atomicity.TangentForm.tangent_preserves_iff (AtomicityTangentForm.lean), and the rank consequence is LieChain.lie_rank_le_one_of_selfDual. Part 3 is QOU.Atomicity.freeGen_total_iff_subsingleton (AtomicityRankOneOrderSeparation.lean). Part 4 is LieChain.group_rank_le_one_of_selfDual and LieChain.jetTowerChain_of_selfDual; its hypothesis r(G) = rk g is the class QOU.Atomicity.RankGroupEqRankLie (AtomicityGroupRank.lean), which has no instance, and r(G) is the data class AlgebraicGroupRank. The Lean docstring calls rank G = rank Lie G standard without a reductivity hypothesis; it fails for unipotent groups, so the statement here restricts the classical remark to connected reductive groups. AtomicityBridgeFromSelfDuality.lean (freeTower_total_of_selfDual, bridge_does_not_force_rankOne) restates Part 4 on the free tower and is not cited separately." },
  ],
});
