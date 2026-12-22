import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fl-leaves-in-cells",
  title: "Proposition 5.6 (Tetraplectic leaves of $\\mathrm{Sp}(n)$)",
  provedIn: { cite: "fothleitner2003", locator: "§5, Prop. 5.6" },
  proofs: ["prf:fl-leaves-in-cells"],
  uses: ["def:fl-tetraplectic-leaf", "fl-bruhat-decomposition", "lem:fl-kappa-multiplicative", "lem:fl-embeddings-respect", "prop:fl-action-multiplicative"],
  cites: ["fothleitner2003"],
});
