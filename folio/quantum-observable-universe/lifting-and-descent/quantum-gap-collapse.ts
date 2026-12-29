import { theorem } from "../../schema/builders";

export default theorem({
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.AlgebraicSubstrate.quantum_gap_collapse_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21176." },
    { kind: "refined-framing", date: "2026-12-11", body: "Direction of the limit stated (result-completeness drain, owner standing rule 2026-12-11, rule 2: hidden hypothesis stated). From below, $\\Omega_q = \\hbar_q^{-1} \\to -\\infty$, so item 4 needs $q \\to 1^{+}$, which is what the proof and the Lean (`nhdsWithin 1 (Set.Ioi 1)`) use. The previous text read: \"Items 1, 2 and 4 are taken over the reals, with item 2 at every point $z \\neq 0$ and for every polynomial.\"" },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "thm:quantum-gap-collapse",
  title: "Collapse of the quantum gap",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.quantum_gap_collapse_every_item",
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
