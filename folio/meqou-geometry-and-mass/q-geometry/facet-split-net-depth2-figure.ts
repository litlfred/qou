import { generatedFigure } from "../../schema/figure-provenance";

export default generatedFigure({
  label: "fig:facet-split-net-depth2",
  caption:
    "Unfolded net of the chiral $q$-tetrahedron after two rounds of the $1 \\to 3$ split at the Kennelly $q$-barycentre, $q = 1.1$. Solid blue edges carry a positive cotangent conductance and dashed orange edges a negative one; the shade of each triangle is its share of the facet's area, which equals its share of the energy.",
  uses: ["prop:facet-stellar-area-split"],
  tags: ["electrical-network", "refinement", "cotangent-weights"],
});
