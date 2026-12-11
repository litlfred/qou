import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:alexander-theorem",
  tracking: ["qou-twvk"],
  title: "Alexander's theorem: every oriented link is a closed braid",
  lean: { ref: "qou:QOU.LinkCarrier.AlexanderTheorem", validation: "not_checked" },
  uses: ["def:braid-closure", "def:polygonal-link-type"],
  cites: ["alexander1923", "birman1974"],
  provedIn: { cite: "alexander1923", locator: "the lemma of the paper; modern account in birman1974, Ch. 2" },
  tags: ["alexander-theorem", "braid-closure", "classical", "link-type"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Cited result (owner card 2026-12-11, verbatim option \"Cite + Lean bean (Recommended)\"): the result is proved in alexander1923 (see provedIn), and this paper does not re-prove it in Lean. The lean.ref `QOU.LinkCarrier.AlexanderTheorem` is the statement written as a `def … : Prop` on a link model without geometry; it is a wrapper around the cited theorem and proves nothing. Formalising the cited theorem in Lean is bean qou-twvk." },
    { kind: "caveat", date: "2026-12-01", body: "Lean pending: the statement is formalised; the proof needs a geometric link carrier (PL links up to isotopy) with a closure map from braids and the braiding of link diagrams, beyond the braid-closure and Markov-move types (F14). Tracked in bean qou-twvk." },
  ],
});
