import { prose } from "../../schema/builders";

/** Moved from the Volume II guides, numbers unchanged (owner tap 2027-01-01 21:40:14Z, "Yes, both steps"). */
export default prose({
  label: "prose:smc-pion-pion-scattering",
  title: "Pion--pion scattering and pionium",
  cites: [],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-7 integration of PR #21964 (QOU.StandardModel.PionPionScatteringAdlerZeroAndPioniumBridge; " +
        "witness pion-pion-scattering-adler-zero-and-pionium.witness.json): exact Weinberg 7:-2 " +
        "law and Adler zero, NA48/2 (-0.21/-0.34 sigma), DIRAC pionium lifetime 2.89-2.91 fs " +
        "(-0.91/-1.00 sigma, > 6.5 sigma chiral-log enhancement), and f_0(500) bracketing the Roy pole.",
    },
  ],
});
