import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:operator-multipole-and-port-completeness",
  title:
    "Algebraic operator, multipole, cumulant, and comparison-boundary completeness",
  lean: {
    ref: "qou:QOU.Core.OperatorAndMultipoleCompleteness.operator_and_multipole_completeness_package",
    validation: "leanok",
  },
  uses: ["prop:subset-cumulant-recursion"],
  cites: ["humphreys1990", "macdonald1995", "stanley2011-ec1", "wigner1937"],
  computation: {
    engine: "mpmath",
    script:
      "computations/eightfold_way/kaon_pion_selection_and_completeness_probe.py",
    witness:
      "computations/eightfold_way/kaon-pion-selection-and-completeness.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  tags: [
    "mass-theory",
    "operator-completeness",
    "multipole-invariants",
    "wigner-supermultiplet",
    "mobius-inversion",
    "comparison-boundary",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Proved at Stage T2 over arbitrary `[CommRing R]` (`0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `ModuleCat`, `0` `[Field]`, `0` `classical`, `0` `ℝ`/`ℂ`, `0` division `/`) in `QOU/Core/OperatorAndMultipoleCompleteness.lean` (`powerSum_add_four_of_trace_zero`, `powerSum_mem_chevalleySubringA3`, `wignerProj_partition_of_unity`, `wignerProj_pairwise_orthogonal`, `wignerProj_cleared_idempotent`, `SpinIsospinCentralizer.four_smul_eq_proj_sum`, `SpinIsospinCentralizer.proj_cleared_linear_independent`, `mobius_three_body_reconstruction_and_cluster_vanishing`, `isobaric_atomic_qbeta_decomposition`, and bundled package `operator_and_multipole_completeness_package`), paired with the `S_d`-Haar three-port uniform occupancy theorem in `QOU/Nuclear/S3HaarUniformThreePortPlacement.lean` (`card_mul_occupancy_haarThreePortWeight_factorial`, `haarSeed_symmetricSaturatedStrandPlacement`) and 85-dps witness `computations/eightfold_way/kaon-pion-selection-and-completeness.witness.json` (`w8a3`).",
    },
  ],
});
