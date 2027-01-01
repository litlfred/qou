import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:branching-qvalue-factorization",
  title:
    "Exact factorization of the branching Q-value",
  tags: [
    "factorization",
    "q-value",
    "character-sum",
    "exact",
    "branching",
  ],
  lean: { ref: "qou:QOU.ParticleInteractions.branching_qvalue_factorization",
    validation: "leanok",
  },
  uses: [
    "meqou-foundations:prop:independent-product-single-site-flip-factorisation","def:spectator-normalization"],
});
