import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:vacuum-monoid",
  title: "Closed diagrams commute and act on every hom-set",
  tags: ["category-theory", "monoidal", "pre-transcription", "vacuum-monoid"],
  lean: {
    ref: "qou:QOU.PreTranscription.T0VacuumScalars.unit_endomorphisms_commute_and_act",
    validation: "not_checked",
    mathlibLinks: ["CategoryTheory.MonoidalCategory.unitors_equal", "CategoryTheory.End"],
  },
  uses: ["def:rigid-monoidal-category", "meqou-annexes:rem:glossary-vacuum-monoid"],
  proofs: ["prf:vacuum-monoid"],
  cites: ["kassel1995", "egno2015", "joyal1993"],
  authorNotes: [
    { kind: "note", date: "2026-12-10", body: "Owner, 2026-12-10: \"incorporate / lean prove category stuff. as part of strangulation stragey of pre-transcription\". Stage T0 (ring-free). Commutativity is `MathlibExt.endUnit_comm`; the braided left = right statement is `MathlibExt.rightScalar_eq_leftScalar_of_braided`." },
  ],
});
