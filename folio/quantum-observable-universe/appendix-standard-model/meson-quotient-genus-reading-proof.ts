import { proof } from "../../schema/builders";

export default proof({
  label: "prf:meson-quotient-genus-reading",
  of: "prop:meson-quotient-genus-reading",
  title: "Proof of the meson quotient-genus reading",
  uses: ["prop:meson-quotient-genus-reading"],
  lean: { ref: "qou:QOU.EightfoldWay.MesonQuotientGenusReading.quotientHabiroNorm_one_factor" },
});
