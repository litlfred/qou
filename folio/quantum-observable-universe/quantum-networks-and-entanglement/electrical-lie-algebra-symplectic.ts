import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:electrical-lie-algebra-symplectic",
  title: "The electrical Lie algebra is symplectic exactly when 2 is a unit",
  lean: { ref: "qou:MathlibExt.Electrical.ElectricalLie.nonempty_equiv_symplectic_iff",
    validation: "not_checked",
  },
  uses: ["prop:electrical-braid-relation"],
  cites: ["lam-pylyavskyy2015"],
  proofs: ["prf:electrical-lie-algebra-symplectic"],
  tags: ["electrical-lie-algebra", "symplectic-lie-algebra", "generators-and-relations", "ground-ring", "lam-pylyavskyy"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "New block for a MathlibExt Lean module with no block (bean qou-9ckr, epic qou-qm2d). Modules: lean/MathlibExt/Electrical/ElectricalLieTwo.lean, ElectricalLieTheorem.lean, ElectricalLieSymplectic.lean, ElectricalLieQuadratic.lean, ElectricalLiePresentation.lean, ElectricalLieAlgebra.lean; no sorry and no axiom. Item 1 is MathlibExt.Electrical.ElectricalLie.nonempty_equiv_symplectic_iff; item 2 is ElectricalLie.basis with ElectricalLie.basis_apply (rank: ElectricalLie.two_mul_finrank, ElectricalLie.lemma_3_2); item 3 is ElectricalLie.equivSkewAdjoint with equivSkewAdjoint_gen; the closing paragraph is ElectricalLie.isMiddle_iff_isUnit_two, ElectricalLieInt.equivSymplectic and the rank-7 algebra TwoLie. ElectricalSymplectic.lean (symplectic_theorem_4_1, LP Theorem 4.1 in Sp) is a different model of the group relations and stays with prop:electrical-braid-relation." },
  ],
});
