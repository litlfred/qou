import { proof } from "../../schema/builders";

export default proof({
  label: "prf:product-of-hecke-crossings-is-cubic",
  of: "prop:product-of-hecke-crossings-is-cubic",
  title: "Proof that a product of two commuting Hecke crossings obeys a minimal cubic relation",
  uses: ["prop:product-of-hecke-crossings-is-cubic"],
});
