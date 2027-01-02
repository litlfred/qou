import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:markov-theorem",
  title: "Markov's theorem: closed braids are isotopic exactly when the braids are Markov equivalent",
  lean: { ref: "qou:QOU.MathlibExt.PL.GeomBraid.markovTheorem_linkTypes", validation: "leanok" },
  uses: ["def:polygonal-link-type", "prop:alexander-theorem"],
  cites: ["markov1936", "birman1974"],
  tracking: ["qou-9aj2"],
  tags: ["markov-theorem", "markov-moves", "braid-closure", "classical", "link-type"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Lean (beans qou-37dd, qou-9aj2): `QOU.MathlibExt.PL.GeomBraid.markovTheorem_linkTypes` (`QOU/BraidsAndKnots/GenBraid/LinkTypes.lean`) proves both directions for polygonal links in $\\mathbb{R}^3$ up to Δ-equivalence; the bijection is `braidClosureEquiv`, the sentence on invariants `linkInvariantEquiv`, and `library_markov` is the form for the Artin braid groups of the library. First half: `closedBraidEquiv_iff_deltaEquiv`; second half: `isotopyInvariant` and `StabStep.words`. The setting is $\\mathbb{R}$: turning positively is an order condition and the data are projective coordinates, so there is no version over a general commutative ring. Axioms: propext, Classical.choice, Quot.sound." },
  ],
});
