import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:classical-share-limit",
  renamedFrom: ["conj:classical-share-limit"],
  title: "The shares of the three channels tend to the classical shares",
  lean: { ref: "qou:QOU.BraidKnot.ClassicalShare.shares_converge", validation: "leanok" },
  uses: ["meqou-foundations:prop:channel-shares-classical-limit", "prop:jet-convergence-classical-limit"],
  tags: ["convergence", "classical-limit", "branching-rule", "symmetric-group", "hook-length"],
});
