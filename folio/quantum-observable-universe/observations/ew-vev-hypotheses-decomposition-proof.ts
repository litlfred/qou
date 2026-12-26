import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ew-vev-hypotheses-decomposition",
  of: "prop:ew-vev-hypotheses-decomposition",
  title: "Proof that the electroweak vev fixed point splits into named inputs",
  uses: ["prop:ew-vev-hypotheses-decomposition"],
  lean: { ref: "qou:QOU.StandardModel.EwVevDecomposition.no_single_zero_mode_ruleP" },
});
