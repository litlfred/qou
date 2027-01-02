import { generatedFigure } from "../../schema/figure-provenance";

/** The snake identities, drawn by sim:braid-ribbons and checked against its block by computations/figures/braid_ribbons/check.mjs. Bean qou-brv1. */
export default generatedFigure({
  label: "fig:ribbon-snake",
  caption: "The two snake identities. A strand that bends up, over and down again can be pulled straight. The cup is the coevaluation and the cap is the evaluation. The dual strand, written $V^*$ here, is pale. The picture is read from bottom to top.",
  uses: ["def:snake-identity"],
  tags: ["braid", "ribbon"],
});
