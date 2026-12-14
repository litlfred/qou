import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:pn-crossing-trace-average",
  title: "The $\\mathfrak{p}\\mathfrak{n}$ weight is the trace average of one crossing",
  lean: { ref: "qou:QOU.Confinement.PnCrossing.pn_trace_average",
    validation: "not_checked",
  },
  uses: [
    "def:atomic-braid",
    "def:atom-knot",
  ],
  cites: ["jones1987"],
  tags: ["atomic-braid", "markov-trace", "pn-crossing", "linearity"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): forward link to the atom definition later in the chapter, replaced by its plain meaning; original wording: \"so the [atom](#def:atom-knot) is a closed braid.\"" },
    { kind: "note", date: "2026-12-07", body: "Owner ruling 2026-12-07 (card option \"Braid plus trace average\", thread \"Back knots, observation and fluid proofs with Lean\"): each pn pair is one crossing, so the atom stays a closed braid, and Table 1's mixed entry is read as the trace-averaged weight. Numbers do not change. Lean: pn-crossing-trace-average.lean, sorry-free; axioms propext, Classical.choice, Quot.sound. Recorded in docs/coordination/owner-rulings.md." },
  ],
});
