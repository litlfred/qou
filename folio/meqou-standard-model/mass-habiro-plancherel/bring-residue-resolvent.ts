import { definition } from "../../schema/builders";

export default definition({
  label: "def:bring-resolvent",
  renamedFrom: ["conj:bring-residue-resolvent"],
  tracking: ["qou-e7uk"],
  title: "The Bring resolvent $1/(1 - h_q \\cdot q^{n})$",
  cites: ["suslin1991", "thurston1978"],
  uses: ["meqou-foundations:sec:introduction-named-choices"],
  defines: ["bring-resolvent"],
  tags: ["normalization", "no-fitting", "uniqueness", "bring", "residue"],
  lean: { ref: "qou:QOU.BraidKnot.bring_residue_equation" },
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Owner card tap 2026-12-26 21:39:24Z, option \"Make it a definition\" on \"Make choice N70 a definition, or keep it a choice?\". Named choice N70 retired: the residue claim is dropped and F_n is a definition (owner card tap 13:52:22Z 2026-12-23, option \"Proofs, wording and N70\"). Lean over any commutative ring: QOU.PreTranscription.T2BringResolventResidue. Construction of a residue stays tracked by qou-e7uk." },
    { kind: "status", date: "2026-12-15", body: "Restated as a definition plus named choice N70 by owner card tap 17:28:10Z 2026-12-15, option \"Definition plus named choice\" (thread \"Define and report the T3 braid conjectures\", issue #14939). Construction of the residue stays tracked by qou-e7uk. Old text in fsh-guts under retired-blocks/t3-braid-pullback-2026-12-15." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"so the statement is a conjecture and its Lean carrier states it rather than proving it.\"" },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Restated as a conjecture by the result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rule 1), tracked by qou-e7uk. The Lean defines the resolvent as (1 - h_q q^n)^{-1} and checks it is a reciprocal when the denominator is nonzero (a class field); the residue integral on Bring's surface is not defined or evaluated. The cites do not prove the evaluation.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The scaffolded open math, the Lean structure, the class-instance\nclosure, and the downstream consequence" },
    {
      kind: "note",
      date: "2026-05-30",
      body: "The residue/resolvent step was shared across PRs #1444 (α_EM), #1445 (p-n averaging), and #1455 (meson m_K/m_π); the α_shift universal derivation chain audit doc is dated 2026-05-30.",
    },
  ],
});
