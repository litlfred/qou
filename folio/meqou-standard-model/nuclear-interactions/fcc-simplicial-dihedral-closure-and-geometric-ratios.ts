import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:fcc-simplicial-dihedral-closure-and-geometric-ratios",
  lean: {
    ref: "qou:QOU.Nuclear.HalfTwistDihedralFramingAndPionSphereLadder.tfcg_five_dihedral_classes_explicit",
    validation: "trivial",
  },
  title:
    "Five-class $D_3$ face-centred cubic half-twist dihedral edge shares, strict link-closure monotonicity, and cleared boundary-excess decomposition",
  uses: [
    "meqou-foundations:def:aether-parameter",
    "thm:shared-cluster-octupole-alpha-and-spin-projected-beta",
  ],
  cites: [
    "hafstad-teller1938",
    "ikeda-takigawa-horiuchi1968",
    "cook-dallacasa1987",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/nuclear/ntable_tier2_n44_fcc_cluster_n47_f4_probe.py",
    witness:
      "computations/nuclear/ntable-tier2-n44-fcc-cluster-n47-f4.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  proofs: ["prf:fcc-simplicial-dihedral-closure-and-geometric-ratios"],
  tags: [
    "nuclear-binding",
    "fcc-lattice",
    "alpha-clustering",
    "dihedral-angle",
    "yukawa-potential",
  ],
  authorNotes: [
    { kind: "caveat", date: "2026-12-29", body: "The Lean `tfcg_five_dihedral_classes_explicit` evaluates `[2]_q s_k = q_{1/2}^{4−k}` at `k = 0, …, 4` and the mirror square from the structure-field relations `(q² + 1) z₂ = q³`, `q = q_{1/2}²`; these are power-of-`q` identities, and the lattice cell-count reading is not derived. The conjecture carrier `HalfTwistDihedralPionSphereUnificationClass` in the same file is not a hypothesis of this theorem. Marked trivial under the owner ruling of 2026-12-22 (RT-3 rank 3, owner card 2026-12-29); bean qou-da6d." },
    {
      kind: "status",
      date: "2026-12-17",
      body: "Machine-checked over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms) in `QOU/Nuclear/HalfTwistDihedralFramingAndPionSphereLadder.lean` (`halfTwist_denom_and_full_turn_kms`, `tfcg_cleared_two_q`, `tfcg_cleared_poly_denom`, `tfcg_five_dihedral_classes_explicit`, `tfcg_classical_limit_at_q_half_one`, `tfcg_strict_monotone_and_bulk_lt_half`, `tfcg_five_class_boundary_excess`) and `QOU/Nuclear/FccAlphaClusterSimplicialAndDimensionlessRatiosN44N47F4.lean` (`fcc_layer_nucleon_and_edge_table`, `fcc_layer_edge_partition_identity`, `fcc_dihedral_closure_fraction_identities`, `fcc_dihedral_closure_strictly_increasing`, `fcc_surface_complement_and_asymptotic_16_over_3`, `hafstad_teller_2d3_alpha_polyhedra_and_ne20_twin`, `regular_tetrahedron_quarter_and_third_ratios`, `yukawa_two_pion_compton_diameter_invariants`, `s3_weyl_chambers_order_six_and_braid`, `f4_weyl_fold_higgs_identities_and_positivity`); 18-nuclide AME2020 benchmark and 85-dps evaluations certified (`q0Anchor = 'proton'`, `0` float64, `0` fitted parameters, `selected = 'none'`) in `computations/nuclear/ntable-tier2-n44-fcc-cluster-n47-f4.witness.json`.",
    },
  ],
});
