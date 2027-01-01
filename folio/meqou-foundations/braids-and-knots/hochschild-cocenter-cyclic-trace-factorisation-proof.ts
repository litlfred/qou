import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hochschild-cocenter-cyclic-trace-factorisation",
  title: "Proof of prop:hochschild-cocenter-cyclic-trace-factorisation",
  proves: "prop:hochschild-cocenter-cyclic-trace-factorisation",
  uses: ["prop:hochschild-cocenter-cyclic-trace-factorisation", "prop:hoefsmit-seminormal-form"],
  cites: ["weibel1994", "jones1987"],
  tags: ["hochschild-homology", "cocenter", "cyclic-trace", "derivations"],
});
