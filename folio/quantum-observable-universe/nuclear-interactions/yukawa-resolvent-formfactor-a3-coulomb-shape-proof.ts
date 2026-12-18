import { proof } from "../../schema/builders";

export default proof({
  label: "prf:yukawa-resolvent-formfactor-a3-coulomb-shape",
  of: "thm:yukawa-resolvent-formfactor-a3-coulomb-shape",
  title:
    "Ordered-ring resolvent bounds, second-order dispersion jet expansion, exponential-envelope origin jets, central-binomial Wallis descent, and polynomial Helmholtz differentiation",
  uses: [
    "thm:yukawa-resolvent-formfactor-a3-coulomb-shape",
    "prop:framing-spin-orbit-shell-and-yukawa-mirror-coulomb",
  ],
  lean: {
    ref: "qou:QOU.EightfoldWay.complete_shape_square_hierarchy_and_3he_target_proximity",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-17",
      body: "Machine-checked clause-by-clause in `QOU/EightfoldWay/YukawaResolventFormFactorHierarchyAndA3CoulombShape.lean`: Clause 1 via `graph_laplacian_resolvent_positivity_vs_bozejko_speicher`; Clause 2 via `lattice_yukawa_resolvent_second_moment_invariance_and_kurtosis`; Clause 3 via `minimal_cusp_free_3d_density_selects_k_eq_3`; Clause 4 via `yukawa_resolvent_exact_shape_squares_k1_to_k5`, `yukawa_resolvent_shape_sq_strict_descent_all_k`, `complete_shape_square_hierarchy_and_3he_target_proximity`, and `pair_potential_helmholtz_stepdown_and_origin_limit`.",
    },
  ],
});
