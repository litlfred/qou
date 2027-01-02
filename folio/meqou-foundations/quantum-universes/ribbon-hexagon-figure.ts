import { generatedFigure } from "../../schema/figure-provenance";

/** The hexagon axioms, drawn by sim:braid-ribbons and checked against its block by computations/figures/braid_ribbons/check.mjs. Bean qou-brv1. */
export default generatedFigure({
  label: "fig:ribbon-hexagon",
  caption: "The two hexagon axioms. Left: to take $X$ past $Y \\otimes Z$ in one move is to take it past $Y$ and then past $Z$. Right: to take $X \\otimes Y$ past $Z$ is to take $Y$ past it and then $X$. The associators are left out. Words are read from bottom to top.",
  uses: ["def:rigid-monoidal-category"],
  tags: ["braid", "ribbon"],
});
