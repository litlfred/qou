import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-conjugation-on-multiplicative-group",
  renamedFrom: ["prop:bring-conjugation-on-gm"],
  title: "Complex conjugation on the multiplicative group: unit circle versus real axis",
  uses: [
    "prop:levi-grading-sign-is-bring-orientation",
    "meqou-foundations:prop:unit-tangent-lift-blind-to-levi-sign",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.BringConjGm.bring_conjugation_on_gm",
  },
  proofs: ["prf:bring-conjugation-on-multiplicative-group"],
  tags: ["brings-surface", "multiplicative-group", "orientation-twist", "chirality"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "lean.ref names one theorem that states every item of the block: QOU.StandardModel.BringConjGm.bring_conjugation_on_gm. Axioms propext, Classical.choice, Quot.sound at most.",
    },
    {
      kind: "status",
      date: "2026-11-28",
      body: "Sorry-free (`BringConjugationOnGm.lean`). Which locus of Gm chirality is read on (unit circle / roots of unity versus a real anchor q > 1) is a modelling question left open.",
    },
  ],
});
