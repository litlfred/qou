import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:closed-quartet-share",
  title: "A bond in a closed quartet has the full share, and whether a quartet is closed is free",
  lean: { ref: "qou:QOU.Nuclear.QuartetClosedReadout.closed_quartet_readout" },
  uses: [
    "def:bond-energy-counts-both-ends",
    "prop:two-ended-share-half",
    "meqou-geometry-and-mass:prop:sl4-fundamental-quartet-zero-weight-closure",
    "meqou-standard-model:prop:bond-share-closed-strands",
  ],
  proofs: ["prf:closed-quartet-share"],
  tags: ["nuclear-binding", "edge-share", "wigner-quartet", "model-choice"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Bean qou-h1e0. Lean, sorry-free, over a commutative ring. The equation of the cell term is QOU.Nuclear.QuartetCellTwoEnded.cell_term, the trace of each bond is tau_bond there. Audit docs/audits/2027-01-02-quartet-cell-two-ended.md." },
  ],
});
