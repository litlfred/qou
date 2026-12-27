import { generatedFigure } from "../../schema/figure-provenance";

export default generatedFigure({
  label: "fig:bring-fibre-orders",
  caption:
    "The fibre rotation over the hyperbolic plane has infinite order, and over the sphere it has order $2$. In each group $h$ is the common value of the three powers and of the product $xyw$, and it is central. Left: the group with $x^2 = y^4 = w^5 = xyw$ acts on the universal cover of the unit tangent bundle of the hyperbolic plane, and $h$ is one full turn of the fibre. Right: the group with $x^2 = y^3 = w^5 = xyw$ is the binary icosahedral group in $\\mathrm{SU}(2)$, where $h = -1$. Schematic.",
  uses: ["rem:bring-cone-link-unit-tangent-bundle"],
  tags: ["brings-surface", "unit-tangent-bundle", "triangle-group"],
});
