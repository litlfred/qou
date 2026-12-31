import { proposition } from "../../schema/builders";

/**
 * Removes "the strand count is odd" as an input: for n strands, the matter part
 * (even exterior part) is closed under conjugation iff n is even, and then it is
 * vector-like. Chiral matter is equivalent to odd n.
 */
export default proposition({
  label: "prop:odd-strands-force-chirality",
  title: "Chiral matter forces an odd number of strands",
  uses: ["meqou-foundations:prop:odd-rank-exterior-chirality", "prop:even-strand-generation"],
  lean: {
    ref: "qou:QOU.StandardModel.OddStrands.odd_strands_force_chirality",
  },
  tags: ["appendix", "standard-model", "chirality", "anomaly"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.StandardModel.OddStrands.odd_strands_force_chirality. Axioms propext, Classical.choice, Quot.sound at most. Issue #21094." },
    {
      kind: "status",
      date: "2026-11-27",
      body:
        "Sorry-free (`OddStrandsForceChirality.lean`), general n. Oddness now " +
        "follows from chirality. Still open: why n = 5 rather than another odd " +
        "number, and the chirality sign. Bean qou-h0zz.",
    },
    {
      kind: "note",
      date: "2026-12-07",
      body:
        "Proof's scope sentence narrowed: evenPart_odd_moment_zero needs [NoZeroSMulDivisors N K], so 'over any commutative ring' now covers items 1-3 and the f-symmetry (evenPart_vectorlike_of_even) only, and the odd-moment vanishing is stated with its no-additive-torsion hypothesis (item 4 and proof). Review sm2 (disagree).",
    },
  ],
});
