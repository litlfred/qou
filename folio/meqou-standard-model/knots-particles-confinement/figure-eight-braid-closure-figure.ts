import { diagram } from "../../schema/builders";

export default diagram({
  label: "fig:figure-eight-braid-closure",
  title: "The figure-eight knot $4_1$ as the closure of $(\\sigma_0\\sigma_1^{-1})^2$",
  caption: "The braid $V^2 = (\\sigma_0\\sigma_1^{-1})^2 \\in B_3$ with $V = \\sigma_0\\sigma_1^{-1}$ (left), its closure (middle), and a simplified diagram of the same knot (right): the figure-eight knot $4_1$. Words are read left to right and drawn bottom to top; $\\sigma_i$ is the positive crossing of strands $i+1$ and $i+2$, in which the strand running bottom-left to top-right passes over. Colour marks the components of the closed link and is kept across the three panels.",
  tags: ["figure", "braid-closure", "figure-eight", "higgs"],
  uses: ["rem:knot-particle-dictionary", "tbl:knot-particle-dictionary-table3-data"],
  meta: {
    file: "figures/braid-closures/fig-figure-eight.pdf",
    altFile: "figures/braid-closures/fig-figure-eight.svg",
    generator: "computations/figures/braid_closures/draw_braids.py",
    witness: "computations/figures/braid_closures/braid-closure-invariants.json",
    witnessKey: "V2",
  },
});
