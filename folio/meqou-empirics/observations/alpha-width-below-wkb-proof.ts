import { proof } from "../../schema/builders";

export default proof({
  label: "prf:alpha-width-below-wkb",
  of: "prop:alpha-width-below-wkb",
  title: "Proof: A formation probability cannot raise the barrier width",
  uses: ["prop:alpha-width-below-wkb"],
  lean: { ref: "qou:QOU.Nuclear.NuclearBindingConjectures.no_preformation_of_width_gt" },
});
