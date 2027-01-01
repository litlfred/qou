import { generatedFigure } from "../../schema/figure-provenance";

/** The tau lepton, drawn by sim:tetra-ribbons and checked against its block by computations/figures/tetra_ribbons/check.mjs. Bean qou-brv1. */
export default generatedFigure({
  label: "fig:ribbon-tau",
  caption: "The tau lepton $\\tau^- = \\sigma_0^6\\sigma_1^{-1}$: six positive crossings on the left and one negative crossing on the right. Closing the strands gives the torus link $T(2,6)$, with linking number $3$. Words are read from bottom to top.",
  uses: ["def:tau-lepton"],
  tags: ["particle", "braid", "ribbon"],
});
