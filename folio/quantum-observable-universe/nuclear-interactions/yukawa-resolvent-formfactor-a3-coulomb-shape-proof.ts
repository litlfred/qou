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
    ref: "qou:QOU.EightfoldWay.lattice_yukawa_moments_from_taylor_jet",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body: "Machine-checked clause-by-clause in `QOU/EightfoldWay/YukawaResolventFormFactorHierarchyAndA3CoulombShape.lean`: Item 1 via `graph_laplacian_resolvent_positivity_vs_bozejko_speicher`; Item 2 via `yukawaJet2_mul_resolvent_pow` and `lattice_yukawa_moments_from_taylor_jet`; Item 3 via `radial_envelope_jets_from_helmholtz_stepdown` and `minimal_cusp_free_3d_density_selects_k_eq_3`; Item 4 via `yukawa_resolvent_exact_shape_squares_k1_to_k5`, `shape_square_rational_hierarchy`, `yukawaWallisBinom_recurrence`, `yukawaWallisBinom_shape_sq_strict_descent`, `yukawa_shape_sq_strict_descent_nat` and `pair_potential_helmholtz_stepdown_and_origin_limit`.",
    },
  ],
});
