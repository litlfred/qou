import { proof } from "../../schema/builders";

export default proof({
  label: "prf:chain-ring-linking-weights",
  of: "prop:chain-ring-linking-weights",
  title: "Proof of the linking weights of the Hopf chain and the threaded ring",
  uses: ["prop:chain-ring-linking-weights", "def:molecular-hopf-chain", "def:threading-link"],
  lean: {
    ref: "qou:QOU.Organic.ring_opening_exceeds_closure",
    validation: "not_checked",
  },
});
