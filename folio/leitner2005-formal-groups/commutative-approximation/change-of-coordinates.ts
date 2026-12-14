import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:change-of-coordinates",
  title: "Proposition 6.3.1 (Change of coordinates)",
  proofs: ["prf:change-of-coordinates"],
  tags: ["change-of-coordinates", "skew-poisson-morphism"],
  uses: ["prop:skew-poisson-from-group", "rem:tensor-decomposition", "lem:commutator-lemma"],
  provedIn: { cite: "leitner2005", locator: "Prop. 6.3.1" },
  authorNotes: [
    { kind: "note", date: "2026-12-12", body: "Classified as proved in the cited thesis; the Lean formalisation is tracked by bean qou-v4ds." },
  ],
  cites: ["leitner2005"],
});
