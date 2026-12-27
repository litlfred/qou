import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cluster-term-not-level-term",
  title: "The cluster terms of the trace of a pure braid are not traces on confinement levels",
  lean: {
    ref: "qou:HeckeTemperleyLieb.ClusterTermNotLevelTerm.clusterTerm_ne_tr_mul_idempotent",
    validation: "validated",
  },
  uses: ["thm:jones-markov-trace", "def:jet-prefix-block-idempotent"],
  proofs: ["prf:cluster-term-not-level-term"],
  tags: ["jet-filtration", "body-order", "markov-trace"],
});
