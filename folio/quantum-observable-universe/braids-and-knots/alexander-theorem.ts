import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:alexander-theorem",
  title: "Alexander's theorem: every oriented link is a closed braid",
  lean: { ref: "qou:QOU.LinkCarrier.AlexanderTheorem", validation: "not_checked" },
  uses: ["def:braid-closure", "def:polygonal-link-type"],
  cites: ["alexander1923", "birman1974"],
  tracking: ["qou-xkvn"],
  provedIn: { cite: "alexander1923", locator: "the lemma of the paper; modern account in birman1974, Ch. 2" },
  tags: ["alexander-theorem", "braid-closure", "classical", "link-type"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-01", body: "Lean pending: the statement is formalised; the proof needs a geometric link carrier (PL links up to isotopy) with a closure map from braids and the braiding of link diagrams, beyond the braid-closure and Markov-move types (F14). Tracked in bean 1js9." },
  ],
});
