import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-branching-trace-decomposition",
  title: "Proof of Hecke branching trace decomposition",
  uses: ["prop:hecke-branching-trace-decomposition"],
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "Rewritten to follow the Lean proof of hecke_branching_trace_decomposition (cyclicity, Kronecker mixed product, trace against a block-diagonal matrix, and the β = 1 corollary). The semisimplicity and branching-rule discussion that justified the branched basis moved to the statement block, after the italic statement, as the cited source of the hypothesis." },
  ],
});
