import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:change-of-coordinates",
  title: "Proposition 6.3.1 (Change of coordinates)",
  proofs: ["prf:change-of-coordinates"],
  tags: ["change-of-coordinates", "skew-poisson-morphism"],
  uses: ["prop:skew-poisson-from-group", "rem:tensor-decomposition", "lem:commutator-lemma"],
  provedIn: { cite: "leitner2005", locator: "§6.3, Prop. 6.3.1" },
  tracking: ["qou-l631", "qou-y5ov"],
  cites: ["leitner2005"],
});
