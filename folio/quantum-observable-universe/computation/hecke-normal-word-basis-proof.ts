import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-normal-word-basis",
  title: "Proof that the normal words are a basis",
  of: "prop:hecke-normal-word-basis",
  uses: ["prop:hecke-normal-word-basis", "def:hecke-normal-form", "prop:nuclear-groebner-reduction"],
  cites: ["kangleeleeoh2002"],
  lean: { ref: "qou:QOU.SchurWeyl.HeckeGS.normalWords_basis_card" },
});
