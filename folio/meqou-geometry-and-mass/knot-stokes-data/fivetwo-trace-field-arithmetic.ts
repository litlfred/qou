import { remark } from "../../schema/builders";

export default remark({
  label: "rem:fivetwo-trace-field-arithmetic",
  renamedFrom: ["meqou-annexes:rem:fivetwo-trace-field-arithmetic"],
  title: "The $5_2$ invariant trace field and its one quadratic field",
  interprets: "prop:fivetwo-cubic-field",
  uses: ["prop:fivetwo-cubic-field", "prop:fivetwo-trace-field", "prop:hyperbolic-knot-shape-fields", "prop:gluing-criterion", "prop:shape-field-is-invariant-trace-field"],
  cites: ["neumann-reid", "mostow1968", "prasad1973"],
  tags: ["five-two", "trace-field", "cubic-field", "quadratic-resolvent", "bar-odd"],
});
