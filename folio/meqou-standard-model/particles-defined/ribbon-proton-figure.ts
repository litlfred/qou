import { generatedFigure } from "../../schema/figure-provenance";

/** The proton, drawn by sim:tetra-ribbons and checked against its block by computations/figures/tetra_ribbons/check.mjs. Bean qou-brv1. */
export default generatedFigure({
  label: "fig:ribbon-proton",
  caption: "The proton: two up quarks and one down quark on the Borromean braid $(\\sigma_0\\sigma_1^{-1})^3$. Six tetrahedra, three of each sign, one after the other. Closing the strands gives the Borromean rings: three components, and every two of them have linking number $0$. The order $\\mathfrak{u}, \\mathfrak{u}, \\mathfrak{d}$ is that of the definition. Words are read from bottom to top.",
  uses: ["def:categorical-proton"],
  tags: ["particle", "braid", "ribbon"],
});
