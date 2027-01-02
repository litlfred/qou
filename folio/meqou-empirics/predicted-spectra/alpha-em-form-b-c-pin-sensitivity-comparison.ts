import { remark } from "../../schema/builders";

export default remark({
  label: "rem:alpha-em-form-b-c-pin-sensitivity-comparison",
  title:
    "Parabolic coset versus irreducible Specht modules, substrate-pin monotonicity, and multi-variant $\\alpha_{\\mathrm{EM}}^{-1}$ comparison",
  interprets: "meqou-standard-model:prop:alpha-em-specht-exclusion-and-two-loop-monotone",
  uses: [
    "meqou-standard-model:prop:alpha-em-specht-exclusion-and-two-loop-monotone",
    "prop:em-coupling-fixed-point",
  ],
  cites: [
    "dipper-james1986",
    "jones1987",
    "codata2022",
    "goncharov1995",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/probes/alpha_em_specht_and_form_b_c_monotone_probe.py",
    witness:
      "computations/probes/alpha-em-specht-and-form-b-c-monotone-probe.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  tags: [
    "alpha-em",
    "fine-structure",
    "specht-module",
    "pin-sensitivity",
    "bloch-group",
    "comparison-boundary",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-02",
      body:
        "Certified `LawvereCut.Cut ℚ` separation proved in `QOU/StandardModel/AlphaEmFormBMonotonicityAndTwoLoop.lean` (`alpha_em_band_and_multi_arm_separation_cuts`); 85-dps proton-pinned numerical evaluation (`q0Anchor = 'proton'`) in `computations/probes/alpha-em-specht-and-form-b-c-monotone-probe.witness.json` across `ACCURACY.md` §5.1 #2 and beans `qou-l4t2`, `qou-aemx`, and `qou-q0pl`.",
    },
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-9 integration of PR #21980 (QOU.StandardModel.QuantumHallJosephsonMetrologyTriangleBridge; " +
        "witness quantum-hall-josephson-metrology-triangle.witness.json): exact K_J^2 R_K h = 4 " +
        "(0e-159), 8-plateau integer/Laughlin/Jain QHE ladder, Form C Z_0 = 376.730313421 Ohm " +
        "(+0.145 sigma / +0.023 ppb vs CODATA 2022, +0.513 sigma vs Fan 2023 g-2), and explicit " +
        "5.49 sigma Rb-vs-Cs atomic-recoil audit.",
    },
  ],
});
