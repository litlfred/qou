import { remark } from "../../schema/builders";

export default remark({
  label: "rem:confinement-lp-quadratic",
  interprets: "prop:confinement-lp",
  title: "Quadratic extension of the confinement program",
  uses: ["prop:confinement-lp", "meqou-geometry-and-mass:prop:frobenius-gram-matrix"],
  tags: ["quadratic-programming", "confinement", "gram-matrix"],
});
