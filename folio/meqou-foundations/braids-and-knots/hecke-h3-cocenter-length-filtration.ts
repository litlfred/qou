import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-h3-cocenter-length-filtration",
  renamedFrom: ["prop:spectral-sequence-h3-explicit"],
  title: "Explicit length-filtration pages and cocenter basis of $H_3(R, q)$",
  lean: {
    ref: "qou:QOU.BraidKnot.h3_trace_standard_basis",
    validation: "leanok",
  },
  uses: ["prop:hochschild-cocenter-cyclic-trace-factorisation", "prop:hecke-standard-basis"],
  proofs: ["prf:hecke-h3-cocenter-length-filtration"],
  tags: ["spectral-sequence", "cocenter", "hecke-h3", "length-filtration"],
});
