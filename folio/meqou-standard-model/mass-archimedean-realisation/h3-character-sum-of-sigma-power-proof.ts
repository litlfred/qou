import { proof } from "../../schema/builders";

export default proof({
  label: "prf:h3-character-sum-of-sigma-power",
  of: "prop:h3-character-sum-of-sigma-power",
  title: "Proof of the $H_3$ character formula for $\\sigma_1^n$",
  uses: ["prop:h3-character-sum-of-sigma-power"],
  lean: { ref: "qou:QOU.BraidKnot.LeptonBringSurfaceH3.h3_character_sum_of_sigma_power" },
  cites: ["hoefsmit1974"],
});
