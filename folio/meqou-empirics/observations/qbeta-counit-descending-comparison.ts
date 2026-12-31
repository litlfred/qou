import { remark } from "../../schema/builders";

export default remark({
  label: "rem:qbeta-counit-descending-comparison",
  interprets: "meqou-standard-model:prop:qbeta-counit-closed-form",
  title: "The coordinate sum against the descending functionals",
  uses: ["meqou-standard-model:prop:qbeta-counit-closed-form"],
  tags: ["beta-decay", "q-value", "markov-trace", "comparison-with-experiment"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Wave-20 r-process waiting-point and drip-line integration (PR #22139, RProcessWaitingPointsBetaDelayedNeutronAndSahaEquilibriumBridge; downstream macroscopic consistency F29/F49, 120/100/85-dps dual-engine witness, 2.47e-84 parity, fake_retirements = 0): 133Sn S_n -26 keV (-1.09%), 9/10 AME2020 beta-delayed 1n windows (133Sn near-threshold miss reported), 4/4 Saha magic waiting-point pile-ups (80Zn, 130Cd, 195Tm, 196Yb), and exact zero-fit Tin drip line at doubly-magic 176Sn (N = 126).",
    },
  ],
});
