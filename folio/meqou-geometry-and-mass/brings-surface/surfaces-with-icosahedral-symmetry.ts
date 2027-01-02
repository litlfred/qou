import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:surfaces-with-icosahedral-symmetry",
  title: "Surfaces with icosahedral symmetry",
  lean: { ref: "qou:QOU.BringsSurface.A5LeastHyperbolicChi.chi_le_neg_six_of_A5_map" },
  proofs: ["prf:surfaces-with-icosahedral-symmetry"],
  uses: ["prop:hurwitz-bound-combinatorial-surface", "prop:s5-free-hypermap-least-genus-four", "thm:hurwitz-dart-walk-and-chevalley-weil-a5"],
  cites: ["farkas-kra1992", "broughton1991", "kimura2003", "chevalley-weil1934"],
  tags: ["brings-surface", "riemann-hurwitz", "alternating-group", "least-genus"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 14). Lean: item 1 chi_le_neg_six_of_A5_map (the hypothesis is chi at most -2, which is chi < 0 for an even number). Item 2, the arithmetic: a5_hyperbolic_genus_small gives that g is 4, 5 or 6; that h = 0 and the branching orders are forced is on the page only. Item 3: genus_four_or_five_of_A5_irreducible and genus_eq_four_of_A5_irreducible_and_S5 for the arithmetic; A5NoSixDim.genus_eq_four_of_A5_irreducible has the version of the last sentence (S_5, g = 4) in which the dimensions of the representations are not assumed; the sentence 'g is 4 or 5' takes the list 1, 3, 4, 5 as its hypothesis. The existence in item 2, the passage from a Riemann surface to a map, and item 4 are on the page only." },
  ],
});
