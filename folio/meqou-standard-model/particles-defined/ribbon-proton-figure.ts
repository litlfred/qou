import { generatedFigure } from "../../schema/figure-provenance";

/** The proton, drawn by sim:braid-ribbons and checked against its block by computations/figures/braid_ribbons/check.mjs. Bean qou-brv1. */
export default generatedFigure({
  label: "fig:ribbon-proton",
  caption: "The proton: two up quarks and one down quark on the Borromean braid $(\\sigma_0\\sigma_1^{-1})^3$. Six crossings, three of each sign, one after the other. Each quark strand has five light lines, three on its colour half $W$ (red) and two on its isospin half, yellow for up and green for down. Closing the strands gives the Borromean rings: three components, and every two of them have linking number $0$. The order $\\mathfrak{u}, \\mathfrak{u}, \\mathfrak{d}$ is that of the definition. Words are read from bottom to top.",
  uses: ["def:categorical-proton"],
  tags: ["particle", "braid", "ribbon"],
});
