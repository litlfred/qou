import { remark } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default remark({
  label: "rem:nine-strand-hopf-quantum",
  renamedFrom: ["conj:nine-strand-hopf-quantum"],
  title: "C9-H (reading): the electron's Hopf quantum is carried through",
  lean: { ref: "qou:QOU.Nuclear.NineStrandBetaAmplitude.NineStrandHopfQuantum" },
  tags: ["beta-decay", "nine-strand", "neutron"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 18:23:13Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM3zGKXcaDhR2xb3mQuP3bnB), option \"Yes, the eight, one PR each\", applying the one-rule ruling of 2027-01-01. Was conj:nine-strand-hopf-quantum. The block already called itself a reading: Q_beta = Delta F rests on the energy balance with the neutral-state energy set to zero, which every known route writes in, so it cannot be proved or refuted inside the model. It is a remark marked as a reading; the Lean class NineStrandHopfQuantum is kept as its formal shape, and the nine-strand Q_beta row stays conditional on it. Old text in fsh-guts/retired-blocks/one-rule-2027-01-01-dtg4/ (dfac1eedcb). Bean qou-84z7. No number changes." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): (`hopfQuantum_iff`) | (`c9F_and_c9H_iff`) | Lean: class `NineStrandHopfQuantum` in [`NineStrandBetaAmplitude.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/NineStrandBetaAmplitude.lean); `hopfQuantum_iff` in [`BetaDecayConjectureAudit.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/BetaDecayConjectureAudit.lean)." },
    { kind: "note", date: "2026-12-07", body: "Provenance relocated from the block prose by the voice-leak drain (qou-d4kh, 2026-12-07); see docs/coordination/owner-rulings.md for each ruling: (owner ruling 2026-11-28)" },
  ],
});
