import { proof } from "../../schema/builders";

export default proof({
  label: "prf:integration",
  title: "Proof of Proposition 6.2.13",
  of: "prop:integration",
  uses: ["prop:integration", "lem:commutator-lemma", "rem:bialgebra-on-cx"],
  cites: ["leitner2005"],
});
