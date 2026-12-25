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
    "celmaster-gonsalves1979",
    "deur-brodsky-deteramond2015",
    "deur-brodsky-deteramond2016",
    "gardi-grunberg-karliner1998",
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
      date: "2026-12-18",
      body:
        "Relabelled Selected by owner card 2026-12-18 ('Open a PR that relabels alpha_s as Selected and adds the missing citations?', option 'Yes, open the PR'). Sources: docs/audits/2026-12-17-accuracy-conditional-rows-audit.md row 630 (measured m_c, m_b thresholds; dressed arm shown; 2L/4L midpoint) and the thread 'Attack the alpha_s conditional' (threshold sensitivity 1/(3 pi) per heavy quark; scheme lemma ln(Lambda'/Lambda) = 6k/b0; the reflection factor is a reading taken from the muon sector).",
    },
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Wave-6 Sector 2 (qou-w6s2): side-by-side bare mu_cell(q_0) = m_p / [3]_{q_0} (308.266 MeV) and Type-B gluon-reflection dressed Lambda_MSbar^(3)(q_0) = ((q_0^2 + 2) / [3]_{q_0}^2) m_p (327.342 MeV) upward flow across Nf = 3 -> 4 -> 5 via closed-form Lambert-W_{-1} inversion of Phi_{N_f}(u) = u - r ln(1 + u / r) and CKS MS-bar decoupling. The dressed arm's n_f thresholds are the measured PDG m_c, m_b, so it is not a zero-fit result; the row is Selected since 2026-12-18 (label corrected by owner tap 2026-12-25 17:27Z).",
    },
  ],
});
