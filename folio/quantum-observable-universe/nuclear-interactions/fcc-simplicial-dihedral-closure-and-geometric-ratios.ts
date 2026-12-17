import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:fcc-simplicial-dihedral-closure-and-geometric-ratios",
  lean: {
    ref: "qou:QOU.Nuclear.HalfTwistDihedralFramingAndPionSphereLadder.tfcg_five_dihedral_classes_explicit",
    validation: "leanok",
  },
  title:
    "Five-class $D_3$ face-centred cubic half-twist dihedral edge shares, strict link-closure monotonicity, and cleared boundary-excess decomposition",
  uses: [
    "def:aether-parameter",
    "thm:shared-cluster-octupole-alpha-and-spin-projected-beta",
  ],
  cites: [
    "hafstad-teller1938",
    "ikeda-takigawa-horiuchi1968",
    "cook-dallacasa1987",
    "ame2020",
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
    {
      kind: "status",
      date: "2026-12-17",
      body: "Machine-checked over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms) in `QOU/Nuclear/HalfTwistDihedralFramingAndPionSphereLadder.lean` (`halfTwist_denom_and_full_turn_kms`, `tfcg_cleared_two_q`, `tfcg_cleared_poly_denom`, `tfcg_five_dihedral_classes_explicit`, `tfcg_classical_limit_at_q_half_one`, `tfcg_strict_monotone_and_bulk_lt_half`, `tfcg_five_class_boundary_excess`); closed tetrahedral layer dihedral fractions $\\alpha_{\\mathrm{dih}}(L_n)$, $2 D_3$ Hafstad--Teller $\\alpha$-polyhedra, 18-nuclide AME2020 benchmark, $K_4$ $1/4$ vs $1/3$ geometric ratios, and $|S_3| = 6$ Weyl-chamber Higgs fold certified at 85 decimal places (`q0Anchor = 'proton'`, `0` float64, `0` fitted parameters, `selected = 'none'`) in `computations/nuclear/ntable-tier2-n44-fcc-cluster-n47-f4.witness.json`.",
    },
  ],
});
