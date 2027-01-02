import { proof } from "../../schema/builders";

export default proof({
  label: "prf:degree-k-crossing-is-a-product-of-passes",
  title: "Proof that a crossing of degree k is a product of crossings of degree two",
  uses: ["thm:degree-k-crossing-is-a-product-of-passes"],
});
