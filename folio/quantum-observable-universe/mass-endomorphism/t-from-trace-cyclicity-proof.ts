import { proof } from "../../schema/builders";

export default proof({
  label: "prf:t-from-trace-cyclicity",
  of: "prop:t-from-trace-cyclicity",
  title: "Proof that word reversal preserves every trace on the Hecke algebra",
  uses: ["prop:t-from-trace-cyclicity"],
  cites: ["geckpfeiffer2000", "jones1987"],
  lean: { ref: "qou:QOU.BraidsAndKnots.TFromTraceCyclicityAll.t_from_trace_cyclicity_package" },
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Formal counterpart (moved verbatim from prose): In Lean, Steps 1 to 4 are `mem_span_succ`, `trace_rev_prefixed`, `trace_rev` and `cyclic_reverse` in `QOU.IwahoriHecke.HeckeTraceReversal`, and `markovTrace_orientationReversal` applies them to the matrix trace of every Hecke representation, for every number of strands. The word facts are `orientationReversal_involutive`, `orientationReversal_crossings` and `orientationReversal_perm`, and `t_from_trace_cyclicity_package` bundles the four in the form stated." },
  ],
});
