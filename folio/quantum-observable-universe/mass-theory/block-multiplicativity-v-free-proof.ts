import { proof } from "../../schema/builders";

export default proof({
  label: "prf:block-multiplicativity-v-free",
  title: "Proof of block-multiplicativity of per-generator $\\hat{V}$",
  uses: [
    "prop:block-multiplicativity-v-free",
    "thm:markov-trace-ring-level",
    "prop:connected-sum-multiplicativity",
  ],
});
