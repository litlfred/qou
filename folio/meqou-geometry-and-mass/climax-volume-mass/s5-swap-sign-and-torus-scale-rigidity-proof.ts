import { proof } from "../../schema/builders";

export default proof({
  label: "prf:s5-swap-sign-and-torus-scale-rigidity",
  title: "Proof of $S_5$ involution sign separation and torus-scale rigidity",
  of: "prop:s5-swap-sign-and-torus-scale-rigidity",
  uses: ["prop:s5-swap-sign-and-torus-scale-rigidity"],
  lean: { ref: "qou:QOU.EightfoldWay.MesonSwapAndScaleUniformity.twoQ_eq_two_iff" },
});
