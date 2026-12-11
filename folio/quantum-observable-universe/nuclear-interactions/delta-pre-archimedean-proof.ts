import { proof } from "../../schema/builders";

export default proof({
  label: "prf:delta-pre-archimedean",
  title: "Proof that folds commute with the neutron-proton difference and the archimedean realisation does not",
  uses: ["prop:delta-pre-archimedean", "def:archimedean-realization-functor", "prop:neutron-qvalue-symbolic"],
});
