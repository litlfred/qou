import { remark } from "../../schema/builders";

export default remark({
  label: "rem:borel-partial-resolution-depth-rows",
  title: "Borel's dimensions at the depth-2 and depth-3 rows",
  interprets: "prop:borel-partial-resolution",
  uses: [
    "prop:borel-partial-resolution",
    "prop:depth-2-identification-bloch-suslin",
    "thm:borel-regulator-bloch-wigner",
    "thm:suslin-bloch-group",
    "def:weight-two-dilogarithm-model",
    "meqou-geometry-and-mass:thm:ideal-tetrahedron-volume",
    "meqou-geometry-and-mass:thm:figure-eight-complement",
  ],
  tags: [
    "borel-theorem",
    "k-theory",
    "bloch-suslin",
    "beilinson-conjecture",
    "graded-mikusinski",
  ],
});
