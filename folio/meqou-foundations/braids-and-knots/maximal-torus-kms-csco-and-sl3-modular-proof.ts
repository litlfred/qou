import { proof } from "../../schema/builders";

export default proof({
  label: "prf:maximal-torus-kms-csco-and-sl3-modular",
  of: "thm:maximal-torus-kms-csco-and-sl3-modular",
  title:
    "Cayley--Hamilton symmetrized tensor span, Krylov--Vandermonde factorization, binomial Gelfand--Tsetlin summation, and explicit $(R^3)^{\\otimes 3}$ Yang--Baxter verification",
  uses: [
    "thm:maximal-torus-kms-csco-and-sl3-modular",
    "thm:borromean-character-fibre",
  ],
  lean: {
    ref: "qou:QOU.BraidsAndKnots.MaximalTorusWeightCompletenessAndSl3ModularN46.companionE_three_strand_tl_and_yang_baxter",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-17",
      body: "Machine-checked clause-by-clause in `QOU/BraidsAndKnots/MaximalTorusWeightCompletenessAndSl3ModularN46.lean`.",
    },
  ],
});
