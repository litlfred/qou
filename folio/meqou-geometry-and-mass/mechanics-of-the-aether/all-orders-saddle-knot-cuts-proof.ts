import { proof } from "../../schema/builders";

export default proof({
  label: "prf:all-orders-saddle-knot-cuts",
  renamedFrom: ["prf:all-orders-saddle-and-knot-cut-separation"],
  title: "Proof of the rational saddle hierarchy, $4_1$ Galois parity, and five-knot cut separation",
  of: "thm:all-orders-saddle-knot-cuts",
  uses: ["thm:all-orders-saddle-knot-cuts"],
});
