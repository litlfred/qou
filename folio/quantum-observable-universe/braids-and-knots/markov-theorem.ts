import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:markov-theorem",
  title: "Markov's theorem: closed braids are isotopic exactly when the braids are Markov equivalent",
  lean: { ref: "qou:QOU.LinkCarrier.MarkovTheorem", validation: "not_checked" },
  uses: ["def:polygonal-link-type", "prop:alexander-theorem"],
  cites: ["markov1936", "birman1974"],
  tracking: ["qou-9aj2"],
  provedIn: { cite: "birman1974", locator: "Ch. 2 (Markov's theorem, first complete proof)" },
  tags: ["markov-theorem", "markov-moves", "braid-closure", "classical", "link-type"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-01", body: "Lean pending: the statement is formalised (easy direction proved); the hard direction needs a geometric link carrier (PL links up to isotopy) with a closure map from braids, beyond the braid-closure and Markov-move types (F14). Tracked in bean 37dd." },
  ],
});
