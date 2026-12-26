import { proof } from "../../schema/builders";

export default proof({
  label: "prf:meson-colour-excess-second-order",
  of: "prop:meson-colour-excess-second-order",
  title: "Proof of the normalised meson colour factor exceeds 1 away from q = 1, but only to second order, and writhe-zero baryon words have singlet factor 1",
  lean: { ref: "qou:QOU.StandardModel.ColourContentMesonProbe.meson_colour_factor_gt_one" },
  uses: ["prop:meson-colour-excess-second-order"],
});
