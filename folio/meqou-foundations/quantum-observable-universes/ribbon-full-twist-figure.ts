import { generatedFigure } from "../../schema/figure-provenance";

/** The full twist of three strands, drawn by sim:braid-ribbons and checked against its block by computations/figures/braid_ribbons/check.mjs. Bean qou-brv1. */
export default generatedFigure({
  label: "fig:ribbon-full-twist",
  caption: "The full twist of three strands, $\\Delta_3^2 = (\\sigma_1\\sigma_2)^3$: all three turn once around together. Right: the same word read backwards, $(\\sigma_2\\sigma_1)^3$, is the same braid, which is item 1 for $k = 1$. Words are read from bottom to top.",
  uses: ["lem:full-turn-reversal"],
  tags: ["braid", "ribbon"],
});
