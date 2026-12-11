import { proof } from "../../schema/builders";

export default proof({
  label: "prf:simplicial-jm4-topological-regime-boundary",
  of: "prop:simplicial-jm4-topological-regime-boundary",
  title:
    "Monotonicity of $A(A-1)$ and $A(A-1)(A-2)(A-3)$, four-row content double-sum induction, balanced floor-partition quadratic bounds for $A \\ge 17$, and exhaustive three-branch trichotomy",
  uses: [
    "prop:simplicial-jm4-topological-regime-boundary",
    "prop:alpha-cluster-dumbbell-and-halo-geometry",
    "prop:jucys-murphy-four-row-wigner-cusp",
  ],
  lean: {
    ref: "qou:QOU.Nuclear.SimplicialRegimeBoundary.simplicial_jm4_regime_boundary_package",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Machine-checked item-by-item at Stage T2 (`0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `ModuleCat`, `0` `[Field]`, `0` `field_simp`, `0` `classical`, `0` `ℝ`/`ℂ` imports) in `QOU/Nuclear/SimplicialRegimeBoundary.lean`: Item 1 via `twoSimplicialEdges_lt_twelve_iff` and `few_body_no_k4_cavity_iff`; Item 2 via `two_mul_sum_range_int`, `rect4RowContentSum_eq_double_finset_sum`, `rect4RowContentRing_factored`, `rect4RowContentSum_factored`, and `rect4Row_unique_positive_transition`; Item 3 via `balancedFourRowPart_sum_eq`, `balancedFourRowContentTwo_at_mul_four`, and `balancedFourRowContentTwo_pos_iff_seventeen_le`; Item 4 via `classifyNuclearPhase_mirror_and_isobar_invariant` and `classifyNuclearPhase_trichotomy_and_boundaries`.",
    },
  ],
});
