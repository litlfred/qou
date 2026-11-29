import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration beta_decay_transfer_matrix proves the traces and determinants of the three crossing matrices $T_{pp}, T_{nn}, T_{mix}$ and the equal-spacing identity $T_{mix} - T_{nn} = T_{pp} - T_{mix}$; that the $T_{3,5}$ insertion produces a universal matrix $\\Delta_\\beta(q)$ governing every beta transition is not formalised." },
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
  uses: ["prop:skein-polynomial-transfer-matrix"],
});
