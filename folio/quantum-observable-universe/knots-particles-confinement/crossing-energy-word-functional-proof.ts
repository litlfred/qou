import { proof } from "../../schema/builders";

export default proof({
  label: "prf:crossing-energy-word-functional",
  of: "prop:crossing-energy-word-functional",
  title: "Proof of a crossing-additive functional is a braid invariant only if it is a multiple of the writhe, so the crossing energy depends on the written word unless q equals its inverse",
  lean: { ref: "qou:QOU.StandardModel.CrossingEnergyWordDependence.additive_cancel_iff" },
  uses: ["prop:crossing-energy-word-functional"],
});
