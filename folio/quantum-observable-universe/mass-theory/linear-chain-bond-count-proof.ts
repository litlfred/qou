import { proof } from "../../schema/builders";

export default proof({
  label: "prf:linear-chain-bond-count",
  title: "Proof of the linear-chain bond count",
  uses: ["prop:linear-chain-bond-count", "def:atomic-braid"],
});
