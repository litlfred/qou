import { generatedFigure } from "../../schema/figure-provenance";

/** Stokes for the time difference, drawn by sim:braid-ribbons and checked against its block by computations/figures/braid_ribbons/check.mjs. Bean qou-brv1. */
export default generatedFigure({
  label: "fig:ribbon-time-by-parts",
  caption: "Integration by parts for one turn of time. Left: the turn does not change the integral, so $\\int d_T a = 0$. Right: when $\\int (Ta)\\,b = \\int a\\,(Tb)$, a turn slides across the cap from one leg to the other, and so does the difference $d_T = T - 1$.",
  uses: ["prop:time-difference-by-parts"],
  tags: ["braid", "ribbon"],
});
