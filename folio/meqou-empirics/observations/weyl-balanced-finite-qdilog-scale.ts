import { definition } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default definition({
  label: "def:weyl-balanced-finite-qdilog-scale",
  renamedFrom: ["conj:weyl-balanced-finite-qdilog-scale"],
  title: "C9-Λ (Weyl-balanced): the nine-strand release scale (a choice of the model)",
  lean: { ref: "qou:QOU.Nuclear.NineStrandConditionalDischarge.WeylBalancedFiniteQDilogScale" },
  uses: ["prop:weyl-balanced-mode-bar-even"],
  tags: ["beta-decay", "nine-strand", "quantum-dilogarithm"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 18:23:13Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM3zGKXcaDhR2xb3mQuP3bnB), option \"Yes, the eight, one PR each\", applying the one-rule ruling of 2027-01-01. Was conj:weyl-balanced-finite-qdilog-scale. The block said the identification of this normalisation as the release scale is the hypothesis, pending a normalisation pin: that is a choice, so it is a definition. The proved bar-evenness of each harmonic mode is now prop:weyl-balanced-mode-bar-even. No accuracy row currently rests on it (the tritium row that named it has been Selected since 2026-12-17). Old text in fsh-guts/retired-blocks/one-rule-2027-01-01-dtg4/ (6493980578). Bean qou-xl24. No number changes." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Lean: class `WeylBalancedFiniteQDilogScale` in [`NineStrandConditionalDischarge.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/NineStrandConditionalDischarge.lean)." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-xl24: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
