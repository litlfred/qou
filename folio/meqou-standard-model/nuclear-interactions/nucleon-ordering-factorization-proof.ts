import { proof } from "../../schema/builders";

export default proof({
  label: "prf:nucleon-ordering-factorization",
  title: "Proof of Nucleon-level ordering factorization via jet-descended confinement",
  uses: ["prop:nucleon-ordering-factorization", "meqou-foundations:thm:jones-markov-trace"],
});
