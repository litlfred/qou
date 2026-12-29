import { remark } from "../../schema/builders";

export default remark({
  label: "rem:mtower-q-base-product-form",
  title: "Readings of the product form, of $h$ and of $z$",
  interprets: "prop:mtower-q-base",
  uses: ["prop:quantum-schur-weyl-duality", "prop:mtower-q-base", "prop:mtower-product-form", "def:quantum-dilogarithm-disambiguation"],
  cites: ["jimbo1986"],
  tags: ["mass-tower", "markov-trace", "q-dilogarithm"],
});
