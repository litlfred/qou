import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Archimedean.descartes_elliptic_curve_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21255." },
    { kind: "status", date: "2026-12-11", body: "Result-completeness drain (owner standing rule 2026-12-11, rule 2): the statement now names the hypothesis $q > 0$ and the shift $X = x - (z+1)/3$, and says that $\\mathcal{E}_q$ is elliptic exactly when its discriminant is nonzero (it degenerates where $4p^3 + 27r^2 = 0$). New Lean bundle descartes_elliptic_curve_statement connects the colour cubic to $x^3 + px + r$ through the shift and proves the $s$-forms, including the factor $s^2 + s - 1$." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:descartes-elliptic-curve",
  title:
    "The Descartes elliptic curve $\\mathcal{E}_q$",
  tags: [
    "elliptic-curve",
    "descartes",
    "color-fibration",
    "substrate-parameter",
    "golden-ratio",
    "weierstrass",
  ],
  lean: { ref: "qou:QOU.Archimedean.descartes_elliptic_curve_every_item",
    validation: "not_checked",
  },
  uses: [
    "rem:color-tube-cubic",
  ],
});
