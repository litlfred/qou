import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:markov-trace-positive-window",
  title: "When the Markov trace of the Hecke algebra is positive",
  lean: { ref: "qou:QOU.SchurWeyl.PositiveWindow.forall_pos_iff" },
  proofs: ["prf:markov-trace-positive-window"],
  uses: ["meqou-foundations:prop:wenzl-markov-trace-weights", "prop:markov-trace-gram-determinant", "meqou-foundations:prop:hoefsmit-seminormal-form", "prop:markov-gram-star-positive"],
  cites: ["jones1987", "wenzl1988"],
  tags: ["markov-trace", "positivity", "hecke-algebra", "wedderburn-weights"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-xlfx, group 4). Lean: forall_pos_iff (HeckeTemperleyLieb/OcneanuWeightPositiveWindow.lean) is the first sentence of part 1 for the closed product formula of the weights. That these are the weights of the trace is eq_ocneanuWeight_of_expansion (QOU/MassTheory/MarkovTraceClosedForm.lean). Part 2 and the two sentences on the form are proved on this page only. A script checked the sign of all weights for n up to 8 at q = 3/2, for five values of z at and near the interval and for the values of part 2 with k = 1, 2, 3." },
  ],
});
