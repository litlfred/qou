import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-weight-trace-charge-symmetric",
  title: "Proof that Hecke weight-space traces are charge symmetric",
  uses: ["prop:hecke-weight-trace-charge-symmetric"],
  lean: { ref: "qou:QOU.Nuclear.HeckeWeightTraceMirror.jimbo_weight_trace_mirror_q" },
});
