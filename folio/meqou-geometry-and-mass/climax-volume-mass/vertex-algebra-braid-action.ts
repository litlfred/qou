import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:vertex-algebra-braid-action",
  title: "The braid part of the vertex-algebra presentation acts on tensor powers",
  lean: {
    ref: "qou:QOU.SchurWeyl.JimboActionKernel.ker_jimbo_eq_traceRadicalIdeal",
    validation: "not_checked",
  },
  uses: [
    "rem:vertex-algebra-relations-catalogue",
    "prop:vertex-algebra-relations",
  ],
  proofs: ["prf:vertex-algebra-braid-action"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "New: the part of conj:vertex-algebra-presentation that is proved on main, split off when the conjecture was narrowed (owner card 2027-01-02 10:12Z, \"PR: proposition plus narrowed conjecture\"; audit docs/audits/2027-01-02-vertex-algebra-restatement.md). Lean: items 1 and 3 `JimboActionKernel.jimbo` and `jimboMarkov` (a `MarkovTraceFamily`: `tr_one`, `tr_cyclic`, `tr_incl`, `tr_markov`); item 2 `QOU.MassTheory.Vol1ClusterBWave2AlgebraicBridge.vertex_algebra_QU1_relations_on_tensor_powers` (any commutative ring); item 4 the cited `ker_jimbo_eq_traceRadicalIdeal`." },
  ],
  cites: ["jimbo1986", "jones1987", "wenzl1988", "goodman-delaharpe-jones1989"],
  tags: ["vertex-operator", "hecke-algebra", "presentation", "markov-trace", "jimbo-representation"],
});
