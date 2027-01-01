import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:depth-two-regulator-nonvanishing",
  title: "Nonvanishing of the depth-two $q \\to 1$ regulator on $K_3^{\\mathrm{ind}}(F)$ at a non-real shape parameter",
  lean: { ref: "qou:QOU.Transcendental.MassTheory.depth_two_regulator_ne_zero" },
  uses: ["thm:number-order-borel-rank"],
  cites: ["bloch2000", "suslin1991"],
  tags: ["soft-sharpness", "borel-theorem", "polylog-non-vanishing", "bloch-wigner"],
});
