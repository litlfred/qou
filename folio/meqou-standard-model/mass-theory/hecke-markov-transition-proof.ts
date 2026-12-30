import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-markov-transition",
  title: "Proof of Hecke generator as stochastic transition operator",
  lean: { ref: "qou:QOU.MassTheory.Backing.HeckeMarkovTransition.hecke_markov_transition_every_item" },
  uses: ["prop:hecke-markov-transition"],
});
