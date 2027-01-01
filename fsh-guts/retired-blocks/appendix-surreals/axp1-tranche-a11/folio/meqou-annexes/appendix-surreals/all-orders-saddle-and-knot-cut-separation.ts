import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:all-orders-saddle-and-knot-cut-separation",
  title:
    "Three-tier rational saddle growth, amphichiral Galois parity of $4_1$ " +
    "loop coefficients, and five-knot staged-cut non-isomorphism",
  tags: [
    "surreals",
    "lawvere-cuts",
    "kashaev-invariant",
    "saddle-point",
    "asymptotic-expansion",
    "amphichiral-parity",
    "hyperbolic-volume",
  ],
  lean: {
    ref: "qou:QOU.Core.AllOrdersSaddleAndGenericKnotCuts.all_orders_saddle_and_knot_cut_separation",
    validation: "leanok",
  },
  computation: {
    engine: "python",
    script: "computations/probes/all_orders_kashaev_saddle_and_knot_cuts_probe.py",
    witness:
      "computations/probes/all-orders-kashaev-saddle-and-knot-cuts-probe.witness.json",
    status: "verified",
  },
  uses: ["meqou-geometry-and-mass:thm:all-orders-saddle-knot-cuts", "thm:staged-surreal-lawvere-cuts"],
  cites: ["zagier2010", "garoufalidis2018", "bettin-drappeau2019", "lawvere1973", "bugeaud2004"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Exposition block for QOU.Core.AllOrdersSaddleAndGenericKnotCuts (PR #10045): CrudeLogGrowth / SaddleAsymptoticEquiv / PoincareAllOrdersJet over Q with PoincareAllOrdersJet.unique_jet_coeffs, amphichiral_conjugate_saddle_split, omega41Quad_galois_parity (k = 1..8) and omega41Quad_k1_sq_rel_k2 (288 omega_1^2 = 121 omega_2), no_bounded_hom_of_strict_slope_gap, five_canonical_knots_pairwise_nonisomorphic, and StagedCut.AdmitsBoundedDegreeRefinement.",
    },
  ],
});
