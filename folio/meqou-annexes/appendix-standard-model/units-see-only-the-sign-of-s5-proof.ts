import { proof } from "../../schema/builders";

export default proof({
  label: "prf:units-see-only-the-sign-of-s5",
  of: "prop:units-see-only-the-sign-of-s5",
  title: "Proof: Unit-valued characters of S₅ are trivial on even permutations",
  uses: [
    "prop:units-see-only-the-sign-of-s5",
    "meqou-geometry-and-mass:prop:s5-unit-characters-factor-through-sign",
  ],
  lean: { ref: "qou:QOU.EightfoldWay.Sp2Sl2SymplecticA5ChiralityAndConstructiveUnknotting.s5_hom_to_units_swap_eq_swap01" },
});
