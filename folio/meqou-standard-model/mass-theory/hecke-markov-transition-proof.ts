import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-markov-transition",
  title: "Proof of Hecke generator as stochastic transition operator",
  uses: ["prop:hecke-markov-transition"],
});
