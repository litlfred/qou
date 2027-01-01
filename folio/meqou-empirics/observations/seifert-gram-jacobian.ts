import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:seifert-gram-jacobian",
  title: "Seifert pairing as the Chern\u2013Simons Gram Jacobian",
  lean: { ref: "qou:QOU.Observations.ConditionalRowConjectures.SeifertIsGramJacobian" },
  tags: ["alpha-em"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"(owner, 2026-12-04)\" after \"not as a conditional prediction\"." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Lean: class `SeifertIsGramJacobian` and theorem `gramJac_mul_alexander` in [`ConditionalRowConjectures.lean`](../../quantum-observable-universe/lean/QOU/Observations/ConditionalRowConjectures.lean)." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-ml40: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
