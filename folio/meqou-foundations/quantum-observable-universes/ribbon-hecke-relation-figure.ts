import { generatedFigure } from "../../schema/figure-provenance";

/** The Hecke relation, drawn by sim:tetra-ribbons and checked against its block by computations/figures/tetra_ribbons/check.mjs. Bean qou-brv1. */
export default generatedFigure({
  label: "fig:ribbon-hecke-relation",
  caption: "The Hecke relation as a picture. The crossing minus its inverse is $q - q^{-1}$ times two strands that do not cross. This is $(T - q)(T + q^{-1}) = 0$ multiplied by $T^{-1}$. Only the two crossings have a tetrahedron.",
  uses: ["prop:braiding-hecke-relation"],
  tags: ["braid", "ribbon"],
});
