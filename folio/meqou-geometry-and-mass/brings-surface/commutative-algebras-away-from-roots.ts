import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:commutative-algebras-away-from-roots",
  title: "Away from roots of unity the only connected commutative separable algebra is the unit object",
  tags: ["fusion-category", "separable-algebra", "twist", "temperley-lieb", "generic-q"],
  lean: {
    ref: "qou:QOU.HeckeTemperleyLieb.commutative_algebras_away_from_roots",
    validation: "not_checked",
  },
  uses: ["prop:separable-algebras-level-k"],
  proofs: ["prf:commutative-algebras-away-from-roots"],
  cites: ["kirillov-ostrik2002"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-olta. lean.ref now names one theorem that states every item, in lean/HeckeTemperleyLieb/TLAlgebraStatements.lean; no sorry, standard axioms only." },
    { kind: "status", date: "2026-12-27", body: "Issue #20532, bean qou-etrq. Item 1: isIso_one_generic. Item 2: isIso_one_of_isSumOf. Item 3: MathlibExt.TwistedCommAlgebra.isIso_one, also isIso_one_of_summand and isIso_one_of_dominates (a family of objects of any size). Lean: HeckeTemperleyLieb/TLGenericCommAlgebra.lean and MathlibExt/CategoryTheory/Monoidal/TwistedCommAlgebra.lean. No sorry; axioms propext, Classical.choice, Quot.sound." },
  ],
});
