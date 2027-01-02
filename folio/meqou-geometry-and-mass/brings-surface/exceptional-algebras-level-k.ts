import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:exceptional-algebras-level-k",
  title: "The algebras of type $E_6$ and $E_8$ at levels $10$ and $28$",
  tags: ["ade", "fusion-category", "separable-algebra", "temperley-lieb", "braided-category"],
  lean: {
    ref: "qou:QOU.HeckeTemperleyLieb.TLPathPresheaf.exceptional_algebras",
    validation: "not_checked",
  },
  uses: ["prop:separable-algebras-level-k", "prop:type-d-algebra-level-k"],
  proofs: ["prf:exceptional-algebras-level-k"],
  cites: ["kirillov-ostrik2002"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-tnpg. lean.ref now names one theorem that states every item; no sorry, standard axioms only." },
    { kind: "status", date: "2026-12-23", body: "Issue #18382, bean qou-kos1. Part 1 is comm_separable_six (HeckeTemperleyLieb/TLExceptionalSix.lean), part 2 is comm_separable_eight (TLExceptionalEight.lean). The hypotheses at a primitive root of unity are qint_of_isPrimitiveRoot (TLGluedModularRoot.lean). Path action: TLWeightedPath, TLInfinitePath, TLPathVanishing, TLNegligibleKernel. Ranks: TLPathRank, TLExceptionalGraphs. Product and representing object: TLPathProduct, TLPathAlgebra, TLPathFree, TLPathRepresent. Pairing: TLPathPairing, TLPathFrobenius. Braiding on the channels: TLVertexBraiding (braiding_channel). Commutativity: TLPathCommutative, TLPathSign (com_sign). Separability: MathlibExt/CategoryTheory/Monoidal/LinPresheafAlgebra.lean. The modules and the local ones are in prop:exceptional-algebras-local-modules." },
  ],
});
