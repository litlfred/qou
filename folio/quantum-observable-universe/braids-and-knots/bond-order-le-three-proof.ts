import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bond-order-le-three",
  title: "Proof of Bond order bounded by spatial dimension",
  uses: ["prop:bond-order-le-three", "def:embeddable-knot-operator"],
});
