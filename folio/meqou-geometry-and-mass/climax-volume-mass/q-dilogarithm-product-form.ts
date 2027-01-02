import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-dilogarithm-product-form",
  renamedFrom: ["prop:mtower-product-form"],
  title: "The product form of $-\\mathrm{Li}_2^q(-x)$",
  lean: { ref: "qou:QOU.Transcendental.MassTheory.Backing.MtowerProductForm.product_form", validation: "leanok" },
  uses: [],
  proofs: ["prf:q-dilogarithm-product-form"],
  tags: ["mass-tower", "q-dilogarithm"],
});
