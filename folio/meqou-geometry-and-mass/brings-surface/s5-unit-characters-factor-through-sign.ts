import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:s5-unit-characters-factor-through-sign",
  renamedFrom: ["prop:units-see-only-the-sign-of-s5"],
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
      date: "2026-12-26",
      body: "Section 2 of Sp2Sl2SymplecticA5ChiralityAndConstructiveUnknotting. Stated for words of transpositions; epsilon squared = 1 and independence of the transposition are s5_hom_to_units_swap_eq_swap01. Sorry-free over CommRing.",
    },
  ],
});
