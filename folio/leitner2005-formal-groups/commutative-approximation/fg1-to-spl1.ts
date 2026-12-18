import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:morphism-to-skew-poisson",
  title: "Proposition 6.3.3 (Morphisms of FG1 give morphisms of SPL1)",
  proofs: ["prf:morphism-to-skew-poisson"],
  tags: ["morphisms", "functor"],
  uses: ["def:fg1", "def:spl1", "prop:change-of-coordinates", "lem:commutator-lemma"],
  provedIn: { cite: "leitner2005", locator: "§6.3, Prop. 6.3.3" },
  tracking: ["qou-l633", "qou-y5ov"],
  cites: ["leitner2005"],
});
