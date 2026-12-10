import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bond-order-le-three",
  title: "Proof that the channel count is bounded by spatial dimension",
  uses: ["prop:bond-order-le-three", "def:embeddable-knot-operator"],
});
