import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-weyl-colour-swap",
  lean: {
    ref: "qou:QOU.Braiding.QuantumWeylColourSwap.quantum_weyl_colour_swap",
    validation: "not_checked",
  },
  title: "An explicit colour swap that commutes with the braiding and fixes the colour singlet",
  tags: ["colour", "quantum-group", "braid-group"],
  uses: ["prop:colour-braid-commuting-singlet", "prop:colour-relabel-singlet"],
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "Restated over any commutative ring with q a unit; the Lean was already in that generality. Issue #18680." },
    { kind: "status", date: "2026-12-15", body: "The identification of T with Lusztig's quantum Weyl element is now proved: prop:quantum-weyl-colour-swap-is-lusztig, Lean `QOU.Braiding.QuantumWeylColourSwapLusztig.Tw_eq_lusztig` (PR #14954). `Tw` is now defined over any commutative ring; the theorems of this file stay over a field." },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Narrowed (owner standing rule 2026-12-11; Q4 instruction: state the hand-entered 27-entry table as the result). The statement now defines T by the table that BraidKnotOctonion/QuantumWeylColourSwap.lean enters by hand and proves (1)-(3) about it (Tw_R12, Tw_R23, Tw_eps, Tw_not_swap). The identification of T with Lusztig's quantum Weyl element was checked only by the probe computations/braiding/quantum_weyl_colour_swap_probe.py and is now conj:quantum-weyl-colour-swap-is-lusztig.",
    },
  ],
});
