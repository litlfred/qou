import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:s5-unit-characters-factor-through-sign",
  title: "Unit-valued characters of S₅ see only the sign",
  uses: ["prop:bring-orientation-twist-flips-levi-grading"],
  lean: {
    ref: "qou:QOU.EightfoldWay.Sp2Sl2SymplecticA5ChiralityAndConstructiveUnknotting.s5_hom_to_units_even_odd_dichotomy",
  },
  proofs: ["prf:s5-unit-characters-factor-through-sign"],
  tags: ["brings-surface", "chirality", "alternating-group", "no-go"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Pulled up from Annex C (`prop:units-see-only-the-sign-of-s5`) under bean `qou-axp1` Tranche A3. Machine-checked over `[CommRing R]` (`0` `sorry`) in `QOU/EightfoldWay/Sp2Sl2SymplecticA5ChiralityAndConstructiveUnknotting.lean` (`s5_hom_to_units_even_odd_dichotomy`, `s5_hom_to_units_swap_eq_swap01`).",
    },
  ],
});
