import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:electrical-lie-algebra-finite-type",
  title: "Electrical Lie algebras of finite type have at most one dimension per positive root",
  lean: { ref: "qou:MathlibExt.Electrical.finrank_electricalLieCartan_le_of_finite",
    validation: "not_checked",
  },
  uses: ["thm:electrical-lie-algebra-symplectic"],
  cites: ["lam-pylyavskyy2015"],
  proofs: ["prf:electrical-lie-algebra-finite-type"],
  tags: ["electrical-lie-algebra", "cartan-matrix", "positive-roots", "serre-relations", "lam-pylyavskyy"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "New block for a MathlibExt Lean module with no block (bean qou-9ckr, epic qou-qm2d). Modules: lean/MathlibExt/Electrical/ElectricalLieFinite.lean, ElectricalLieCartan.lean, SerreAlgebra.lean, SerreRoots.lean, SerreStrings.lean, PositiveForm.lean (proof machinery), ElectricalLieRankTwo.lean, ElectricalLieC3.lean, ElectricalLieSimplyLaced.lean; no sorry and no axiom. The main statement is MathlibExt.Electrical.finrank_electricalLieCartan_le_of_finite; the spanning set is exists_span_eq_top_of_finite; the type A identification is ElectricalLieCartan.equivTypeA. Closing sentence: ElectricalB2.finrank_eq, ElectricalB2.nonempty_equiv_gl2_iff, ElectricalG2.finrank_eq, ElectricalC3.finrank_eq. Not stated: SimplyLaced.finrank_electricalLieCartan_le (only 2 invertible, simply laced types)." },
  ],
});
