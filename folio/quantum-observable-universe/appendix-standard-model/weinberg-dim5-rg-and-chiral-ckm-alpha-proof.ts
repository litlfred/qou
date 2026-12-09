import { proof } from "../../schema/builders";

export default proof({
  label: "prf:weinberg-dim5-rg-and-chiral-ckm-alpha",
  of: "thm:weinberg-dim5-rg-and-chiral-ckm-alpha",
  title:
    "Cleared one-loop Weinberg-operator linear elimination, Dashen-cancelled chiral meson combinations, Kaplan--Manohar ordered-ring inequalities, and skew-Cayley determinant multiplicativity",
  uses: ["thm:weinberg-dim5-rg-and-chiral-ckm-alpha"],
  lean: {
    ref: "qou:QOU.StandardModel.WeinbergOperatorRgAndChiralQuarkRatio.weinberg_dim5_rg_and_chiral_quark_ratio_package",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Machine-checked clause-by-clause in `QOU/StandardModel/WeinbergOperatorRgAndChiralQuarkRatio.lean` (`0` `sorry`, `0` `[Field]` binders, `0` `field_simp`, `0` `classical`, standard axioms only): Item 1 via `weinberg_dim5_top_yukawa_su2_cancellation` and `weinberg_dim5_alpha_and_gamma3_pos`; Item 2 via `weinberg_dim5_two_way_higgs_leg_cancellation`; Item 3 via `weinberg_dashen_chiral_quark_extraction`; Item 4 via `kaplan_manohar_ellipse_quadratic_and_linear_factorizations` and `kaplan_manohar_ellipse_excludes_mu_zero_and_forces_strict_chain`; Item 5 via `skewCayley_ckm_unitarity_and_unit_det` and `skewCayley_vub_cleared_interference_and_bring_z5`.",
    },
  ],
});
