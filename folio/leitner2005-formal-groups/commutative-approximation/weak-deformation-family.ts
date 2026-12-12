import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:weak-deformation-family",
  title: "Proposition 6.2.9 (The family $B_\\lambda$)",
  proofs: ["prf:weak-deformation-family"],
  tags: ["weak-deformation", "commutative-approximation"],
  uses: ["prop:skew-poisson-from-group", "def:weak-deformation", "prop:ug-first-order", "prop:dist-presentation"],
  provedIn: { cite: "leitner2005", locator: "Prop. 6.2.9" },
  authorNotes: [
    { kind: "note", date: "2026-12-12", body: "Classified as proved in the cited thesis; the Lean formalisation is tracked by bean qou-v4ds." },
  ],
  cites: ["leitner2005"],
});
