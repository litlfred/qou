import { proof } from "../../schema/builders";

export default proof({
  label: "prf:block-multiplicativity-v-free",
  title: "Proof of block-multiplicativity of per-generator $\\hat{V}$",
  uses: [
    "prop:block-multiplicativity-v-free",
    "meqou-foundations:thm:markov-trace-ring-level",
    "meqou-foundations:prop:connected-sum-multiplicativity",
  ],
});
