import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fcc-site-sum-ball-limit",
  of: "prop:fcc-site-sum-ball-limit",
  title: "Proof that the FCC site sum has the uniform-ball limit",
  uses: ["prop:fcc-site-sum-ball-limit"],
  lean: { ref: "qou:QOU.Nuclear.FccBallCoulombLimit.FccBallSiteSumBound.bound_seq" },
});
