import { remark } from "../../schema/builders";

export default remark({
  label: "rem:adelic-base-ring-integration",
  renamedFrom: ["rem:adelic-substrate-integration"],
  title: "Motivation for the adelic base ring and Tate integration",
  interprets: "meqou-foundations:def:adelic-base-ring",
  tags: ["adeles", "macroscopic-limit", "tate-integral", "global"],
  uses: [
    "meqou-foundations:def:adelic-base-ring",
    "def:archimedean-realization-functor",
    "meqou-geometry-and-mass:def:algebraic-quantum-volume",
    "meqou-foundations:def:classical-limit-functor",
  ],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): of [classical Riemann zeta](#def:classical-riemann-zeta)" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): already noted in\n[classical limit (preamble)](#sec:classical-limit-preamble)" },
  ],
  cites: ["tate1967"],
});
