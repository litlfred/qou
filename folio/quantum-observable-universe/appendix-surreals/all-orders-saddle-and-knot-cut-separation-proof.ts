import { proof } from "../../schema/builders";

export default proof({
  label: "prf:all-orders-saddle-and-knot-cut-separation",
  of: "thm:all-orders-saddle-and-knot-cut-separation",
  title: "Proof of three-tier saddle growth, $4_1$ Galois parity and five-knot separation",
  uses: ["thm:all-orders-saddle-and-knot-cut-separation", "thm:staged-surreal-lawvere-cuts"],
});
