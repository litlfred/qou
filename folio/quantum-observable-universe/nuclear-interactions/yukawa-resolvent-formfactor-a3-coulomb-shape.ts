import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:yukawa-resolvent-formfactor-a3-coulomb-shape",
  lean: {
    ref: "qou:QOU.EightfoldWay.yukawa_resolvent_formfactor_a3_coulomb_shape_statement",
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
      date: "2026-12-18",
      body: "Owner card 2026-12-18 ('Prove items 2-3 as written'): `lean.ref` now points at the bundled `yukawa_resolvent_formfactor_a3_coulomb_shape_statement` (items 1-4). Item 2 is `lattice_resolvent_jet_moment_extraction`: the moments are extracted from any jet solving the cleared resolvent equation in `R[u]/(u^3)` (`IsClearedResolventJet`, existence `cleared_resolvent_jet_exists`), with `Lambda * Lambda^-1 = 1`. Item 3 is `minimal_cusp_free_pole_order_eq_three`: the k = 2, 3 profiles are the unique origin-regular solutions of the Helmholtz pole ladder `D F_(k+1) = 2k F_(k)` from `F_(1) = 1`. Item 4 descent now holds for the defined sequence (`yukawaWallisBinom_recurrence`, `yukawa_shape_sq_defined_strict_descent`). The momentum-to-position identification of the ladder (Fourier transform) is stated in the narrative, not formalised.",
    },
    {
      kind: "status",
      date: "2026-12-18",
      body: "Machine-checked over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `[Field]`, `0` `Matrix`, `0` `ℝ`/`ℂ` imports) in `QOU/EightfoldWay/YukawaResolventFormFactorHierarchyAndA3CoulombShape.lean`. Clause 1: `graph_laplacian_resolvent_positivity_vs_bozejko_speicher`. Clause 2: `yukawaJet2_mul_resolvent_pow` (the jet identity $J_k D^k = 2 + u^3 Q_k$, by induction on $k$) and `lattice_yukawa_moments_from_taylor_jet` (any moments matching the jet are $M_2 = 6k\\Lambda^{-2}$ on every patch, and the stated $M_4$ shift and kurtosis). Clause 3: `radial_envelope_jets_from_helmholtz_stepdown` (the step-down fixes $F_2, F_3, F_4$ up to scale, the $k = 1$ pole, the $k = 2$ cusp, the $k = 3$ zero slope and negative curvature) and `minimal_cusp_free_3d_density_selects_k_eq_3`; the step-down itself and the polynomial ansatz are hypotheses of the statement. Clause 4: `yukawa_resolvent_exact_shape_squares_k1_to_k5`, `shape_square_rational_hierarchy`, `yukawaWallisBinom_recurrence` (proved from Mathlib `Nat.succ_mul_centralBinom_succ` via `pascalBinom_eq_choose`), `yukawa_resolvent_shape_sq_strict_descent_all_k`, `yukawaWallisBinom_shape_sq_strict_descent`, `yukawa_shape_sq_strict_descent_nat`, `pair_potential_helmholtz_stepdown_and_origin_limit`. The former `complete_shape_square_hierarchy_and_3he_target_proximity` (measured ³He window as hypotheses) and the definitional `lattice_yukawa_resolvent_second_moment_invariance_and_kurtosis` are in fsh-guts `deprecated/lean-declarations/2026-12-18-fix14-f5/`.",
    },
  ],
});
