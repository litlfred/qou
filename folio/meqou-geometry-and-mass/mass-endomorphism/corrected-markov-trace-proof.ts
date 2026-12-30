import { proof } from "../../schema/builders";

export default proof({
  label: "prf:corrected-markov-trace",
  title: "Proof of the Markov trace of $\\sigma_0\\sigma_1\\sigma_0$",
  uses: ["prop:corrected-markov-trace"],
});
