import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:binding-terms-not-prolonged-periods",
  title: "The binding terms are not the prolonged periods of a finite-rank operator",
  uses: ["prop:binding-genfun-qdifference", "prop:prolonged-periods-fixed-depth"],
  lean: {
    ref: "qou:QOU.MassTheory.Backing.ProlongedPeriodsFixedDepth.binding_terms_not_periods",
  },
  tags: ["binding", "q-difference", "seiberg-witten", "jet-prolongation", "recurrence"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-27",
      body: "Bean qou-mf2v. Lean: item 1 is normalised_no_const_rel, raw_no_const_rel and body_no_const_rel in QOU/MassTheory/Backing/BindingRecurrenceNotConstant.lean, over an Archimedean ordered commutative ring; the only property of the q-integers used is [m+1] >= [m] + 1 (qInteger_step, both conventions). Item 2 is binding_terms_not_periods, item 3 is every_sequence_is_period. Literature: that a sequence with a constant-coefficient recurrence grows and decays at most geometrically is classical (theory of C-finite sequences); the proof here is self-contained. In the corpus, prop:prolonged-periods-fixed-depth already gives the prolonged periods a recurrence with n-independent coefficients.",
    },
  ],
});
