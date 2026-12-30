import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:log-mean-chain-rule",
  title: "The logarithmic mean makes the discrete chain rule exact",
  lean: { ref: "qou:QOU.Transcendental.FluidDynamics.LogMean.chain_rule_every_item" },
  tags: ["discretisation", "nelson", "logarithmic-mean"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Transcendental.FluidDynamics.LogMean.chain_rule_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21250." },
    {
      kind: "status",
      date: "2026-12-03",
      body: "Owner card 2026-12-03 (\"All three\", proposal docs/proposals/2026-12-03-exposition-rework-formal-groups-pilot-wave.md, move 3). Lean: `QOU.PhotonDiscussionChecks.logMean_mul_log_sub` (sorry-free). The identity is standard in the gradient-flow discretisation literature (Maas; Mielke), cited from memory and not yet in the library, so no citation key is attached.",
    },
  ],
});
