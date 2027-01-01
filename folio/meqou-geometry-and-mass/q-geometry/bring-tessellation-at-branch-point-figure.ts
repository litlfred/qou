import { generatedFigure } from "../../schema/figure-provenance";

export default generatedFigure({
  label: "fig:bring-tessellation-at-branch-point",
  caption:
    "Bring's $\\{5,4\\}$ tessellation in the Poincaré disk, centred at a branch point $p$ of $z = x_0/x_1$: $p$ has $x_2 = x_3$, is fixed by the colour transposition $(2\\,3)$, and is the midpoint of an edge, where two pentagons meet. Shaded: the four $(2,4,5)$ triangles at $p$, swapped in pairs by the half-turn $\\delta \\mapsto -\\delta$. Inset: the double cover $z - z_c \\sim \\delta^2$.",
  uses: ["rem:brings-smoothness", "meqou-foundations:def:brings-surface"],
  tags: ["brings-surface", "branch-point", "hyperbolic-tiling"],
});
