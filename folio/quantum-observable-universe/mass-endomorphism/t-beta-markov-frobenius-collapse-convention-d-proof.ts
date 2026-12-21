import { proof } from "../../schema/builders";

export default proof({
  label: "prf:t-beta-markov-frobenius-collapse-convention-d",
  title: "Proof that the Markov trace at convention D is dagger-invariant and positive, with the three-row null cone",
  uses: [
    "prop:t-beta-markov-frobenius-collapse-convention-d",
    "prop:t-beta-markov-frobenius-collapse",
    "prop:categorical-mass-markov",
    "prop:hoefsmit-seminormal-form",
  ],
});
