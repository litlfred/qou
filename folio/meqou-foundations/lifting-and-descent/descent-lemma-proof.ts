import { proof } from "../../schema/builders";

export default proof({
  label: "prf:descent",
  title: "Proof of Descent along the brane tower",
  uses: ["lem:descent", "prop:jet-prolongation"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "The isotypic step follows `MathlibExt.MatrixUnits.powEquiv`, `MatrixUnits.dvd_rankAtStalk` and `MathlibExt.homBasis` (module `MathlibExt.MatrixUnitsDivide`)." },
    { kind: "status", date: "2026-12-22", body: "Step 1 is formalised (module `MathlibExt.TangentHopfAlgebra`): `TangentAlgebra.tower`, `towerIncl`, `towerRetr`, `towerRetr_towerIncl`, `towerIncl_antipode`, `towerRetr_antipode`. `QOU.tower_descentHom_surjective` and `QOU.tower_descent_intertwines` apply Steps 3 and 4 to it. Supersedes the last sentence of the 2026-12-09 note for Step 1." },
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean file proves Steps 3 and 4 for endomorphisms of modules over a commutative ring: `QOU.descentHom_surjective` (the algebra homomorphism on the commutant of $e_n$), `descentCompression_not_multiplicative`, `not_surjective_matrix_algHom`, `hopf_r_equivariant`, `hopf_l_equivariant`, `descentCompression_hopf_intertwines`, and the archimedean `archDescentHom_surjective`, all without `sorry`. The construction of the tower in Steps 1 and 2 and the identification of the section algebras are not formalised." },
  ],
  lean: { ref: "qou:QOU.descent_lemma_every_item" },
});
