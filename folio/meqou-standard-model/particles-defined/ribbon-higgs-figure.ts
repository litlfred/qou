import { generatedFigure } from "../../schema/figure-provenance";

/** The mass word of the Higgs boson, drawn by sim:tetra-ribbons and checked against its block by computations/figures/tetra_ribbons/check.mjs. Bean qou-brv1. */
export default generatedFigure({
  label: "fig:ribbon-higgs",
  caption: "The mass word of the Higgs boson, $\\sigma_0^8$: eight tetrahedra one above the other. Closing the strands gives the torus link $T(2,8)$, with linking number $4$. That this word gives the mass rests on the electroweak torus-link identification, which is a conjecture. Words are read from bottom to top.",
  uses: ["def:higgs-boson"],
  tags: ["particle", "braid", "ribbon"],
});
