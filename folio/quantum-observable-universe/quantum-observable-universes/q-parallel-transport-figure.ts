import { generatedFigure } from "../../schema/figure-provenance";

export default generatedFigure({
  label: "fig:q-parallel-transport",
  caption:
    "A construction, not the $q$-connection itself: the turning angle $\\theta(q)$ of $V = \\sigma_0\\sigma_1^{-1}$, $\\cos\\theta = -(1 + h^2)/2$, read as the exterior angle of a regular geodesic triangle in the hyperbolic plane (curvature $-1$, drawn rescaled), for illustrative $q = 1, 6/5, 4/3, 3/2$. A frame (blue) carried round the triangle by parallel transport returns (orange, dashed) turned by the area $3\\theta - 2\\pi$, which vanishes only at $q = 1$.",
  uses: ["ex:q-connection", "prop:pion-half-figure-eight"],
  tags: ["parallel-transport", "holonomy", "construction"],
});
