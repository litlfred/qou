import { definition } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default definition({
  label: "def:nine-strand-saddle-factorises",
  renamedFrom: ["conj:nine-strand-saddle-factorises"],
  title: "C9-F: the nine-strand release with pinned saddle weights (a choice of the model)",
  lean: { ref: "qou:QOU.Nuclear.NineStrandBetaAmplitude.NineStrandSaddleFactorises" },
  uses: ["prop:nine-strand-saddle-release"],
  tags: ["beta-decay", "nine-strand", "neutron"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 18:23:13Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM3zGKXcaDhR2xb3mQuP3bnB), option \"Yes, the eight, one PR each\", applying the one-rule ruling of 2027-01-01. Was conj:nine-strand-saddle-factorises. Its own Lean docstring says the content is the choice of grading, and saddleFactorises_iff shows the class says no more than Delta F = 2 Lambda L(q): a definition. The computed release under the pinned weights, and the uniform-weighting alternative, are now prop:nine-strand-saddle-release. The q_beta_nine_strand row no longer lists this block as a conjecture; PR 22468 moves that row to Selected. Old text in fsh-guts/retired-blocks/one-rule-2027-01-01-dtg4/ (2dc4f2023f). Bean qou-8mrf. No number changes." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): (`pinned_release`) | (`saddleFactorises_iff`) | (`uniform_release_eq_lepton_ratio`) | Lean: class `NineStrandSaddleFactorises` and `pinned_release` in [`NineStrandBetaAmplitude.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/NineStrandBetaAmplitude.lean); `saddleFactorises_iff` in [`BetaDecayConjectureAudit.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/BetaDecayConjectureAudit.lean)." },
    { kind: "note", date: "2026-12-07", body: "Provenance relocated from the block prose by the voice-leak drain (qou-d4kh, 2026-12-07); see docs/coordination/owner-rulings.md for each ruling: The earlier statement quantified over all saddle weights and was equivalent to; Owner card 2026-12-04, *\"Pin saddle weights in C9-F\"*." },
  ],
});
