import { generatedFigure } from "../../schema/figure-provenance";

/** The Dirac operator of a crossing, and its square, drawn by sim:braid-ribbons and checked against its block by computations/figures/braid_ribbons/check.mjs. Bean qou-brv1. */
export default generatedFigure({
  label: "fig:ribbon-dirac-braiding",
  caption: "The Dirac operator of a crossing. Top: $D_\\beta$ consists of the crossing of $X$ with $Y$ and the crossing of $Y$ with $X$. Bottom: its square consists of the two double crossings, which is item 1 of the proposition.",
  uses: ["prop:braiding-dirac-twist-defect"],
  tags: ["braid", "ribbon"],
});
