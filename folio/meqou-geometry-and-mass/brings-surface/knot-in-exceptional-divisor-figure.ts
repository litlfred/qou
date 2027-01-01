import { generatedFigure } from "../../schema/figure-provenance";

export default generatedFigure({
  label: "fig:knot-in-exceptional-divisor",
  caption:
    "The three moments of the approach, with a schematic base: two vortex cores (one colour each) approach $p$ on $M$; the base pinches and the cores twist into $\\sigma_0^2 \\in B_2$; blowing up replaces $p$ by $\\mathcal{S}_p \\cong \\mathbb{P}^1(\\mathbb{C})$, and the closed braid, the Hopf link, is drawn on a torus round it.",
  uses: ["sec:approach-to-exceptional-divisor", "meqou-foundations:def:exceptional-divisor"],
  tags: ["exceptional-divisor", "braid", "hopf-link", "schematic-base"],
});
