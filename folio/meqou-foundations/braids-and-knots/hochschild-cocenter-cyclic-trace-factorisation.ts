import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hochschild-cocenter-cyclic-trace-factorisation",
  renamedFrom: ["prop:cocenter-trace-and-outer-derivation-wall"],
  title: "Hochschild cocenter factorisation of cyclic traces, conjugation invariance, and outer derivations",
  lean: {
    ref: "qou:QOU.Information.cocenter_trace_and_outer_derivation_wall",
    validation: "leanok",
  },
  uses: ["prop:hoefsmit-seminormal-form"],
  proofs: ["prf:hochschild-cocenter-cyclic-trace-factorisation"],
  cites: ["weibel1994", "geckpfeiffer2000", "jones1987", "aaronsonwigderson2009"],
  tags: ["hochschild-homology", "cocenter", "cyclic-trace", "derivations"],
});
