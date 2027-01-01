import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:complex-volume-levi-sign-placement",
  renamedFrom: ["prop:complex-volume-sign-placement"],
  title: "Chiral knot complements versus the unit tangent bundle for the Levi grading sign",
  uses: [
    "prop:levi-grading-sign-is-bring-orientation",
    "meqou-foundations:prop:unit-tangent-lift-blind-to-levi-sign",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.ComplexVolumeSign.complex_volume_sign_placement",
  },
  proofs: ["prf:complex-volume-levi-sign-placement"],
  tags: ["brings-surface", "chirality", "complex-volume", "levi-grading"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "lean.ref names one theorem that states every item of the block: QOU.StandardModel.ComplexVolumeSign.complex_volume_sign_placement. Axioms propext, Classical.choice, Quot.sound at most.",
    },
    {
      kind: "note",
      date: "2026-12-15",
      body: "Sorry-free (`ComplexVolumeSignPlacement.lean`). Item 1 lift sign eps*eps is proved from the fibre Jacobian (`BraidChiralityBlindToHyperchargeSign.lean`); the remaining input in item 1 is that CS on UT(Sigma_4) depends only on the lift orientation.",
    },
  ],
});
