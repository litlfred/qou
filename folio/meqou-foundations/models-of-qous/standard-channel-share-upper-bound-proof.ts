import { proof } from "../../schema/builders";

export default proof({
  label: "prf:standard-channel-share-upper-bound",
  title: "Proof of prop:standard-channel-share-upper-bound",
  proves: "prop:standard-channel-share-upper-bound",
  uses: ["prop:standard-channel-share-upper-bound"],
  tags: ["convergence", "classical-limit", "branching-rule", "symmetric-group"],
});
