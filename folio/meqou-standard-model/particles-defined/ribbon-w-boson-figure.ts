import { generatedFigure } from "../../schema/figure-provenance";

/** The mass word of the W boson, drawn by sim:tetra-ribbons and checked against its block by computations/figures/tetra_ribbons/check.mjs. Bean qou-brv1. */
export default generatedFigure({
  label: "fig:ribbon-w-boson",
  caption: "The mass word of the $W$ boson, $\\sigma_0^4$: four tetrahedra one above the other. Closing the strands gives the torus link $T(2,4)$, with linking number $2$. Using this word for the mass is conditional on the electroweak torus-link identification. The strands have neutral colours because the word does not fix what they carry. Words are read from bottom to top.",
  uses: ["def:w-boson"],
  tags: ["particle", "braid", "ribbon"],
});
