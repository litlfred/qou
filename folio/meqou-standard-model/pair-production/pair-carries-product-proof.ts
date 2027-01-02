import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pair-carries-product",
  title: "Proof that the pair carries the product",
  uses: ["prop:pair-carries-product", "prop:pilot-wave-bijection", "meqou-foundations:prop:pilot-waves-joined"],
});
