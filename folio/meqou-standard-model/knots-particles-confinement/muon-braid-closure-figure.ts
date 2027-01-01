import { diagram } from "../../schema/builders";

export default diagram({
  label: "fig:muon-braid-closure",
  title: "The muon braid $\\sigma_0^4\\sigma_1^{-1}$ and its $T(2,4)$ closure",
  caption: "The braid $\\mu^- = \\sigma_0^4\\sigma_1^{-1} \\in B_3$ (left), its closure (middle), and a simplified diagram of the same link (right): the positive torus link $T(2,4)$, the Solomon link. Removing $\\sigma_1^{-1}$ (a Markov move) leaves $\\sigma_0^4 \\in B_2$. Words are read left to right and drawn bottom to top; $\\sigma_i$ is the positive crossing of strands $i+1$ and $i+2$, in which the strand running bottom-left to top-right passes over. Colour marks the components of the closed link and is kept across the three panels.",
  tags: ["figure", "braid-closure", "muon", "lepton"],
  uses: ["rem:knot-particle-dictionary", "tbl:knot-particle-dictionary-table1-data"],
  meta: {
    file: "figures/braid-closures/fig-muon.pdf",
    altFile: "figures/braid-closures/fig-muon.svg",
    generator: "computations/figures/braid_closures/draw_braids.py",
    witness: "computations/figures/braid_closures/braid-closure-invariants.json",
    witnessKey: "mu",
  },
});
