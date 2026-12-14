import { prose } from "../../schema/builders";

export default prose({
  label: "prose:sm-params-strong-coupling",
  title: "Strong coupling upward confinement flow",
  uses: [
    "prop:exact-two-loop-qcd-upward-compression",
    "def:aether-parameter",
  ],
  cites: [
    "caswell1974",
    "chetyrkin-kniehl-steinhauser1997",
  ],
  tags: [
    "appendix",
    "standard-model",
    "parameters",
    "gauge-couplings",
    "strong-coupling",
  ],
  computation: {
    engine: "python",
    script: "computations/standard_model/strong_coupling_upward_rg_probe.py",
    witness: [
      "computations/standard_model/strong-coupling-upward-rg-audit.witness.json",
    ],
    status: "experimental",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Wave-6 Sector 2 (qou-w6s2): side-by-side bare mu_cell(q_0) = m_p / [3]_{q_0} (308.266 MeV) and Type-B gluon-reflection dressed Lambda_MSbar^(3)(q_0) = ((q_0^2 + 2) / [3]_{q_0}^2) m_p (327.342 MeV) upward flow across Nf = 3 -> 4 -> 5 via closed-form Lambert-W_{-1} inversion of Phi_{N_f}(u) = u - r ln(1 + u / r) and CKS MS-bar decoupling (selected = none, 0 fitted parameters).",
    },
  ],
});
