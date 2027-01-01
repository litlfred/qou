import { proof } from "../../schema/builders";

export default proof({
  label: "prf:generic-gravity-planck-and-koszul-supertrace-pullback",
  of: "thm:generic-gravity-planck-and-koszul-supertrace-pullback",
  title:
    "Unit-power cancellation, falling-binomial supertrace induction, split augmentation projection, and cleared Friedmann--sphaleron elimination",
  uses: [
    "thm:generic-gravity-planck-and-koszul-supertrace-pullback",
  ],
  lean: {
    ref: "qou:QOU.Core.GenericGravityPlanckAndCosmologyPullback.generic_gravity_planck_and_koszul_supertrace_package",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Machine-checked item-by-item over commutative rings, additive commutative groups, and strict linearly ordered commutative rings in `QOU/Core/GenericGravityPlanckAndCosmologyPullback.lean` (`generic_gravity_planck_and_koszul_supertrace_package`; `0` `sorry`, `0` custom axioms, `0` `[Field]` binders, `0` `ℝ`/`ℂ`/`ℚ`).",
    },
  ],
});
