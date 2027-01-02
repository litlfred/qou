import { diagram } from "../../schema/builders";

export default diagram({
  label: "fig:electron-braid-closure",
  title: "The electron braid $\\sigma_0\\sigma_1\\sigma_0$ and its Hopf-link closure",
  caption: "The braid $e^- = \\sigma_0\\sigma_1\\sigma_0 \\in B_3$ (left), its closure (middle), and a simplified diagram of the same link (right): the positive Hopf link. Conjugating to $\\sigma_0^2\\sigma_1$ and removing $\\sigma_1$ (a Markov move) leaves $\\sigma_0^2 \\in B_2$, whose closure is the two-crossing diagram on the right. Words are read left to right and drawn bottom to top; $\\sigma_i$ is the positive crossing of strands $i+1$ and $i+2$, in which the strand running bottom-left to top-right passes over. Colour marks the components of the closed link and is kept across the three panels.",
  tags: ["figure", "braid-closure", "electron", "lepton"],
  uses: ["meqou-standard-model:def:electron-knot", "ex:electron-knot-concrete"],
  meta: {
    file: "figures/braid-closures/fig-electron.pdf",
    altFile: "figures/braid-closures/fig-electron.svg",
    generator: "computations/figures/braid_closures/draw_braids.py",
    witness: "computations/figures/braid_closures/braid-closure-invariants.json",
    witnessKey: "e",
  },
});
