import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:bring-residue-resolvent",
  tracking: ["qou-e7uk"],
  title: "Bring residue to canonical resolvent form $1/(1 - h_q \\cdot q^{\\alpha_{\\mathrm{shift}}})$",
  cites: ["suslin1991", "thurston1978"],
  uses: [],
  defines: [],
  tags: ["normalization", "no-fitting", "uniqueness", "bring", "residue", "open-conjecture"],
  lean: { ref: "qou:QOU.BraidKnot.bring_residue_equation" },
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Kind changed proposition -> conjecture (owner card 2026-12-11, \"Apply all\"): no proof is given. The Lean `bring_residue_equation` proves only the resolvent algebra $(1 - h_q q^n) F_n(q) = 1$ given $1 - h_q q^n \\neq 0$; it does not identify the Bring residue with $F_n$. Bean qou-e7uk tracks the algebraic identification of the residue." },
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
