import { remark } from "../../schema/builders";

export default remark({
  label: "rem:fivetwo-trace-field-arithmetic",
  title: "The $5_2$ invariant trace field and its one quadratic field",
  interprets: "prop:fivetwo-cubic-field",
  uses: ["prop:fivetwo-cubic-field", "prop:fivetwo-trace-field", "meqou-geometry-and-mass:prop:hyperbolic-knot-shape-fields", "meqou-geometry-and-mass:prop:gluing-criterion", "meqou-geometry-and-mass:prop:shape-field-is-invariant-trace-field"],
  cites: ["neumann-reid", "mostow1968", "prasad1973"],
  tags: ["five-two", "trace-field", "cubic-field", "quadratic-resolvent", "bar-odd"],
});
