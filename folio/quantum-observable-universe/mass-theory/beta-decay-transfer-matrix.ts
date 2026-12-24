import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration beta_decay_transfer_matrix proves the traces and determinants of the three crossing matrices $T_{pp}, T_{nn}, T_{mix}$, the equal-spacing identity $T_{mix} - T_{nn} = T_{pp} - T_{mix}$, and (theorem delta_beta_scalar) that this common difference is the scalar matrix $\\tfrac12(q - q^{-1})\\mathbb{I}$, stated fraction-free as $2\\Delta_\\beta = (q - q^{-1})\\mathbb{I}$. The reading of $\\Delta_\\beta$ as the effect of the $T_{3,5}$ insertion in every beta transition is the physical interpretation in the opening paragraph, outside the italic statement, and is not formalised." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:beta-decay-transfer-matrix",
  title:
    "Beta decay as a universal matrix-valued polynomial in $q$",
  tags: [
    "beta-decay",
    "transfer-matrix",
    "polynomial",
    "q-deformed",
    "skein",
    "hecke",
    "universal",
    "matrix",
  ],
  lean: { ref: "qou:QOU.Archimedean.BetaDecayTransfer.beta_decay_transfer_matrix",
    validation: "not_checked",
  },
  uses: ["prop:skein-polynomial-transfer-matrix", "def:beta-decay-skein"],
});
