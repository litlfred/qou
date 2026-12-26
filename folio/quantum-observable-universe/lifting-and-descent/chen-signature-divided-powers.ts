import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:chen-signature-divided-powers",
  title: "Chen signatures in divided powers over a commutative ring",
  lean: { ref: "qou:QOU.Torsion.ChenMultiplicativeIntegralBridge.IsShuffleGroupLikeDP.chenSigMulDP",
    validation: "not_checked",
  },
  uses: ["prop:chen-signature-group-like"],
  proofs: ["prf:chen-signature-divided-powers"],
  tags: ["chen-signature", "shuffle-algebra", "divided-powers", "hurwitz-series"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "New block for the Lean module QOU/LiftingDescent/ChenDividedPowerSignature.lean (bean qou-wka6, owner ruling 2026-12-07 \"No fractions\"): IsShuffleGroupLikeDP, chenSigMulDP, isShuffleGroupLikeDP_wordProd, IsShuffleGroupLikeDP.chenSigMulDP, isShuffleGroupLikeDP_piecewiseLinearDP, hurwitzLift_isShuffleGroupLike_iff, chenSigMul_hurwitzLift (bean qou-658f; owner tapped \"Style is good, do the rest\" on 2026-12-25). No sorry, no axiom." },
  ],
});
