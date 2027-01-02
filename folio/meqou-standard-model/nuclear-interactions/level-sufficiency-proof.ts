import { proof } from "../../schema/builders";

export default proof({
  label: "prf:level-sufficiency",
  title: "Proof of Level sufficiency: Markov trace computable in the coarsest confinement algebra",
  uses: ["prop:level-sufficiency", "meqou-foundations:thm:jones-markov-trace", "def:confinement-category"],
});
