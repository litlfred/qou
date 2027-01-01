import { generatedFigure } from "../../schema/figure-provenance";

/** The word of beta decay, drawn by sim:tetra-ribbons and checked against its block by computations/figures/tetra_ribbons/check.mjs. Bean qou-brv1. */
export default generatedFigure({
  label: "fig:ribbon-beta-vertex",
  caption: "The word of beta decay, $(\\sigma_0\\sigma_1)^5$: ten positive crossings, ten tetrahedra. The shaded first three letters are the electron's word $\\sigma_0\\sigma_1\\sigma_0$, and the other seven are the rest of the vertex. The picture shows the word only. Which strands of the decay become the electron is not decided by it, so the strands have neutral colours. Words are read from bottom to top.",
  uses: ["def:beta-decay-skein"],
  tags: ["particle", "braid", "ribbon"],
});
