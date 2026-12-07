import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hyperbolic-knot-shape-fields",
  title: "Proof of the exact gluing equations over the shape fields of $4_1$, $5_2$, $6_1$, $7_2$",
  uses: ["prop:hyperbolic-knot-shape-fields"],
  cites: ["thurston1978", "neumann-zagier1985"],
});
