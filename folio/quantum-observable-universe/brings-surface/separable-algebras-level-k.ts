import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:separable-algebras-level-k",
  title: "Separable algebras at level $k$ are of type $A$, $D$, $E_6$ or $E_8$",
  tags: ["ade", "roots-of-unity", "fusion-category", "separable-algebra", "mckay"],
  lean: {
    ref: "qou:HeckeTemperleyLieb.KirillovOstrik.kirillovOstrik_every_item",
    validation: "not_checked",
  },
  uses: [],
  proofs: ["prf:separable-algebras-level-k"],
  cites: ["kirillov-ostrik2002"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: HeckeTemperleyLieb.KirillovOstrik.kirillovOstrik_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21257." },
    { kind: "status", date: "2026-12-23", body: "Issue #18382, bean qou-kos1. Proved for every level k >= 1. kirillovOstrik_list takes the integrality of the weights as its hypothesis; kirillovOstrik_list_of_twist derives it from the twist. Lean: HeckeTemperleyLieb/FusionGraph.lean (integer vectors on the graph), MathlibExt/CategoryTheory/Linear/Regular.lean and MathlibExt/CategoryTheory/Monoidal/SeparableAlgebra.lean (modules over a separable algebra), HeckeTemperleyLieb/FusionGraphOfFunctor.lean, HeckeTemperleyLieb/KirillovOstrikEveryLevel.lean. Type D is constructed in prop:type-d-algebra-level-k. Types E6 and E8 are constructed in prop:exceptional-algebras-level-k." },
  ],
});
