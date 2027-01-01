import { generatedFigure } from "../../schema/figure-provenance";

/** Cap and cup between strands, drawn by sim:tetra-ribbons and checked against its block by computations/figures/tetra_ribbons/check.mjs. Bean qou-brv1. */
export default generatedFigure({
  label: "fig:ribbon-cap-and-cup",
  caption: "The cap followed by the cup, $e = \\mathrm{coev} \\circ \\mathrm{ev}$, and the relation $e_1 e_2 e_1 = e_1$ on three strands. The middle part of $e_1 e_2 e_1$ is a snake, and it pulls straight. Nothing crosses, so there is no tetrahedron.",
  uses: ["prop:tl-relations-from-self-dual-strand"],
  tags: ["braid", "ribbon"],
});
