import { generatedFigure } from "../../schema/figure-provenance";

/** The braid relation, drawn by sim:tetra-ribbons and checked against its block by computations/figures/tetra_ribbons/check.mjs. Bean qou-brv1. */
export default generatedFigure({
  label: "fig:ribbon-braid-relation",
  caption: "The braid relation $\\sigma_1\\sigma_2\\sigma_1 = \\sigma_2\\sigma_1\\sigma_2$. On each side three tetrahedra, one for each crossing. The strand from the left stays in front of the other two, and the strand from the right stays behind them. Words are read from bottom to top.",
  uses: ["def:braid-group"],
  tags: ["braid", "ribbon"],
});
