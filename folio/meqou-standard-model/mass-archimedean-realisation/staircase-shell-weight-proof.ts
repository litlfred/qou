import { proof } from "../../schema/builders";

export default proof({
  label: "prf:staircase-shell-weight",
  title: "Proof that the staircase block has Markov trace zero",
  uses: ["prop:staircase-shell-weight", "prop:markov-weight-vanishing-order"],
});
