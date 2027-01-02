import { remark } from "../../schema/builders";

export default remark({
  label: "rem:em-completeness-interpretation",
  title:
    "Spectral completeness interpretation: nothing is missing from $\\alpha_{\\mathrm{EM}}$",
  interprets: "meqou-standard-model:thm:em-spectral-completeness",
  uses: [
    "meqou-geometry-and-mass:cor:two-channel-symmetric-vanishing-functional-uniqueness",
    "meqou-geometry-and-mass:prop:confinement-categorical",
    "meqou-standard-model:prop:em-coupling-projection",
  ],
  tags: [
    "interpretation",
    "completeness",
    "scalar-channel",
    "specialisation",
  ],
});
