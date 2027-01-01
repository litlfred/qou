import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:independent-product-single-site-flip-factorisation",
  renamedFrom: ["prop:branching-qvalue-factorization"],
  title: "Distributive factorisation of a single-site factor flip across an independent finite channel product",
  lean: {
    ref: "qou:QOU.ParticleInteractions.branching_qvalue_factorization",
    validation: "leanok",
  },
  proofs: ["prf:independent-product-single-site-flip-factorisation"],
  tags: ["distributivity", "product-sum-factorisation", "combinatorics", "spectator-cancellation"],
});
