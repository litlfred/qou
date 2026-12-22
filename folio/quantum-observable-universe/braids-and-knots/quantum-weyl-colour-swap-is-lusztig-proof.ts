import { proof } from "../../schema/builders";

export default proof({
  sketch: false,
  label: "prf:quantum-weyl-colour-swap-is-lusztig",
  of: "prop:quantum-weyl-colour-swap-is-lusztig",
  title: "Proof that the explicit colour swap is Lusztig's quantum Weyl element",
  uses: ["prop:quantum-weyl-colour-swap-is-lusztig", "prop:quantum-weyl-colour-swap"],
  lean: { ref: "qou:QOU.Braiding.QuantumWeylColourSwapLusztig.Tw_eq_lusztig" },
  cites: ["lusztig1993"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Former wording: the Lean check works over $\\mathbb{Z}[q, q^{-1}]$-style data with $q\\,q^{-1} = 1$ written as a hypothesis, never dividing." },
    { kind: "status", date: "2026-12-18", body: "Reviewed as a full proof (bean qou-skf0, 2026-12-18): the QA sketch-candidate flag was checked; any deferred step is written out here, or the flagged wording is commentary outside the proof." },
    {
      kind: "status",
      date: "2026-12-15",
      body: "New proof block for the proposition proved in PR #14954 (issue #14953).",
    },
  ],
});
