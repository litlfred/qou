import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mtower-product-form",
  title: "The product form of $-\\mathrm{Li}_2^q(-x)$",
  lean: { ref: "qou:QOU.Transcendental.MassTheory.Backing.MtowerProductForm.product_form", validation: "leanok" },
  uses: ["meqou-geometry-and-mass:prop:q-dilogarithm-product-form", "prop:mtower-q-base"],
  proofs: ["prf:mtower-product-form"],
  tags: ["mass-tower", "q-dilogarithm"],
});
