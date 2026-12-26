import { proof } from "../../schema/builders";

export default proof({
  label: "prf:traceless-length-three-braid-words",
  of: "prop:traceless-length-three-braid-words",
  title: "Proof of a reduced braid word of length three on three strands is traceless in the two-dimensional Hecke representation exactly when it is a half-twist word",
  lean: { ref: "qou:QOU.StandardModel.N26ElectronWordAndKoidePhaseBridge.evalLen3_trace_exact_formula" },
  uses: ["prop:traceless-length-three-braid-words"],
});
