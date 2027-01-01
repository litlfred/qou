import { generatedFigure } from "../../schema/figure-provenance";

/** The muon, drawn by sim:tetra-ribbons and checked against its block by computations/figures/tetra_ribbons/check.mjs. Bean qou-brv1. */
export default generatedFigure({
  label: "fig:ribbon-muon",
  caption: "The muon $\\mu^- = \\sigma_0^4\\sigma_1^{-1}$: four positive crossings on the left and one negative crossing on the right. Closing the strands gives the torus link $T(2,4)$, with linking number $2$. Words are read from bottom to top.",
  uses: ["def:muon"],
  tags: ["particle", "braid", "ribbon"],
});
