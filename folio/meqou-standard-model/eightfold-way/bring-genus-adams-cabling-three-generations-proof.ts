import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-genus-adams-cabling-three-generations",
  of: "thm:bring-genus-adams-cabling-three-generations",
  title:
    "Odd Seifert-genus arithmetic, strong induction on Lucas--Chebyshev recurrences, monic degree-multiplicative Ritt obstruction, and satellite polynomial factorization",
  uses: [
    "thm:bring-genus-adams-cabling-three-generations",
    "rem:dictionary-flavor-layer",
  ],
  lean: {
    ref: "qou:QOU.EightfoldWay.Wall2AdamsCabling.torusAlexPoly_nine_satellite_cabling",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-17",
      body: "Machine-checked clause-by-clause in `QOU/EightfoldWay/ThreeGenerationBringGenusAndAdamsCablingPrimitivity.lean`: Clause 1 via `torusTwoStrand_one_component_iff_odd` and `odd_torus_bring_seifert_window_iff`; Clause 2 via `adamsLucas_laurent`, `adamsLucasPoly_natDegree_and_monic`, `adamsLucasPoly_mul_add_sub`, and `adamsLucasPoly_comp`; Clause 3 via `isAdamsCablingDecomposable_iff_not_prime`, `not_isMonicPolyDecomposable_of_prime`, `not_anyPolyDecomposable_of_prime_domain`, `adamsLucasPoly_three_and_nine_cabling`, and `bring_seifert_adams_primitive_generations_eq_three`; Clause 4 via `mul_X_add_one_torusAlexPoly_odd`, `torusAlexPoly_eval_neg_sq`, `torusAlexPoly_nine_satellite_cabling`, and `eisenstein_shifted_torusAlexPoly_3_5_7`.",
    },
  ],
});
