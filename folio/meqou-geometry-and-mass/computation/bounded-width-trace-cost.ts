import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bounded-width-trace-cost",
  title: "A fixed-width trace costs linear time, not $3^c$",
  lean: { ref: "qou:QOU.Information.WordEval.bounded_width_trace_cost" },
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Lean ref moved from traceCost_fst (the trace only) to QOU.Information.WordEval.bounded_width_trace_cost: the evaluator returns tr(M₁⋯M_c), uses d·c·d² multiplications, at most d³c, and at fixed d the count is not super-polynomial. The consequence for braid families (the regular representation of H_n has dimension n!, so bounded strand number gives an empty computational horizon) is read off from this and is not separately formalised." },
    {
      kind: "note",
      date: "2026-11-28",
      body:
        "Lean: `QOU/InformationTheory/WordEvalCost.lean` — `evalCost`, `evalCost_fst` (result is `l.prod *ᵥ v`), `evalCost_snd` (count `c·d²`), `traceCost_fst` (result is `trace l.prod`), `traceCost_snd` (count `d·c·d²`), `traceCost_not_superPoly` (for fixed `d` the count is not `SuperPolynomial`, the predicate of `PhysicalIntractability`). The second paragraph's application to `H_n` uses the regular representation and is not itself formalised.",
    },
  ],
  tags: ["transfer-matrix", "computational-horizon", "matrix-trace"],
  uses: ["meqou-geometry-and-mass:def:computational-horizon", "prop:skein-polynomial-transfer-matrix"],
});
