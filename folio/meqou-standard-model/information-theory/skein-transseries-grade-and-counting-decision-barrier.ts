import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:skein-transseries-grade-and-counting-decision-barrier",
  title:
    "Transseries grade separation on length-filtered skein systems, logical independence of the Toda transfer in a propositional model, and independence of Kummer specializations",
  lean: {
    ref: "qou:QOU.Information.skein_transseries_grade_and_counting_decision_barrier",
    validation: "leanok",
  },
  proofs: ["prf:skein-transseries-grade-and-counting-decision-barrier"],
  uses: ["meqou-geometry-and-mass:prop:skein-transseries-counting-barrier", 
    "prop:bounded-width-trace-cost",
    "meqou-geometry-and-mass:prop:jvw-tractable-orders",
    "def:computational-horizon",
    "thm:geometry-of-incompleteness",
    "prop:cocenter-trace-and-outer-derivation-wall",
  ],
  cites: [
    "jaeger1990",
    "arora2009",
    "aaronsonwigderson2009",
    "conway1976",
    "mulmuleysohoni2001",
  ],
  tags: [
    "transseries-grade",
    "surreal-birthday",
    "counting-vs-decision",
    "toda-barrier",
    "kummer-obstruction",
    "obstruction-hierarchy",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (issue #17303). Former wording: the Lean result proves them in that model." },
    {
      kind: "note",
      date: "2026-12-16",
      body: "Main-paper obstruction capstone exposing the compiled 0-sorry theorems of QOU.InformationTheory.{SkeinSurrealGrade, PNeqNpWallUnification, CountingDecisionBarrier, OptionBCountingTransfer, QouPNeqNp, ObstructionGenericity, ObstructionVerdictCap} (0 ℝ, 0 Matrix, 0 Classical). Anchors speculative-open-problems (#meqou-standard-model:prop:skein-transseries-grade-and-counting-decision-barrier).",
    },
  ],
});
