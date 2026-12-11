import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:markov-theorem",
  tracking: ["qou-b44n"],
  title: "Markov's theorem: closed braids are isotopic exactly when the braids are Markov equivalent",
  lean: { ref: "qou:QOU.LinkCarrier.MarkovTheorem", validation: "not_checked" },
  uses: ["def:polygonal-link-type", "prop:alexander-theorem"],
  cites: ["markov1936", "birman1974"],
  provedIn: { cite: "birman1974", locator: "Ch. 2 (Markov's theorem, first complete proof)" },
  tags: ["markov-theorem", "markov-moves", "braid-closure", "classical", "link-type"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Cited result (owner card 2026-12-11, verbatim option \"Cite + Lean bean (Recommended)\"): the result is proved in birman1974 (see provedIn), and this paper does not re-prove it in Lean. The lean.ref `QOU.LinkCarrier.MarkovTheorem` is the statement written as a `def … : Prop`; the easy direction is proved in the same file, the hard direction is the cited theorem, and the declaration is a wrapper around it. Formalising the cited theorem in Lean is bean qou-b44n." },
    { kind: "caveat", date: "2026-12-01", body: "Lean pending: the statement is formalised (easy direction proved); the hard direction needs a geometric link carrier (PL links up to isotopy) with a closure map from braids, beyond the braid-closure and Markov-move types (F14). Tracked in bean qou-b44n." },
  ],
});
