import { generatedFigure } from "../../schema/figure-provenance";

/** A crossing and its inverse, drawn by sim:braid-ribbons and checked against its block by computations/figures/braid_ribbons/check.mjs. Bean qou-brv1. */
export default generatedFigure({
  label: "fig:ribbon-crossing",
  caption: "A crossing and its inverse. In $\\sigma_1$ the strand that rises to the right is in front, in $\\sigma_1^{-1}$ the strand that rises to the left. Words are read from bottom to top. Below: $\\sigma_1\\sigma_1^{-1}$ is two straight strands.",
  uses: ["def:braid-group"],
  tags: ["braid", "ribbon"],
});
