import { remark } from "../../schema/builders";

export default remark({
  label: "rem:general-tower-riemann-weyl-lovelock-exhaustion-comparison",
  title:
    "135-dps curvature and Lovelock atlas across $d = 1 \\dots 9$ and continuum variational boundary",
  interprets: "meqou-foundations:thm:general-tower-riemann-weyl-lovelock-exhaustion",
  uses: [
    "meqou-foundations:thm:general-tower-riemann-weyl-lovelock-exhaustion",
    "prop:gravity-trace-equation-dim3",
  ],
  cites: [
    "weyl1923",
    "witten1988gravity",
  ],
  computation: {
    engine: "python+mpmath",
    status: "verified",
    script:
      "computations/standard_model/general_tower_riemann_weyl_lovelock_gravity_probe.py",
    witness: [
      "computations/standard_model/general-tower-riemann-weyl-lovelock-gravity.witness.json",
    ],
  },
  tags: [
    "curvature",
    "weyl-tensor",
    "lovelock",
    "witness",
    "comparison",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Backed by `computations/standard_model/general-tower-riemann-weyl-lovelock-gravity.witness.json` (`q0Anchor = 'independent'`, `selected = 'none'`, `fitted_parameters = 0`, `fake_retirements = 0`, 135-dps `flint.arb` vs 130-dps `mpmath` across all 56 certified quantities for `d = 1..9`, max dual-engine gap `0.0`, plus SymPy exact zero residuals). Kept strictly particle-free in Volume IB (`mechanics-of-the-aether`).",
    },
  ],
});
