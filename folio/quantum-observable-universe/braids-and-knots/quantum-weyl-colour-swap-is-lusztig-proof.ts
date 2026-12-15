import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quantum-weyl-colour-swap-is-lusztig",
  of: "prop:quantum-weyl-colour-swap-is-lusztig",
  title: "Proof that the explicit colour swap is Lusztig's quantum Weyl element",
  uses: ["prop:quantum-weyl-colour-swap-is-lusztig", "prop:quantum-weyl-colour-swap"],
  lean: { ref: "qou:QOU.Braiding.QuantumWeylColourSwapLusztig.Tw_eq_lusztig" },
  cites: ["lusztig1993"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-15",
      body: "New proof block for the proposition proved in PR #14954 (issue #14953).",
    },
  ],
});
