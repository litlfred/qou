import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:relaxed-vertex-rounding",
  renamedFrom: ["meqou-annexes:prop:relaxed-vertex-rounding"],
  title: "Comparing value-zero mixtures on edges by slopes, over an ordered ring",
  lean: { ref: "qou:QOU.Optimization.RelaxedVertexRounding.relaxed_vertex_rounding",
    validation: "not_checked",
  },
  cites: ["schrijver1986theory"],
  proofs: ["prf:relaxed-vertex-rounding"],
  tags: ["linear-programming", "lp-relaxation", "rounding", "ordered-ring"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Optimization.RelaxedVertexRounding.relaxed_vertex_rounding. Axioms propext, Classical.choice, Quot.sound at most. Issue #21157." },
    { kind: "status", date: "2026-12-27", body: "Part 6 is `exists_vertex_or_edge` in lean/ToricConicOpt/RelaxedVertexSupport.lean, sorry-free, over a strictly ordered commutative ring (bean qou-stpe). It replaces the sentence that the relaxed optimum lying on an edge is not proved." },
    { kind: "status", date: "2026-12-26", body: "New block for a ToricConicOpt Lean module with no block (bean qou-tbue, epic qou-qm2d). Module: lean/ToricConicOpt/RelaxedVertexRounding.lean, no sorry and no axiom. slopeNum and crossValNum are defs. Part 1 is crossVal_eq; part 2 is mixture; part 3 is crossVal_le_iff_slope_le; part 4 is slope_le_of_margin; part 5 is crossVal_le_of_margin (named by lean.ref). The selection-LP setting (feasible words, relaxed optimum on an edge) is the module docstring's motivation only; the Lean statements are the inequalities about the six or eight ring elements stated here." },
  ],
});
