import { proof } from "../../schema/builders";

export default proof({
  label: "prf:nonabelian-koszul-and-generic-strand-pullback",
  of: "thm:nonabelian-koszul-and-generic-strand-pullback",
  title:
    "List-polynomial shift induction, natural-number cover cancellation, non-commutative Hecke expansion, and cleared beta-slope inequalities",
  uses: [
    "thm:nonabelian-koszul-and-generic-strand-pullback",
  ],
  lean: {
    ref: "qou:QOU.Core.NonAbelianKoszulAsymptoticFreedomAndDarkBaryonBridge.nonabelian_koszul_and_generic_strand_pullback_package",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Machine-checked item-by-item over additive commutative groups, commutative rings, associative algebras, and strict linearly ordered commutative rings in `QOU/Core/NonAbelianKoszulAsymptoticFreedomAndDarkBaryonBridge.lean` (`nonabelian_koszul_and_generic_strand_pullback_package`; `0` `sorry`, `0` custom axioms, `0` `[Field]` binders, `0` `ℝ`/`ℂ`/`ℚ`).",
    },
  ],
});
