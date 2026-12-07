import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:topological-mass-cat-descended",
  lean: { ref: "qou:QOU.TopologicalMass.CatDescended.cat_descended_trace_eq",
    validation: "not_checked",
  },
  title: "The trace of the descent projection is the descended trace",
  tags: ["descent", "categorical-trace", "ascent-embedding", "mass"],
  uses: ["lem:topological-mass-cat-eigenspace"],
  proofs: ["prf:topological-mass-cat-descended"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "**Lean scope.** `lean/QOU/MassTheory/cat_descended_is_base_mass.lean` " +
        "proves the trace identity over a commutative ring with finite free modules " +
        "(`cat_descended_trace_eq`). Identifying the descended integrand with the " +
        "base-level mass integrand is tracked by bean `tmdsc`.",
    },
  ],

});
