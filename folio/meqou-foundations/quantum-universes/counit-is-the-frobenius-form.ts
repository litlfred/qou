import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:counit-is-the-frobenius-form",
  title: "When the counit is the Frobenius form",
  lean: { ref: "qou:QOU.MassTheory.CounitIsFrobeniusForm.counit_eq_frobeniusForm_of_coev" },
  proofs: ["prf:counit-is-the-frobenius-form"],
  uses: ["def:frobenius-hopf-aether", "def:snake-identity", "lem:frobenius-form-scale-free", "rem:frobenius-hopf-two-coproducts", "lem:frobenius-comultiplication-nakayama", "def:quantum-universe"],
  tags: ["frobenius-form", "counit", "snake-identity", "coevaluation"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "KG backfill (bean qou-1j0b, group 7). Lean: counit_eq_frobeniusForm_of_coev is the direction from coev to the counit; it uses one snake identity, the right counit law and the right unit law, and no braiding. The snake identities of the pair are counit_snake_right and counit_snake_left_of_mirror in QOU/MassTheory/CounitFrobeniusForm.lean; the second has the other form of the Frobenius relation as a hypothesis, because the structure QOU.FrobeniusHopfData has only one form. The converse (uniqueness of the coevaluation) and the example are proved on this page and are not in the Lean." },
  ],
});
