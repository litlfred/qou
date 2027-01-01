import { proof } from "../../schema/builders";

export default proof({
  label: "prf:markov-prefactor-resummation",
  title: "Proof of the values of the Markov trace on distinct generators and of their resummation",
  uses: ["prop:markov-prefactor-resummation", "meqou-foundations:thm:markov-trace-ring-level"],
  lean: { ref: "qou:HeckeTemperleyLieb.MarkovPrefactorResummation.markov_prefactor_resummation" },
});
