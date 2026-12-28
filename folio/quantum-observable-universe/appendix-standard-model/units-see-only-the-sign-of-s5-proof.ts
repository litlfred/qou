import { proof } from "../../schema/builders";

export default proof({
  label: "prf:units-see-only-the-sign-of-s5",
  of: "prop:units-see-only-the-sign-of-s5",
  title: "Proof: Unit-valued characters of S₅ are trivial on even permutations",
  uses: ["prop:units-see-only-the-sign-of-s5"],
  lean: { ref: "qou:QOU.EightfoldWay.Sp2Sl2SymplecticA5ChiralityAndConstructiveUnknotting.units_see_sign_every_item" },
});
