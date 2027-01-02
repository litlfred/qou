import { diagram } from "../../schema/builders";

export default diagram({
  label: "fig:tau-candidates-braid-closure",
  title: "The two candidate tau braids, K5 and K7, and their closures",
  caption: "The two open candidates for the tau lepton, each as a braid in $B_3$ (left), its closure (middle) and a simplified diagram of the same link (right). Both have linking number $3$, as the rule linking number $=$ generation requires, and both close to the torus link $T(2,6)$. (a) $K_5 = \\mathrm{C2a} = \\sigma_0^6\\sigma_1^{-1}$, writhe $5$. (b) $K_7 = \\sigma_0^5\\sigma_1\\sigma_0$, writhe $7$. Removing $\\sigma_1^{\\mp 1}$ by a Markov move leaves $\\sigma_0^6 \\in B_2$ in both cases, so the two closures are the same link and the words differ only in writhe. Which of the two is the tau is an open question. Words are read left to right and drawn bottom to top; $\\sigma_i$ is the positive crossing of strands $i+1$ and $i+2$, in which the strand running bottom-left to top-right passes over. Colour marks the components of the closed link and is kept across the three panels of a row.",
  tags: ["figure", "braid-closure", "tau", "lepton", "open-question"],
  uses: ["def:electron-knot", "rem:knot-particle-dictionary", "tbl:knot-particle-dictionary-table1-data", "tbl:knot-particle-dictionary-table2-data"],
  meta: {
    file: "figures/braid-closures/fig-tau-candidates.pdf",
    altFile: "figures/braid-closures/fig-tau-candidates.svg",
    generator: "computations/figures/braid_closures/draw_braids.py",
    witness: "computations/figures/braid_closures/braid-closure-invariants.json",
    witnessKey: ["C2a", "K7"],
  },
  authorNotes: [
    { kind: "note", date: "2027-01-02", body: "Owner card answer 2027-01-02, verbatim option \"On V, charge kept apart (Recommended)\": the writhe, linking number and winding of a lepton word are counted on V." },
  ],
});
