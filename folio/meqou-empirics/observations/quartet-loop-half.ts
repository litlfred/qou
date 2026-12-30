import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quartet-loop-half",
  title: "The closed-loop increment is at most one half, with equality only at q = 1",
  lean: { ref: "qou:QOU.Nuclear.QuartetLoopHalf.quartet_loop_every_item" },
  uses: ["conj:quartet-bonds-close-loop"],
  tags: ["nuclear-binding", "edge-share", "wigner-quartet"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.Nuclear.QuartetLoopHalf.quartet_loop_every_item (QOU/Nuclear/QuartetLoopEveryItem.lean); before, it named loop_increment_le_half only. Axioms propext, Classical.choice, Quot.sound at most. Issue #21321." },
    { kind: "note", date: "2026-12-18", body: "Lean QOU.Nuclear.QuartetLoopHalf: quartet_share_eq_loop_mul, loop_increment, loop_increment_half_defect, loop_increment_le_half, loop_increment_eq_half_iff. Bean qou-h1e0." },
  ],
});
