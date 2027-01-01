import { proof } from "../../schema/builders";

export default proof({
  label: "prf:meson-swap-scale-uniformity",
  of: "prop:meson-swap-scale-uniformity",
  title: "Proof of the swap and scale-uniformity statements",
  uses: ["prop:meson-swap-scale-uniformity"],
  lean: { ref: "qou:QOU.EightfoldWay.MesonSwapAndScaleUniformity.twoQ_eq_two_iff" },
});
