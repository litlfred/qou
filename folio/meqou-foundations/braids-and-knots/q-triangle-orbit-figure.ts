import { generatedFigure } from "../../schema/figure-provenance";

export default generatedFigure({
  label: "fig:q-triangle-orbit",
  caption:
    "Powers of $V = \\sigma_0\\sigma_1^{-1}$ in $H_3(q)$, $V^k = A_k + B_k V + C_k V^2$, placed by $(A_k, B_k, C_k)$ in the triangle with corners $1, V, V^2$, for illustrative $q = 1, 6/5, 4/3, 3/2$ and $k = 0, \\dots, 6$. At $q = 1$ the orbit is the three corners; for $q \\ne 1$ it turns by $\\theta(q)$, $\\cos\\theta = -(1 + h^2)/2$, round a fixed point and does not close.",
  uses: ["prop:pion-half-figure-eight", "rem:figure-eight-reeb-theta-value"],
  tags: ["braid-orbit", "hecke-algebra", "illustrative-q"],
});
