import { definition } from "../../schema/builders";

export default definition({
  label: "def:sorting-color-energy-gap",
  defines: ["sorting-energy"],
  title: "Sorting energy per crossing as the R-matrix eigenvalue gap",
  tags: ["sorting", "colour-fibre", "energy", "R-matrix", "eigenvalue-gap"],
  uses: ["rem:observation-braid"],
});
