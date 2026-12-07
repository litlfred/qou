import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fivetwo-trace-field",
  title: "Proof that the $5_2$ saddle cubic has discriminant $-23$, and of the field consequences",
  uses: ["prop:fivetwo-trace-field", "prop:hyperbolic-knot-shape-fields"],
  cites: ["neumann-reid", "thurston1978", "mostow1968"],
  tags: ["five-two", "trace-field", "discriminant", "cubic-field"],
});
