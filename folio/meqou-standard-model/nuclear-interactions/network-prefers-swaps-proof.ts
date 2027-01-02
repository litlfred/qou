import { proof } from "../../schema/builders";

export default proof({
  label: "prf:network-prefers-swaps",
  of: "prop:network-prefers-swaps",
  title: "Doubled conductances outweigh the missing edge",
  lean: { ref: "qou:QOU.Nuclear.NetworkPrefersSwaps.swaps_ge_loop" },
  uses: ["prop:network-prefers-swaps"],
});
