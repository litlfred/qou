import { proof } from "../../schema/builders";

export default proof({
  label: "prf:markov-cost-blind-to-lp-degeneracy",
  title: "Proof: a trace cost with an inserted element cannot move the dual variable off zero",
  uses: ["prop:markov-cost-blind-to-lp-degeneracy"],
});
