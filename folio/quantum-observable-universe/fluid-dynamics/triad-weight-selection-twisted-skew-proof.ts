import { proof } from "../../schema/builders";

export default proof({
  label: "prf:triad-weight-selection-twisted-skew",
  of: "prop:triad-weight-selection-twisted-skew",
  title: "Proof: Selection rule and twisted skew symmetry of transfer between weight blocks",
  uses: ["prop:triad-weight-selection-twisted-skew"],
  lean: { ref: "qou:QOU.FluidDynamics.HaarTriadWeight.coupling_plus_skew_on_support" },
});
