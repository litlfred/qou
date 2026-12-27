import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:dilogarithm-truncation-fails",
  title: "No truncated $q$-product gives the trace of the quantum dilogarithm",
  tags: ["quantum-dilogarithm", "truncation", "markov-trace"],
  uses: ["def:quantum-dilogarithm-disambiguation", "prop:cell-depth-truncation", "prop:braid-trace-never-zero"],
  lean: { ref: "qou:QOU.Transcendental.MassTheory.DilogarithmTruncation.trace_ne_trace_truncProd" },
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-27",
      body: "Replaces the former conj:quantum-dilogarithm-stratified (tr_M(Phi_q(z) T_w) equals the trace with the product cut at the NF support depth). Lean QOU/Transcendental/MassTheory/DilogarithmTruncation.lean: exists_tendsto_truncProd (convergence), strictMono_truncProd, strictAnti_truncProd, limit_ne_truncProd (part 1), trace_ne_trace_truncProd (part 2). Literature: elementary, monotone convergence.",
    },
  ],
});
