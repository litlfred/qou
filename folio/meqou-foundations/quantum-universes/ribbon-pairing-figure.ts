import { generatedFigure } from "../../schema/figure-provenance";

/** The Frobenius pairing is a cap, drawn by sim:tetra-ribbons and checked against its block by computations/figures/tetra_ribbons/check.mjs. Bean qou-brv1. */
export default generatedFigure({
  label: "fig:ribbon-pairing",
  caption: "The Frobenius pairing $\\int ab$. Left: two strands of the aether $A$ are multiplied into one, and the integral ends it. Right: the same map drawn as a cap.",
  uses: ["def:frobenius-pairing"],
  tags: ["braid", "ribbon"],
});
