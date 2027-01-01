import { generatedFigure } from "../../schema/figure-provenance";

/** Once round two lines is round each in turn, drawn by sim:tetra-ribbons and checked against its block by computations/figures/tetra_ribbons/check.mjs. Bean qou-brv1. */
export default generatedFigure({
  label: "fig:ribbon-stokes-crossings",
  caption: "Once round two lines is once round each of them in turn. Left: the purple strand on the left goes round the two other strands together, $\\sigma_0\\sigma_1^2\\sigma_0$. Right: it goes round the far strand, $\\sigma_0\\sigma_1^2\\sigma_0^{-1}$ (shaded), and then round the near one, $\\sigma_0^2$. The two words are equal in $B_3$. This is the discrete picture behind the theorem, for lines only; the theorem for a smooth connection is Yekutieli's. Words are read from bottom to top.",
  uses: ["rem:yekutieli-stokes"],
  tags: ["braid", "ribbon"],
});
