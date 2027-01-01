import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:nine-strand-hopf-quantum",
  title: "C9-H: the electron's Hopf quantum is carried through",
  lean: { ref: "qou:QOU.Nuclear.NineStrandBetaAmplitude.NineStrandHopfQuantum" },
  tags: ["beta-decay", "nine-strand", "neutron"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): (`hopfQuantum_iff`) | (`c9F_and_c9H_iff`) | Lean: class `NineStrandHopfQuantum` in [`NineStrandBetaAmplitude.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/NineStrandBetaAmplitude.lean); `hopfQuantum_iff` in [`BetaDecayConjectureAudit.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/BetaDecayConjectureAudit.lean)." },
    { kind: "note", date: "2026-12-07", body: "Provenance relocated from the block prose by the voice-leak drain (qou-d4kh, 2026-12-07); see docs/coordination/owner-rulings.md for each ruling: (owner ruling 2026-11-28)" },
  ],
});
