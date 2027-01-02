import { generatedFigure } from "../../schema/figure-provenance";

/** The positron, mirror picture, drawn by sim:braid-ribbons and checked against its block by computations/figures/braid_ribbons/check.mjs. Bean qou-brv1. */
export default generatedFigure({
  label: "fig:ribbon-positron",
  caption: "The mirror picture of the positron, $\\sigma_0^{-1}\\sigma_1^{-1}\\sigma_0^{-1}$ on the dual strands $V^*$. Every crossing of the electron is replaced by its inverse. The dual strands are pale. Closing the strands gives the negative Hopf link, with linking number $-1$. Words are read from bottom to top.",
  uses: ["def:positron-knot"],
  tags: ["particle", "braid", "ribbon"],
});
