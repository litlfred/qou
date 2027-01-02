import { proof } from "../../schema/builders";

export default proof({
  label: "prf:shape-field-is-invariant-trace-field",
  of: "prop:shape-field-is-invariant-trace-field",
  title: "Proof: rational vertices, and the cross-ratio as a quotient of traces",
  uses: ["prop:shape-field-is-invariant-trace-field"],
  lean: { ref: "qou:MathlibExt.InvariantTraceField.shape_field_is_invariant_trace_field" },
});
