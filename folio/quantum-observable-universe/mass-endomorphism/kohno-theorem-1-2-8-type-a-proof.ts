import { proof } from "../../schema/builders";

export default proof({
  label: "prf:kohno-theorem-1-2-8-type-a",
  title: "Proof of Kohno's Theorem 1.2.8 in type A, by averaging over the Hecke algebra",
  uses: ["prop:kohno-theorem-1-2-8-type-a", "prop:kz-flat-every-n", "prop:hecke-standard-basis"],
  cites: ["kohno1987", "jimbo1986", "geckpfeiffer2000"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-26",
      body:
        "Follows the Lean route of kohnoTypeA (KohnoThm128/KohnoTypeAAll.lean and its chain Conjugator, ConjugatorAnalytic, ConjugatorZero, " +
        "StdEltAnalytic, StrandBraidAnalytic), BraidKnotOctonion.HeckeIntertwiner (average, map_mul_average, average_of_perm), " +
        "QOU.Core.KohnoThm128Tq (kohnoT_eq_rCheckN) and kohnoUqTypeA (KohnoThm128/KohnoUqTypeAProof.lean, BraidKnotOctonion.KohnoUqCommute). " +
        "This is not Kohno's proof in the cited paper, which the Lean docstring also says.",
    },
  ],
});
