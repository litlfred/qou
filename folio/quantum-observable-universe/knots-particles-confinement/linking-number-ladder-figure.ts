import { diagram } from "../../schema/builders";

export default diagram({
  label: "fig:linking-number-ladder",
  title: "The linking-number ladder of two-component torus links",
  caption: "Each row is one closure class, the torus link $T(2,2k)$ whose two components have linking number $k$. Left: the word $\\sigma_0^{2k}$ in $B_2$, closed and open. Right, where one exists: the lepton word in $B_3$, a Markov stabilisation of the left word with the same closure. Row $k = 1$ holds the electron and the pion $\\pi^+$, which share the class of $\\sigma_0^2$ and differ by a lepton label. Grey italic marks an identification that is Conditional (W, Z) or Open (the Higgs boson).",
  tags: ["figure", "braid-closure", "particle-dictionary", "linking-number", "markov-move"],
  uses: ["rem:knot-particle-dictionary", "def:electron-knot", "def:muon", "def:tau-lepton", "def:w-boson", "def:z-boson", "def:higgs-boson", "def:pion"],
  meta: {
    file: "figures/particle-dictionary/ladder.pdf",
    altFile: "figures/particle-dictionary/ladder.svg",
    generator: "computations/figures/particle_dictionary/gen_ladder.py",
  },
});
