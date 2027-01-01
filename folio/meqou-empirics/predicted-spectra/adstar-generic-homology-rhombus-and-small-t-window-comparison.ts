import { remark } from "../../schema/builders";

export default remark({
  label: "rem:adstar-generic-homology-rhombus-and-small-t-window-comparison",
  title:
    "Dimension-$2$--$6$ $A_d^*$ walk-parity and rhombus scan, $L = 4$ $A_4^*$ Faà di Bruno resolvent bound, and the certified small-$t$ analytic window at 85 dps",
  interprets:
    "meqou-geometry-and-mass:thm:adstar-generic-homology-rhombus-and-small-t-window",
  computation: {
    engine: "mpmath",
    status: "verified",
    script:
      "computations/alpha/alpha_em_qou_afb4_small_t_window_and_adstar_generic_probe.py",
    witness:
      "computations/alpha/alpha-em-qou-afb4-small-t-window-and-adstar-generic-probe.witness.json",
    requires: ["mpmath"],
  },
  uses: [
    "meqou-geometry-and-mass:thm:adstar-generic-homology-rhombus-and-small-t-window",
    "prop:em-coupling-fixed-point",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: ["codata2022"],
  tags: [
    "alpha-em",
    "fine-structure",
    "a4-star-lattice",
    "faa-di-bruno",
    "small-t-window",
    "comparison-boundary",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "85-dps `mpmath` evaluation of `thm:adstar-generic-homology-rhombus-and-small-t-window` across $d = 2..6$ and on the $L = 4$ $A_4^*$ torus at both proton and muon `q0` pins, backed by `computations/alpha/alpha-em-qou-afb4-small-t-window-and-adstar-generic-probe.witness.json` (`q0Anchor = 'comparison'`, `0` fitted parameters, `0` float64). Explicitly records the remaining $t_{\\mathrm{phys}} / t_* \\approx 1.96 \\times 10^6$ non-perturbative gap to $t_{\\mathrm{phys}} = 4\\pi \\alpha_{\\mathrm{EM}}$.",
    },
  ],
});
