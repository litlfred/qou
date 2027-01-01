import { generatedFigure } from "../../schema/figure-provenance";

/** The snake identities, drawn by sim:tetra-ribbons and checked against its block by computations/figures/tetra_ribbons/check.mjs. Bean qou-brv1. */
export default generatedFigure({
  label: "fig:ribbon-snake",
  caption: "The two snake identities. A strand that bends up, over and down again can be pulled straight. The cup is the coevaluation and the cap is the evaluation. Nothing crosses, so there is no tetrahedron. The picture is read from bottom to top.",
  uses: ["def:snake-identity"],
  tags: ["braid", "ribbon"],
});
