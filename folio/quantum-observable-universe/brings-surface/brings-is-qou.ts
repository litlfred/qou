import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-12-11", body: "The Lean declaration brings_is_qou proves, over any nontrivial commutative ring $R$ with $30 \\in R^\\times$ and any $q, q^{-1} \\in R$ with $[2]_q = q + q^{-1} \\in R^\\times$, the ingredients of the statement: units $2,3,5,6,120$; rank $3$ of the Woronowicz cotangent module; vanishing of every Casimir intertwiner $V_0 \\to V_1$ at that $q$; genus $4$; $\\chi = -6$; the Kummer root levels $\\{1,2,3,6\\}$; total ramification $14$. The case $q = 1$ is brings_is_qou_at_one. The final assembly into a quantum observable universe, via the cited passage from a quantum universe, is not formalised." },
    { kind: "status", date: "2026-12-11", body: "Result-completeness drain (owner standing rule 2026-12-11, rules 3 and 4): the statement is narrowed to the data the Lean proves, now at general $q$ with $[2]_q$ a unit (`brings_qou_data`; the old `brings_is_qou` fixed $q = 1$). The conclusion that $\\Sigma_4$ is a quantum observable universe, with the Haar-form and gerbe hypotheses and the cited rank-3 calculus, moves to `rem:brings-is-qou-passage`. Title changed from \"Bring's surface is a quantum observable universe\"." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration brings_is_qou proves a conjunction of facts about $\\Sigma_4$ (units $2,3,5,6,120$ from $30 \\in R^\\times$, rank $3$ of the Woronowicz cotangent module, vanishing of a Casimir intertwiner, genus $4$, $\\chi = -6$, the Kummer root levels $\\{1,2,3,6\\}$ and total ramification $14$); the construction of a quantum observable universe from $\\Sigma_4$ is not formalised." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:brings-is-qou",
  lean: { ref: "qou:QOU.Brings.brings_qou_data",
    validation: "not_checked",
  },
  title: "Bring's surface supplies the data of a quantum observable universe",
  uses: [
    "def:brings-surface",
    "thm:qu-to-qou",
    "prop:yekutieli-lifting",
    "lem:brings-euler-characteristic",
    "lem:brings-riemann-hurwitz",
  ],
  proofs: ["prf:brings-is-qou"],
});
