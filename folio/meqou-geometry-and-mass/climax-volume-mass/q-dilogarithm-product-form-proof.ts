import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-dilogarithm-product-form",
  renamedFrom: ["prf:mtower-product-form"],
  of: "prop:q-dilogarithm-product-form",
  title: "Proof of the product form of $-\\mathrm{Li}_2^q(-x)$",
  uses: ["prop:q-dilogarithm-product-form"],
  lean: { ref: "qou:QOU.Transcendental.MassTheory.Backing.MtowerProductForm.product_form" },
});
