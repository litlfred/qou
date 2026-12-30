import { proof } from "../../schema/builders";

export default proof({
  label: "prf:binding-functional-is-the-log",
  title: "Proof that the logarithmic binding functional is extensive and the linear one is not",
  uses: ["prop:binding-functional-is-the-log", "meqou-geometry-and-mass:def:mass-identity", "prop:cauchy-log-uniqueness", "prop:markov-stabilisation-needs-a-fresh-generator"],
});
