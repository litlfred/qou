import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fivetwo-trace-field",
  title: "Proof that the $5_2$ saddle cubic is irreducible with discriminant $-23$",
  uses: ["prop:fivetwo-trace-field", "meqou-geometry-and-mass:prop:hyperbolic-knot-shape-fields"],
  tags: ["five-two", "trace-field", "discriminant", "cubic-field"],
});
