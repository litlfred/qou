import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:nine-strand-saddle-factorises",
  title: "C9-F: the nine-strand saddle factorises (weights pinned)",
  lean: { ref: "qou:QOU.Nuclear.NineStrandBetaAmplitude.NineStrandSaddleFactorises" },
  tags: ["beta-decay", "nine-strand", "neutron"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): (`pinned_release`) | (`saddleFactorises_iff`) | (`uniform_release_eq_lepton_ratio`) | Lean: class `NineStrandSaddleFactorises` and `pinned_release` in [`NineStrandBetaAmplitude.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/NineStrandBetaAmplitude.lean); `saddleFactorises_iff` in [`BetaDecayConjectureAudit.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/BetaDecayConjectureAudit.lean)." },
    { kind: "note", date: "2026-12-07", body: "Provenance relocated from the block prose by the voice-leak drain (qou-d4kh, 2026-12-07); see docs/coordination/owner-rulings.md for each ruling: The earlier statement quantified over all saddle weights and was equivalent to; Owner card 2026-12-04, *\"Pin saddle weights in C9-F\"*." },
  ],
});
