import { proof } from "../../schema/builders";

export default proof({
  label: "prf:palindromic-companion-slope-realizations",
  of: "prop:palindromic-companion-slope-realizations",
  title: "Proof of the palindromic profile $(0, -r, -r, 0)$ is realised at $r = 1, 2, 4$ by the unknot colour-shift, Borromean-step and figure-eight companions",
  uses: ["prop:palindromic-companion-slope-realizations", "meqou-foundations:rem:colour-tower-ladder"],
  lean: {
    ref: "qou:QOU.EightfoldWay.KleinBringRationalJDisjointnessAndRankThreeQDiffSlopes.palindromic_companion_slope_realizations_r1_r2_r4",
    validation: "not_checked",
  },
});
