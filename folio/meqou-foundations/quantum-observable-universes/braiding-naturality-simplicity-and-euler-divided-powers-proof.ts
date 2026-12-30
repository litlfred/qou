import { proof } from "../../schema/builders";

export default proof({
  label: "prf:braiding-naturality-simplicity-and-euler-divided-powers",
  of: "thm:braiding-naturality-simplicity-and-euler-divided-powers",
  title:
    "Sixteen-coordinate braiding commutator expansion, $q - q^{-1}$ factorization, and cleared Pochhammer positivity induction",
  uses: [
    "thm:braiding-naturality-simplicity-and-euler-divided-powers",
    "thm:su2-emergence",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.n20_slot_euler_divided_power_positivity",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-17",
      body: "Machine-checked clause-by-clause in `QOU/StandardModel/BraidingNaturalitySimplicityN68AndEulerPositivityN20.lean`.",
    },
  ],
});
