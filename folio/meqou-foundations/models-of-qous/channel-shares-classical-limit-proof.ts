import { proof } from "../../schema/builders";

export default proof({
  label: "prf:channel-shares-classical-limit",
  title: "Proof of prop:channel-shares-classical-limit",
  proves: "prop:channel-shares-classical-limit",
  uses: ["prop:channel-shares-classical-limit", "prop:standard-channel-share-upper-bound"],
  tags: ["convergence", "classical-limit", "branching-rule", "symmetric-group", "hook-length"],
});
