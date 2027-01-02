import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:channel-shares-classical-limit",
  renamedFrom: ["prop:classical-share-limit", "conj:classical-share-limit"],
  title: "Convergence of $S_3$ restriction shares to classical shares under squared $q$-dimension weights",
  lean: {
    ref: "qou:QOU.BraidKnot.ClassicalShare.shares_converge",
    validation: "leanok",
  },
  uses: ["prop:standard-channel-share-upper-bound"],
  proofs: ["prf:channel-shares-classical-limit"],
  tags: ["convergence", "classical-limit", "branching-rule", "symmetric-group", "hook-length"],
});
