import { proof } from "../../schema/builders";

export default proof({
  label: "prf:surface-state-sum-depends-on-genus",
  of: "prop:surface-state-sum-depends-on-genus",
  title: "Proof: A channel sum over a cell decomposition of a surface depends only on the genus",
  uses: ["prop:surface-state-sum-depends-on-genus"],
  lean: { ref: "qou:QOU.EightfoldWay.StateSumLatticeGaugeFrobeniusAndBringWeierstrass.fhk_pachner_22_flip_invariance" },
});
