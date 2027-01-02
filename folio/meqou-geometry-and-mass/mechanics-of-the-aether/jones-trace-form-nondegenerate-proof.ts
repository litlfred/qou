import { proof } from "../../schema/builders";

export default proof({
  label: "prf:jones-trace-form-nondegenerate",
  of: "prop:jones-trace-form-nondegenerate",
  title: "Proof: When the Temperley–Lieb trace form is nondegenerate",
  uses: ["prop:jones-trace-form-nondegenerate"],
  lean: { ref: "qou:QOU.FluidDynamics.AetherTLCell.jones_trace_form_nondegenerate" },
});
