import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-weyl-colour-swap",
  lean: {
    ref: "qou:QOU.Braiding.QuantumWeylColourSwap.quantum_weyl_colour_swap",
    validation: "not_checked",
  },
  title: "The quantum Weyl colour swap commutes with the braiding and fixes the colour singlet",
  tags: ["colour", "quantum-group", "braid-group"],
  uses: ["prop:colour-braid-commuting-singlet", "prop:colour-relabel-singlet"],
  cites: ["lusztig1993"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-11", body: "Fail-drain 2026-12-11: lean.ref repointed from the unresolvable `BraidKnotOctonion.QuantumWeylColourSwap.Tw_eps` to `QOU.Braiding.QuantumWeylColourSwap.quantum_weyl_colour_swap` (`lean/BraidKnotOctonion/QuantumWeylColourSwap.lean`), which bundles items 1-3 (`Tw_R12`, `Tw_R23`, `Tw_eps`, `Tw_not_swap`) for the tabulated matrix `Tw`. Open: that `Tw` is Lusztig's $T$ through the iterated coproduct is computed by `computations/braiding/quantum_weyl_colour_swap_probe.py`, not proved in Lean. Formalising it needs $E^{(a)}, F^{(b)}$ acting on $(K^3)^{\\otimes 3}$ through the coproduct of `JimboGl3Singlet`; owner decision whether to formalise or to state the identification as a cited computation." },
  ],
});
