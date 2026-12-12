import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:skew-poisson-from-group",
  title: "Proposition 6.2.5 (The skew Poisson structure $\\pi_<$ on $C_x$)",
  proofs: ["prf:skew-poisson-from-group"],
  tags: ["skew-poisson", "commutative-approximation"],
  uses: ["prop:commutative-model", "def:skew-poisson", "rem:dist-quotient-setup"],
  provedIn: { cite: "leitner2005", locator: "Prop. 6.2.5" },
  authorNotes: [
    { kind: "note", date: "2026-12-12", body: "Classified as proved in the cited thesis; the Lean formalisation is tracked by bean qou-v4ds." },
  ],
  cites: ["leitner2005"],
});
