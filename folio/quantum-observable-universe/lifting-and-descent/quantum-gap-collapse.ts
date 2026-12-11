import { theorem } from "../../schema/builders";

export default theorem({
  authorNotes: [
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "thm:quantum-gap-collapse",
  title: "Collapse of the quantum gap",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.quantum_gap_collapse",
    validation: "not_checked",
  },
  uses: [
    "def:classical-limit-functor",
    "def:categorical-reeb-derivation",
  ],
  cites: ["hartshorne-1977", "edge1978", "goto-watanabe-1978"],
  tags: [
    "quantum-gap",
    "classical-limit",
    "collapse",
    "braiding-trivialization",
  ],
});
