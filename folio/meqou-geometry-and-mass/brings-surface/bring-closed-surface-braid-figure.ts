import { generatedFigure } from "../../schema/figure-provenance";

export default generatedFigure({
  label: "fig:bring-closed-surface-braid",
  caption:
    "Bring's surface as the skin of a solid with four tunnels, cut into its $24$ pentagons, four at each corner; grey and white are the two kinds. On one pentagon lies the closed braid $(\\sigma_0\\sigma_1^{-1})^3$, one colour for each of its three components. The combinatorics is exact, but lengths and angles are not the hyperbolic ones.",
  uses: ["fig:bring-round-one-corner", "meqou-foundations:def:brings-surface", "meqou-foundations:def:braid-closure"],
  tags: ["brings-surface", "regular-map", "braid-closure"],
});
