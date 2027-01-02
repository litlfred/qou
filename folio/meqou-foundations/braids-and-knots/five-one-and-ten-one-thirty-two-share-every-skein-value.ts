import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:five-one-and-ten-one-thirty-two-share-every-skein-value",
  title: "The knots 5_1 and 10_132 have the same value for every HOMFLY–PT skein rule",
  lean: { ref: "qou:BraidKnotOctonion.FiveOneTenOneThirtyTwo.Skein.skein_value" },
  proofs: ["prf:five-one-and-ten-one-thirty-two-share-every-skein-value"],
  uses: ["prop:markov-theorem", "thm:jones-markov-trace"],
  cites: ["livingston-moore-knotinfo", "petrou-hikami2024", "freyd-etal1985", "jones1987"],
  tags: ["skein-relation", "homfly", "jones-polynomial", "torus-knot", "hyperbolic-knot", "markov-moves", "classical"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 19). Lean: BraidKnotOctonion/FiveOneTenOneThirtyTwo.lean. Skein.skein_pair is the equality of the two values, Skein.skein_value (new with this page) is the value. The structure Skein holds the assumptions; normTr_pair applies the equality to the normalised Markov trace of the Hecke algebras. Lean numbers the generators from 0. Not in Lean: that the closures are the knots named, the case of N states as a statement on matrices of crossings, the two parallel copies, the number of strands. Scripts (not in the repository): the value for N = 2, 3, 4 modulo a prime; the two parallel copies with N = 2, whose polynomials were interpolated from residues modulo the prime; SnapPy recognises the closure of the word as 10_132." },
  ],
});
