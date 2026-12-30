import { proof } from "../../schema/builders";

export default proof({
  label: "prf:weinberg-dim5-rg-and-chiral-ckm-alpha",
  of: "thm:weinberg-dim5-rg-and-chiral-ckm-alpha",
  title:
    "Linear elimination of the cleared one-loop coefficients and ordered-ring positivity",
  uses: ["thm:weinberg-dim5-rg-and-chiral-ckm-alpha"],
  lean: {
    ref: "qou:QOU.StandardModel.WeinbergOperatorRgAndChiralQuarkRatio.weinberg_dim5_coefficient_identities_statement",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Machine-checked clause-by-clause in `QOU/StandardModel/WeinbergOperatorRgAndChiralQuarkRatio.lean` (`0` `sorry`, `0` `[Field]` binders, `0` `field_simp`, `0` `classical`, standard axioms only): Item 1 via `weinberg_dim5_top_yukawa_su2_cancellation` and `weinberg_dim5_alpha_and_gamma3_pos`; Item 2 via `weinberg_dim5_two_way_higgs_leg_cancellation`.",
    },
  ],
});
