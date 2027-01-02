import { prose } from "../../schema/builders";

export default prose({
  label: "tm-general-form",
  title: "The general transfer matrix",
  uses: [
    "meqou-standard-model:def:transfer-matrix-operator",
  ],
  tags: [
    "transfer-matrix",
    "hecke-algebra",
    "crossing-coefficients",
    "appendix",
  ],
});
