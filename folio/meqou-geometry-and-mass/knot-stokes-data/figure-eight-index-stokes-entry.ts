import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:figure-eight-index-stokes-entry",
  renamedFrom: ["meqou-annexes:prop:figure-eight-index-stokes-entry"],
  title: "The index of the figure-eight knot is its first Stokes entry, to all orders",
  lean: { ref: "qou:QOU.QBeta.FourOneIndex.figure_eight_index_stokes_entry" },
  proofs: ["prf:figure-eight-index-stokes-entry"],
  uses: ["prop:tetrahedron-index-triality", "prop:tetrahedron-index-degree", "prop:figure-eight-stokes-leading"],
  cites: ["garoufalidis-gu-marino2023peacock", "dimofte-gaiotto-gukov2013", "garoufalidis2012"],
  tags: ["tetrahedron-index", "q-series", "stokes", "figure-eight"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.QBeta.FourOneIndex.figure_eight_index_stokes_entry. Axioms propext, Classical.choice, Quot.sound at most. Issue #21162." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, tetrahedron-index cluster). Lean, sorry-free: `FourOneLatticeSum.tt_fin` (finiteness), `FourOneIndex.rotIndex_eq_stokes` and `rotIndex_odd` (part a), `FourOneLatticeSum.SS_rec` and `FourOneIndex.two_SS` (b), `stokes_m01` (c), `coeff_one_stokes` and `stokes_ne_of_nonneg` (d). Equation (1) is `TetColumnSum.W_closed`, (2) is `conv_closed`." },
  ],
});
