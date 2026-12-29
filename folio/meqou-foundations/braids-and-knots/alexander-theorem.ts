import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:alexander-theorem",
  title: "Alexander's theorem: every oriented link is a closed braid",
  lean: { ref: "qou:QOU.MathlibExt.PL.GeomBraid.alexanderTheorem_linkTypes", validation: "leanok" },
  uses: ["def:braid-closure", "def:polygonal-link-type"],
  cites: ["alexander1923", "birman1974"],
  tracking: ["qou-xkvn"],
  tags: ["alexander-theorem", "braid-closure", "classical", "link-type"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Lean (beans qou-1js9, qou-xkvn): `QOU.MathlibExt.PL.GeomBraid.alexanderTheorem_linkTypes` (`QOU/BraidsAndKnots/GenBraid/LinkTypes.lean`) proves the statement for polygonal links in $\\mathbb{R}^3$ up to Δ-equivalence, from `exists_braided` (throwing the edges) and `exists_closureLink` (reading the word). The passage from $S^3$ to $\\mathbb{R}^3$ in the last paragraph is an explanation and not part of the Lean statement. The setting is an ordered field, in fact $\\mathbb{R}$: turning positively is an order condition, and small motions use continuity, so there is no version over a general commutative ring. Axioms: propext, Classical.choice, Quot.sound." },
  ],
});
