import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-12-11", body: "The Lean declaration brings_is_qou proves, over any nontrivial commutative ring $R$ with $30 \\in R^\\times$ and any $q, q^{-1} \\in R$ with $[2]_q = q + q^{-1} \\in R^\\times$, the ingredients of the statement: units $2,3,5,6,120$; rank $3$ of the Woronowicz cotangent module; vanishing of every Casimir intertwiner $V_0 \\to V_1$ at that $q$; genus $4$; $\\chi = -6$; the Kummer root levels $\\{1,2,3,6\\}$; total ramification $14$. The case $q = 1$ is brings_is_qou_at_one. The final assembly into a quantum observable universe, via the cited passage from a quantum universe, is not formalised." },
  ],
  label: "prop:brings-is-qou",
  lean: { ref: "qou:QOU.Brings.brings_is_qou",
    validation: "not_checked",
  },
  title: "Bring's surface is a quantum observable universe",
  uses: [
    "def:brings-surface",
    "thm:qu-to-qou",
    "prop:yekutieli-lifting",
  ],
  proofs: ["prf:brings-is-qou"],
});
