import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration brings_is_qou proves a conjunction of facts about $\\Sigma_4$ (units $2,3,5,6,120$ from $30 \\in R^\\times$, rank $3$ of the Woronowicz cotangent module, vanishing of a Casimir intertwiner, genus $4$, $\\chi = -6$, the Kummer root levels $\\{1,2,3,6\\}$ and total ramification $14$); the construction of a quantum observable universe from $\\Sigma_4$ is not formalised." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:brings-is-qou",
  lean: { ref: "qou:BraidKnotOctonion.brings_is_qou",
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
