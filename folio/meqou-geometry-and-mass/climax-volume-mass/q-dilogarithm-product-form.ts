import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-dilogarithm-product-form",
  title: "Absolutely convergent logarithm-product form of the $q$-dilogarithm $-\\mathrm{Li}_2^q(-x)$",
  lean: {
    ref: "qou:QOU.Transcendental.MassTheory.Backing.MtowerProductForm.product_form",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:q-dilogarithm-product-form"],
  tags: ["q-dilogarithm", "archimedean", "product-form"],
});
