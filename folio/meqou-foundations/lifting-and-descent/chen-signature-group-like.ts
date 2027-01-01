import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:chen-signature-group-like",
  title: "Chen signatures are shuffle group-like and closed under concatenation",
  lean: { ref: "qou:QOU.Torsion.ChenMultiplicativeIntegralBridge.chen_signature_group_like",
    validation: "not_checked",
  },
  uses: ["def:categorical-connection"],
  proofs: ["prf:chen-signature-group-like"],
  tags: ["chen-signature", "shuffle-algebra", "iterated-integrals", "holonomy"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-pgbd: lean.ref is now `chen_signature_group_like` (`lean/QOU/LiftingDescent/ChenSignatureStatements.lean`), which states all four parts and the number of shuffles; before, it named part 3 only." },
    { kind: "status", date: "2026-12-25", body: "New block for the Lean module QOU/LiftingDescent/ChenMultiplicativeIntegralBridge.lean, Chen shuffle section: shuffleEval_chenSigMul, shuffleEval_wordProd, isShuffleGroupLike_segmentSig, IsShuffleGroupLike.chenSigMul. The module's other sections (ordered products and gauge covariance, the matrix substrate, the B3/B4 Hecke and KZ residue representations) are not stated here (bean qou-658f; owner tapped \"Style is good, do the rest\" on 2026-12-25). No sorry, no axiom." },
  ],
});
