import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quantum-integer-excess",
  of: "prop:quantum-integer-excess",
  title: "Proof: A quantum integer exceeds its integer for $q > 1$, and the excess grows with $q$",
  uses: ["prop:quantum-integer-excess"],
  lean: { ref: "qou:QOU.EightfoldWay.dimensional_anomaly_and_qfactor_patch_monotonicity" },
});
