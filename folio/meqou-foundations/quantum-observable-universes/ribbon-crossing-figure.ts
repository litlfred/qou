import { generatedFigure } from "../../schema/figure-provenance";

/** A crossing and its inverse, drawn by sim:tetra-ribbons and checked against its block by computations/figures/tetra_ribbons/check.mjs. Bean qou-brv1. */
export default generatedFigure({
  label: "fig:ribbon-crossing",
  caption: "A crossing and its inverse, drawn as ribbons on a tetrahedron. Each crossing is one tetrahedron, seen along the line joining the midpoints of two opposite edges. Each strand is a ribbon made of the middle thirds of two faces, folded over the edge they share. The dashed ribbon passes behind. In $\\sigma_1$ the strand that rises to the right is in front, in $\\sigma_1^{-1}$ the strand that rises to the left. Where nothing crosses there is no tetrahedron. Words are read from bottom to top. Below: $\\sigma_1\\sigma_1^{-1}$ is two straight strands.",
  uses: ["def:braid-group"],
  tags: ["braid", "ribbon"],
});
