import { generatedFigure } from "../../schema/figure-provenance";

/** The word of the Z boson, drawn by sim:tetra-ribbons and checked against its block by computations/figures/tetra_ribbons/check.mjs. Bean qou-brv1. */
export default generatedFigure({
  label: "fig:ribbon-z-boson",
  caption: "The word of the $Z$ boson, $\\sigma_0^6$: six tetrahedra one above the other. Closing the strands gives the torus link $T(2,6)$, with linking number $3$. That this word is the $Z$ boson is conditional on the electroweak torus-link identification. Words are read from bottom to top.",
  uses: ["def:z-boson"],
  tags: ["particle", "braid", "ribbon"],
});
