import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:type-d-algebra-level-k",
  title: "The algebra $L_0 \\oplus L_k$ of type $D$ at level $k$",
  tags: ["ade", "fusion-category", "separable-algebra", "simple-current", "braided-category"],
  lean: {
    ref: "qou:HeckeTemperleyLieb.KirillovOstrik.type_d_algebra_level_k_every_item",
    validation: "not_checked",
  },
  uses: ["prop:separable-algebras-level-k"],
  proofs: ["prf:type-d-algebra-level-k"],
  cites: ["kirillov-ostrik2002"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: HeckeTemperleyLieb.KirillovOstrik.type_d_algebra_level_k_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21214." },
    { kind: "status", date: "2026-12-23", body: "Issue #18382, bean qou-kos1. Part 1 is LevelRules.finrank_hom and isIso_evaluation, part 2 is typeD, part 3 is braiding_eq_id (HeckeTemperleyLieb/KirillovOstrikTypeD.lean). The statement over a commutative ring is OrderTwo.algebra, isCommMonObj, isCommMonObj_iff and separable (MathlibExt/CategoryTheory/Monoidal/OrderTwoAlgebra.lean). The Temperley-Lieb case over a commutative ring is typeD_obj (HeckeTemperleyLieb/TLGluedTypeD.lean), with the curl lemma ptrR_braiding (MathlibExt/RibbonSelfBraiding.lean)." },
  ],
});
