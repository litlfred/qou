import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pair-carries-product",
  title: "Proof that the pair carries the product",
  uses: ["prop:pair-carries-product", "prop:bent-process-bijection"],
});
