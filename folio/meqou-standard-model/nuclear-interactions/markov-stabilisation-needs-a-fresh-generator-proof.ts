import { proof } from "../../schema/builders";

export default proof({
  label: "prf:markov-stabilisation-needs-a-fresh-generator",
  title: "Proof that Markov stabilisation fails at a repeated generator",
  uses: ["prop:markov-stabilisation-needs-a-fresh-generator"],
});
