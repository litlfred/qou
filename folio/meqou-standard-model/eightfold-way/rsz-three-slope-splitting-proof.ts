import { proof } from "../../schema/builders";

export default proof({
  label: "prf:rsz-three-slope-splitting",
  of: "prop:rsz-three-slope-splitting",
  title: "Proof of slope sum rule, scalar degeneracy and the symmetric $(-r, 0, +r)$ splitting of a palindromic rank-$3$ profile",
  uses: ["prop:rsz-three-slope-splitting"],
  lean: {
    ref: "qou:QOU.EightfoldWay.KleinBringRationalJDisjointnessAndRankThreeQDiffSlopes.rsz_newton_three_slope_sum_and_scalar_vs_companion_splitting",
    validation: "not_checked",
  },
});
