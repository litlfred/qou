import { proof } from "../../schema/builders";

export default proof({
  label: "prf:mixed-cable-trace-defect",
  of: "prop:mixed-cable-trace-defect",
  title: "Proof of through the (2,1) mixed cable the trace of a glued pair factorises exactly when one piece is scalar, with an explicit defect",
  lean: { ref: "qou:QOU.StandardModel.N18Recoupling.mixed_cable_defect" },
  uses: ["prop:mixed-cable-trace-defect"],
});
