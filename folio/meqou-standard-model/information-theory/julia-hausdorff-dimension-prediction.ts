import { remark } from "../../schema/builders";

export default remark({
  label: "rem:julia-hausdorff-dimension-prediction",
  interprets: "meqou-geometry-and-mass:def:gravitational-constant",
  title: "Hausdorff-dimension prediction $d_H(q)$ of the Reeb Julia set",
  tags: [
    "hausdorff-dimension",
    "julia-set",
    "information-theory",
    "mcmullen",
    "testable-prediction",
    "gravitational-constant",
  ],
  uses: [
    "meqou-geometry-and-mass:def:gravitational-constant",
    "meqou-foundations:prop:descent-eigenspaces",
  ],
  cites: [
    "mcmullen1998",
  ],
});
