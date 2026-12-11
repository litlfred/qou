import { remark } from "../../schema/builders";

export default remark({
  label: "rem:wigner-coefficient-derivation-argument",
  renamedFrom: ["prf:wigner-coefficient-derivation"],
  title: "The Frobenius-reciprocity argument for the Wigner coefficient, and its missing step",
  interprets: "conj:wigner-coefficient-derivation",
  uses: ["conj:wigner-coefficient-derivation", "prop:wedderburn-trace-identity", "conj:q-integer-mass-formula"],
});
