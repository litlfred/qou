import { generatedFigure } from "../../schema/figure-provenance";

/** The pion π⁺, drawn by sim:braid-ribbons and checked against its block by computations/figures/braid_ribbons/check.mjs. Bean qou-brv1. */
export default generatedFigure({
  label: "fig:ribbon-pion",
  caption: "The pion $\\pi^+$, an up quark and an anti-down quark with the mass word $\\sigma_0^2$. Each strand goes once round the other. Each quark strand has five light lines, three on its colour half $W$ (red) and two on its isospin half, yellow for up and green for down. The antiquark is pale. Closing the strands gives the positive Hopf link, with linking number $+1$. Words are read from bottom to top.",
  uses: ["def:pion"],
  tags: ["particle", "braid", "ribbon"],
});
