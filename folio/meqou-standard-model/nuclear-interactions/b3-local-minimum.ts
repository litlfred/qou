import { remark } from "../../schema/builders";

export default remark({
  label: "rem:b3-local-minimum",
  title:
    "$\\mathcal{B}_3$ is feasible but not selected by the confinement LP",
  interprets: "meqou-geometry-and-mass:prop:confinement-lp",
  tags: [
    "b3",
    "local-minimum",
    "gram-matrix",
    "eigenvalue",
    "confinement",
  ],
  uses: [
    "meqou-geometry-and-mass:prop:confinement-lp",
  ],
});
