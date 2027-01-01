import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bar-fixed-normal-forms",
  of: "prop:bar-fixed-normal-forms",
  title: "The bar involution fixes no standard basis element except $1$",
  uses: ["prop:bar-fixed-normal-forms", "meqou-foundations:def:bar-involution", "meqou-foundations:prop:hecke-standard-basis"],
});
