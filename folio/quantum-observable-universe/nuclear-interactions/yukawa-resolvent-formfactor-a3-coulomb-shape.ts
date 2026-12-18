import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:yukawa-resolvent-formfactor-a3-coulomb-shape",
  lean: {
    ref: "qou:QOU.EightfoldWay.yukawa_resolvent_shape_sq_strict_descent_all_k",
    validation: "leanok",
  },
  title:
    "Discrete graph-Laplacian $k$-pole Yukawa resolvent form-factor hierarchy, exact lattice second-moment invariance, minimal cusp-free $k = 3$ origin regularity, and rational-square Wallis Coulomb shape descent",
  uses: [
    "def:aether-parameter",
    "prop:framing-spin-orbit-shell-and-yukawa-mirror-coulomb",
  ],
  cites: [
    "bozejko-speicher1991",
    "nolen-schiffer1969",
    "koelink-swarttouw-1994",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/eightfold_way/eightfold_yukawa_resolvent_formfactor_a3_cde_probe.py",
    witness:
      "computations/eightfold_way/eightfold-yukawa-resolvent-formfactor-a3-cde.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  proofs: ["prf:yukawa-resolvent-formfactor-a3-coulomb-shape"],
  tags: [
    "mirror-nuclei",
    "coulomb",
    "yukawa-potential",
    "form-factor",
    "three-body",
    "borromean",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-17",
      body: "Machine-checked over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `[Field]`, `0` `Matrix`, `0` `classical`, `0` `ℝ`/`ℂ` imports) in `QOU/EightfoldWay/YukawaResolventFormFactorHierarchyAndA3CoulombShape.lean`: `graph_laplacian_resolvent_positivity_vs_bozejko_speicher`, `lattice_yukawa_resolvent_second_moment_invariance_and_kurtosis`, `minimal_cusp_free_3d_density_selects_k_eq_3`, `yukawa_resolvent_exact_shape_squares_k1_to_k5`, `yukawa_resolvent_shape_sq_strict_descent_all_k`, `complete_shape_square_hierarchy_and_3he_target_proximity`, `pair_potential_helmholtz_stepdown_and_origin_limit`, and `a3_equilateral_triangle_core_convolution_and_rigid_ceiling`, with zero-instance premise carrier `ThreePoleBorromeanFormFactorPremise`. Certified at 85 decimal places (`q0Anchor = 'proton'`, `0` float64, `0` fitted parameters) in `computations/eightfold_way/eightfold-yukawa-resolvent-formfactor-a3-cde.witness.json` (audit: `docs/audits/2026-12-17-sm-wall7-yukawa-resolvent-formfactor-a3-cde.md`).",
    },
  ],
});
