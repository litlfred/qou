import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:chen-signature-divided-powers",
  title: "Chen signatures in divided powers over a commutative ring",
  lean: { ref: "qou:QOU.Torsion.ChenMultiplicativeIntegralBridge.chen_signature_divided_powers",
    validation: "not_checked",
  },
  uses: ["prop:chen-signature-group-like"],
  proofs: ["prf:chen-signature-divided-powers"],
  tags: ["chen-signature", "shuffle-algebra", "divided-powers", "hurwitz-series"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "New block for the Lean module QOU/LiftingDescent/ChenDividedPowerSignature.lean (bean qou-wka6, owner ruling 2026-12-07 \"No fractions\"): IsShuffleGroupLikeDP, chenSigMulDP, isShuffleGroupLikeDP_wordProd, IsShuffleGroupLikeDP.chenSigMulDP, isShuffleGroupLikeDP_piecewiseLinearDP, hurwitzLift_isShuffleGroupLike_iff, chenSigMul_hurwitzLift (bean qou-658f; owner tapped \"Style is good, do the rest\" on 2026-12-25). No sorry, no axiom." },
    { kind: "status", date: "2026-12-26", body: "Re-review fix 2026-12-26 (agreement fail: lean.ref named item 2 only): lean.ref now points at the bundle chen_signature_divided_powers (items 1-3). Item 3 now says that the divided-power signature is defined as the DP Chen product of the segments, which is how the Lean defines piecewiseLinearSigDP." },
    { kind: "status", date: "2026-12-26", body: "Re-review round 2 fix 2026-12-26 (unproved trailing claim, fix22-review-v1): proved piecewiseLinearSigDP_eq_factorial_mul (over a Q-algebra the DP signature is |w|! times piecewiseLinearSig, via chenSigMulDP_factorial: C(n,k) k! (n-k)! = n!) and added it to the bundle chen_signature_divided_powers. The closing sentence became item 4, and the proof has a Part 4 paragraph. Old closing sentence: 'Over a field of characteristic 0, dividing by |w|! recovers [the Chen signatures](#prop:chen-signature-group-like). Here no division occurs.'" },
  ],
});
