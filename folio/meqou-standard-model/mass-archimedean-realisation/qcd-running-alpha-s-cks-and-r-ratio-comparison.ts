import { remark } from "../../schema/builders";

export default remark({
  label: "rem:qcd-running-alpha-s-cks-and-r-ratio-comparison",
  title:
    "85-dps 4-loop QCD running coupling and $e^+e^- \\to \\mathrm{hadrons}$ $R(s)$ comparison against world data",
  interprets: "thm:qcd-running-alpha-s-cks-and-r-ratio",
  uses: [
    "thm:qcd-running-alpha-s-cks-and-r-ratio",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: [
    "gross-wilczek1973",
    "politzer1973",
    "chetyrkin-kniehl-steinhauser1997",
    "broadhurst-kataev-tarasov1993",
    "pdg2024",
    "codata2022",
  ],
  computation: {
    engine: "python+mpmath",
    status: "verified",
    script:
      "computations/standard_model/qcd_running_alpha_s_and_r_ratio_bridge_probe.py",
    witness: [
      "computations/standard_model/qcd-running-alpha-s-and-r-ratio-bridge.witness.json",
    ],
  },
  tags: [
    "qcd-running",
    "r-ratio",
    "witness",
    "comparison",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Backed by `computations/standard_model/qcd-running-alpha-s-and-r-ratio-bridge.witness.json` (`q0Anchor = 'proton'`, `selected = 'none'`, `free_parameters = 0`, 384-bit FLINT Taylor-60 ODE vs 100-dps mpmath closed-form antiderivative, max diff `3.98e-89`).",
    },
  ],
});
