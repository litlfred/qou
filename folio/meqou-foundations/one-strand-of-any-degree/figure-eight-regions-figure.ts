import { diagram } from "../../schema/builders";

export default diagram({
  label: "fig:figure-eight-regions",
  title: "The six regions of the figure-eight knot",
  caption: "The figure-eight knot as the closure of the braid $(\\sigma_0\\sigma_1^{-1})^2$, read clockwise, so that left is the outside. Each region has its unknown $w$ and below it the value that solves the region equations, where $\\omega^2 - \\omega + 1 = 0$. At every crossing the strand from lower left to upper right is above for $\\sigma_0$ and below for $\\sigma_1^{-1}$.",
  tags: ["figure", "braid-closure", "figure-eight", "nahm-equation"],
  uses: ["thm:links-from-braid-words"],
  meta: {
    file: "figures/link-regions/fig-figure-eight-regions.pdf",
    altFile: "figures/link-regions/fig-figure-eight-regions.svg",
    generator: "computations/figures/link_regions/draw_regions.py",
    witness: "computations/figures/link_regions/link-regions.json",
  },
});
