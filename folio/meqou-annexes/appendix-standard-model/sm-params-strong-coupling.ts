import { prose } from "../../schema/builders";

export default prose({
  label: "prose:sm-params-strong-coupling",
  title: "Strong coupling upward confinement flow",
  uses: [
    "prop:exact-two-loop-qcd-upward-compression",
    "prop:strong-scale-one-free-number",
    "meqou-foundations:def:aether-parameter",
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
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 19:00:57Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM3oSJGZTPeu8Vf5kjgySpuQ), option \"Show the P2 arms, list every rung\": the corpus charm and bottom thresholds of the published strong coupling are read at the P2 boundary M_U (m_c 1.3381, m_b 5.5479 GeV), not at the retired window point k = 7 (F19, a selection by miss); alpha_s(M_Z) 0.11824 -> 0.11749 at four loops. Old text in fsh-guts/retired-blocks/charm-bottom-window-2027-01-02/." },
    {
      kind: "status",
      date: "2026-12-29",
      body:
        "Owner, 2026-12-29 ('go' on the card 'Which alpha_s(M_Z) arm should the scorecard publish?', option 1 'Corpus thresholds, 4 loops'; bean qou-as5z): the published arm is now `dressed_corpus_quark_thresholds`, the dressed anchor with the corpus's own m_c(m_c) = 1.2757 GeV and m_b(m_b) = 4.1758 GeV (both Selected rows) as thresholds, and the published value is the 4-loop run, not a 2L/4L bracket. alpha_s(M_Z) 0.11500-0.11673 -> 0.11824 (+0.27 sigma); alpha_s(m_tau) 0.3149 -> 0.3230. The pure-q_0 arm stays as a comparison arm. Evidence: computations/probes/alpha_s/PREREGISTRATION.md.",
    },
    {
      kind: "status",
      date: "2026-12-25",
      body:
        "Owner card 2026-12-25 17:27Z ('One structural arm each'): the published alpha_s(M_Z) and alpha_s(m_tau) now come from one arm, `dressed_pure_q0_thresholds` (witness key `published_arm`): the reflection-dressed anchor, which the module identifies with Lambda_MSbar^(3), with the pure-q_0 thresholds m_tau(q_0) and [3]_{q_0} m_tau(q_0), so no measured quark mass enters. The arm is fixed structurally, not by its miss. alpha_s(M_Z) midpoint 0.11766 -> 0.11586; alpha_s(m_tau) 4L 0.3230 -> 0.3149. Still Selected: the Lambda_MSbar^(3) identification is a reading and the value is the 2L/4L midpoint.",
    },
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
        "Wave-6 Sector 2 (qou-w6s2): side-by-side bare mu_cell(q_0) = m_p / [3]_{q_0} (308.266 MeV) and Type-B gluon-reflection dressed Lambda_MSbar^(3)(q_0) = ((q_0^2 + 2) / [3]_{q_0}^2) m_p (327.342 MeV) upward flow across Nf = 3 -> 4 -> 5 via closed-form Lambert-W_{-1} inversion of Phi_{N_f}(u) = u - r ln(1 + u / r) and CKS MS-bar decoupling.",
    },
  ],
});
