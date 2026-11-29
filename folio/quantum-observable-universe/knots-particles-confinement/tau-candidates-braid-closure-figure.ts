import { diagram } from "../../schema/builders";

export default diagram({
  label: "fig:tau-candidates-braid-closure",
  title: "The two candidate tau braids, C0 and C2a, and their closures",
  caption: "Two candidate words for the tau lepton, each as a braid in $B_3$ (left), its closure (middle) and a simplified diagram of the same link (right). (a) The least-crossing word $\\mathrm{C0} = \\sigma_0^2\\sigma_1^{-1}\\sigma_0\\sigma_1^{-1}$ closes to the Whitehead link $5^2_1$, linking number $0$, hyperbolic volume $\\approx 3.66386$. (b) The alternative word $\\mathrm{C2a} = \\sigma_0^6\\sigma_1^{-1}$ closes to the torus link $T(2,6)$, linking number $3$, volume $0$; removing $\\sigma_1^{-1}$ (a Markov move) leaves $\\sigma_0^6 \\in B_2$. Which of the two is the tau is an open question. Words are read left to right and drawn bottom to top; $\\sigma_i$ is the positive crossing of strands $i+1$ and $i+2$, in which the strand running bottom-left to top-right passes over. Colour marks the components of the closed link and is kept across the three panels of a row.",
  tags: ["figure", "braid-closure", "tau", "lepton", "open-question"],
  uses: ["rem:knot-particle-dictionary", "tbl:knot-particle-dictionary-table1-data", "tbl:knot-particle-dictionary-table2-data"],
  meta: {
    file: "figures/braid-closures/fig-tau-candidates.pdf",
    altFile: "figures/braid-closures/fig-tau-candidates.svg",
    generator: "computations/figures/braid_closures/draw_braids.py",
    witness: "computations/figures/braid_closures/braid-closure-invariants.json",
    witnessKey: ["C0", "C2a"],
  },
});
