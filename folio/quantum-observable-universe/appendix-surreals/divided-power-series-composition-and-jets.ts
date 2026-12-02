import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:divided-power-series-composition-and-jets",
  title:
    "Divided-power structure on the augmentation ideal, exponential--logarithm " +
    "series composition, Chen segment signatures, and Bessel--Siegel jets over a commutative ring",
  tags: [
    "surreals",
    "commutative-ring",
    "divided-powers",
    "constructivist",
    "generating-functions",
  ],
  lean: {
    ref: "qou:MathlibExt.PowerSeriesDividedPowers.dividedPowersAugIdeal",
    validation: "leanok",
  },
  uses: [
    "thm:divided-power-exp-log",
    "thm:divided-power-generating-functions",
    "thm:formal-borel-divided-power-basis",
  ],
  cites: ["berthelot1974", "keigher1997", "koelink-swarttouw-1994", "drinfeld1991"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-02",
      body:
        "Discharges DP-1 (qou-w8fg), DP-7 (qou-wka6), and DP-8 (qou-5h99) under unified milestone qou-ifwe. " +
        "Lean (0 sorry, axioms propext, Classical.choice, Quot.sound): " +
        "MathlibExt/PowerSeriesDividedPowers.lean (dividedPowersAugIdeal, hurwitzCompHom, dpDeriv_hurwitzComp, hurwitzExp_add, hurwitzExp_hurwitzPdLog, hurwitzPdLog_hurwitzExp_sub_one, dpExpCompose_and_dpLogCompose_laws), " +
        "QOU/Core/QBesselAndQJacobiPerturbationJets.lean (dpBesselJet, derivative_dpBesselJet, bessel_siegel_dp_ode, qFactEps_mul_cleared_zero_one, dpBesselJet_rat_one_eq_classicalBesselSiegelJet), " +
        "QOU/LiftingDescent/ChenMultiplicativeIntegralBridge.lean (dpSegmentSig, isShuffleGroupLike_dpSegmentSig, chenSigMul_dpSegmentSig_same_dir), " +
        "QOU/BraidsAndKnots/RationalAssociator/GRTFlow.lean (dpExp516Poly, dpExp516_step_ode), and " +
        "QOU/BraidsAndKnots/RationalAssociator/ExpHalfTrunc.lean (dpExpHalfTrunc, dpExpHalfTrunc_succ_sub). " +
        "Companion 85-dps witness: computations/probes/dp1-dp7-dp8-composition-bessel-speedup-probe.witness.json.",
    },
  ],
});
