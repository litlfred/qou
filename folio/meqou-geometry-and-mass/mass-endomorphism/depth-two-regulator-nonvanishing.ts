import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:depth-two-regulator-nonvanishing",
  renamedFrom: ["prop:b1-soft-sharpness-theorem", "conj:b1-soft-sharpness-theorem"],
  title: "Nonvanishing of the depth-two $q \\to 1$ regulator on $K_3^{\\mathrm{ind}}(F)$ at a non-real shape parameter",
  lean: { ref: "qou:QOU.Transcendental.MassTheory.depth_two_regulator_ne_zero", validation: "not_checked" },
  proofs: ["prf:depth-two-regulator-nonvanishing"],
  uses: ["thm:number-order-borel-rank"],
  cites: ["bloch2000", "suslin1991"],
  tags: ["soft-sharpness", "borel-theorem", "polylog-non-vanishing", "bloch-wigner"],
});
