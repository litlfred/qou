import { diagram } from "../../schema/builders";

export default diagram({
  label: "fig:knot-operator-products",
  title: "Products of the six basis operators of $H_3(q)$, drawn as braids",
  caption: "Five products of the six basis words of the Hecke algebra $H_3(q)$: $\\gamma$ (the empty word), $\\sigma_0$, $\\sigma_1$, $L_+ = \\sigma_0\\sigma_1$, $L_- = \\sigma_1\\sigma_0$ and $e^- = \\sigma_0\\sigma_1\\sigma_0$, with $\\sigma_i^2 = h\\sigma_i + 1$ and $h = q - q^{-1}$. Braids are read bottom to top; in $\\sigma_i$ the strand running bottom-left to top-right crosses over. On the left each product is drawn as one stacked braid (first factor below the dashed line); on the right it is written in the basis, and beneath each basis word is the link type of its closure. Strand colour marks the components of that diagram's closure; one-component closures are purple. The rows show a plain composition ($\\sigma_0\\cdot\\sigma_1 = L_+$), the quadratic relation ($\\sigma_0\\cdot\\sigma_0$), a concatenation that is already a basis word ($\\sigma_0\\cdot L_- = e^-$ with no reduction), a word times its reverse ($L_+\\cdot L_-$), and $e^-\\cdot e^-$, which uses all six basis words.",
  tags: ["figure", "braid-closure", "hecke-algebra", "operator-basis"],
  uses: ["rem:knot-operator-basis-table", "tbl:knot-operator-basis-table-table1-data"],
  meta: {
    file: "figures/braid-closures/fig-operator-products.pdf",
    altFile: "figures/braid-closures/fig-operator-products.svg",
    generator: "computations/figures/braid_closures/draw_operators.py",
  },
});
