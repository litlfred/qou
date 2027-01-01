import { proof } from "../../schema/builders";

export default proof({
  label: "prf:s5-unit-characters-factor-through-sign",
  renamedFrom: ["prf:units-see-only-the-sign-of-s5"],
  of: "prop:s5-unit-characters-factor-through-sign",
  title: "Proof: Unit-valued characters of S₅ see only the sign",
  uses: ["prop:s5-unit-characters-factor-through-sign"],
  lean: {
    ref: "qou:QOU.EightfoldWay.Sp2Sl2SymplecticA5ChiralityAndConstructiveUnknotting.s5_hom_to_units_swap_eq_swap01",
  },
});
