import { proof } from "../../schema/builders";

export default proof({
  label: "prf:spin-orbit-ladder-ribbon-exclusion",
  title: "Proof of the spin-orbit ladder and the single-ribbon exclusion",
  uses: ["prop:spin-orbit-ladder-ribbon-exclusion"],
  lean: { ref: "qou:QOU.MassTheory.SpinOrbitLadder.ribbon_inversion_iff" },
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Former wording: The Lean file `QOU/MassTheory/SpinOrbitLadder.lean` checks the same three statements: the closures over $\\mathbb{N}$, and the two comparisons over any ordered commutative ring. $\\square$" },
  ],
});
