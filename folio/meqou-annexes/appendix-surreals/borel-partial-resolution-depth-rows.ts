import { remark } from "../../schema/builders";

export default remark({
  label: "rem:borel-partial-resolution-depth-rows",
  title: "Borel's dimensions at the depth-2 and depth-3 rows",
  interprets: "meqou-geometry-and-mass:prop:bring-natural-field-k-ranks",
  uses: [
    "meqou-geometry-and-mass:prop:bring-natural-field-k-ranks",
    "meqou-geometry-and-mass:prop:bloch-suslin-depth-two-models",
    "meqou-geometry-and-mass:thm:borel-regulator-equals-bloch-wigner",
    "meqou-geometry-and-mass:thm:suslin-k3-bloch-group",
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
