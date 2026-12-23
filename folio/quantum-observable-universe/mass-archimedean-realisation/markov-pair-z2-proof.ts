import { proof } from "../../schema/builders";

export default proof({
  label: "prf:markov-pair-z2",
  title: "Proof of All-pairs Markov-trace identity $\\mathrm{tr}_M(\\sigma_i\\sigma_j) = z^2$",
  uses: ["prop:markov-pair-z2"],
});
