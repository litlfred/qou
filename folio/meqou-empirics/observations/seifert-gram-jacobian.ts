import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:seifert-gram-jacobian",
  renamedFrom: ["conj:seifert-gram-jacobian"],
  title: "The Seifert ratio of $T(2,9)$ and $T(3,5)$ is a ratio of Gram determinants",
  lean: { ref: "qou:QOU.Observations.SeifertGramRatio.seifert_gram_jacobian", validation: "leanok" },
  proofs: ["prf:seifert-gram-jacobian"],
  tags: ["alpha-em"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 09:58:00Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMJp6JHeuBVshZ4dqPV1qFFy), option \"Yes, all nine pages\". Kind conjecture -> proposition, corrected: two rank 8 pairings, not one 8x8 pairing, and the power q^8 is forced by q -> 1/q. The class SeifertIsGramJacobian only restated the ratio and is no longer cited. Bean qou-ml40. The former text is in the Recycle Bin (fsh-guts/retired-blocks/one-rule-2027-01-02-observations-spectra/)." },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"(owner, 2026-12-04)\" after \"not as a conditional prediction\"." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Lean: class `SeifertIsGramJacobian` and theorem `gramJac_mul_alexander` in [`ConditionalRowConjectures.lean`](../../quantum-observable-universe/lean/QOU/Observations/ConditionalRowConjectures.lean)." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-ml40: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
