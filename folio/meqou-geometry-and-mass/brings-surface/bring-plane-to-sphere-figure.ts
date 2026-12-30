import { generatedFigure } from "../../schema/figure-provenance";

export default generatedFigure({
  label: "fig:bring-plane-to-sphere",
  caption:
    "Two of the $24$ pentagons of Bring's surface lie over each corner of the icosahedron. Left: the tiling $\\{5,4\\}$ of the hyperbolic plane. The heavy line bounds one copy of Bring's surface, whose edges are glued in pairs. The number at the centre of a pentagon names the corner below it. The map is a branched cover of degree $3$, and it branches at the bold numbers. One face and the three triangles over it are blue.",
  uses: ["meqou-foundations:def:brings-surface", "rem:bring-and-exceptional-divisor"],
  tags: ["brings-surface", "regular-map", "icosahedral", "branched-cover"],
});
