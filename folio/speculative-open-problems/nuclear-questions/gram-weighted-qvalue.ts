import { remark } from "../../schema/builders";

export default remark({
  label: "rem:gram-weighted-qvalue",
  renamedFrom: ["meqou-standard-model:rem:gram-weighted-qvalue", "prop:gram-weighted-qvalue"],
  interprets: "meqou-standard-model:def:typed-crossing-operator",
  title: "The energy of a beta decay as a loss of length",
  tags: ["q-value", "beta-decay", "gram-matrix", "hecke-algebra", "open-question"],
  uses: [
    "meqou-standard-model:def:typed-crossing-operator",
  ],
  authorNotes: [
    { kind: "note", date: "2027-01-02", body: "Was the section on the typed Garside element in the nuclear chapter; its definition is now the first formula. The three expectations were stated there as open hypotheses. Check in exact fractions for A = 2..5 at q = 1.1085: docs/audits/2027-01-02-sixth-move-garside-gram-check.py. The general facts on the weights (sum one, not negative) are in the mathlib-contrib package, Data/Real/GramWeightedQvalue." },
  ],
});
