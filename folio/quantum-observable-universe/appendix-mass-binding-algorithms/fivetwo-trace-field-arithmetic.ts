import { remark } from "../../schema/builders";

export default remark({
  label: "rem:fivetwo-trace-field-arithmetic",
  title: "The $5_2$ invariant trace field and its one quadratic field",
  interprets: "prop:fivetwo-trace-field",
  uses: ["prop:fivetwo-trace-field", "prop:hyperbolic-knot-shape-fields"],
  cites: ["neumann-reid", "thurston1978", "mostow1968"],
  tags: ["five-two", "trace-field", "cubic-field", "quadratic-resolvent", "bar-odd"],
});
