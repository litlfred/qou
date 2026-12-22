import { diagram } from "../../schema/builders";

export default diagram({
  label: "fig:tau-excluded-braid-closure",
  title: "Excluded tau candidate braids and their closures",
  caption: "Six excluded candidate words for the tau lepton (the ruled word is $\\sigma_0^6\\sigma_1^{-1}$, closing to $T(2,6)$), each as a braid in $B_3$ (left), its closure (middle) and a diagram of the same link (right), with the reason each was set aside. (a) $\\mathrm{C0} = \\sigma_0^2\\sigma_1^{-1}\\sigma_0\\sigma_1^{-1}$: Whitehead link $5^2_1$, linking number $0$, so not generation $3$; it fails the joint rule $J$, and its connector with the electron is parabolic. (b) $\\mathrm{C1} = \\Delta^5$: linking number $5$; fails $J$. (c) $\\mathrm{C2b} = \\sigma_0^6\\sigma_1$: $T(2,6)$, linking number $3$, but the word fails $J$; its conjugacy class survives as the candidate $K_7$. (d) $\\mathrm{C3a}$: Whitehead link, linking number $0$; fails $J$. (e) $\\mathrm{C3b}$: link $7^2_1$, linking number $1$; fails $J$. (f) $\\mathrm{C3c}$: link $7^2_4$, linking number $0$; fails $J$. In (b), (d), (e) and (f) the right panel is the closure of the word itself, drawn round a circle. Words are read left to right and drawn bottom to top; $\\sigma_i$ is the positive crossing of strands $i+1$ and $i+2$, in which the strand running bottom-left to top-right passes over. Colour marks the components of the closed link.",
  tags: ["figure", "braid-closure", "tau", "lepton"],
  uses: ["fig:tau-candidates-braid-closure", "rem:knot-particle-dictionary"],
  meta: {
    file: "figures/braid-closures/fig-tau-excluded.pdf",
    altFile: "figures/braid-closures/fig-tau-excluded.svg",
    generator: "computations/figures/braid_closures/draw_braids.py",
    witness: "computations/figures/braid_closures/braid-closure-invariants.json",
    witnessKey: ["C0", "C1", "C2b", "C3a", "C3b", "C3c"],
  },
});
