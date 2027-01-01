import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:standard-channel-share-upper-bound",
  renamedFrom: ["prop:jet-convergence-classical-limit", "conj:jet-convergence-classical-limit"],
  title: "Uniform upper bound for the $(2,1)$ restriction share under non-negative partition weights",
  lean: {
    ref: "qou:QOU.BraidKnot.ClassicalShare.standard_channel_bound",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:standard-channel-share-upper-bound"],
  cites: ["feray-meliot2012"],
  tags: ["convergence", "classical-limit", "branching-rule", "symmetric-group"],
});
