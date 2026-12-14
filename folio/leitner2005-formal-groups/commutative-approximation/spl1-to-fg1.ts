import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:spl1-to-fg1",
  title: "Proposition 6.3.2 (Morphisms of SPL1 integrate)",
  proofs: ["prf:spl1-to-fg1"],
  tags: ["morphisms", "functor"],
  uses: ["def:spl1", "def:fg1", "prop:integration", "lem:commutator-lemma"],
  provedIn: { cite: "leitner2005", locator: "Prop. 6.3.2" },
  authorNotes: [
    { kind: "note", date: "2026-12-12", body: "Classified as proved in the cited thesis; the Lean formalisation is tracked by bean qou-v4ds." },
  ],
  cites: ["leitner2005"],
});
