import { proof } from "../../schema/builders";

export default proof({
  label: "prf:meson-gamma-gamma-ratio-equivalence",
  of: "prop:meson-gamma-gamma-ratio-equivalence",
  title: "Proof of the γγ ratio equivalence",
  uses: ["prop:meson-gamma-gamma-ratio-equivalence"],
  lean: { ref: "qou:QOU.EightfoldWay.MesonGammaGammaRatioEquivalence.pair_ratio_iff_at_one" },
});
