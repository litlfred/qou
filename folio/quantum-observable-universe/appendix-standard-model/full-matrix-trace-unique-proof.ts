import { proof } from "../../schema/builders";

export default proof({
  label: "prf:full-matrix-trace-unique",
  of: "prop:full-matrix-trace-unique",
  title: "Proof of a tracial functional on a full matrix algebra is a multiple of the trace, and a diagonally twisted trace is tracial only when the twist is scalar",
  lean: { ref: "qou:QOU.StandardModel.OpenStrandTraceUniqueness.diag_twisted_tracial_forces_scalar" },
  uses: ["prop:full-matrix-trace-unique"],
});
