import { proof } from "../../schema/builders";

export default proof({
  label: "prf:electroweak-slot-position-invisible-to-traces",
  of: "prop:electroweak-slot-position-invisible-to-traces",
  title: "Proof of class functions of products of powers of the far commuting crossings one three and five are symmetric in the exponents, and the bar even weight of a slot decreases with its framing",
  lean: { ref: "qou:QOU.StandardModel.ElectroweakSectorCanonicalCriteriaN12.bar_even_ratio_strictly_decreasing" },
  uses: ["prop:electroweak-slot-position-invisible-to-traces"],
});
