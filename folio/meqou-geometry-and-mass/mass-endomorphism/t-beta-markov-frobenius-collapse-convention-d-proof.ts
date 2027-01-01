import { proof } from "../../schema/builders";

export default proof({
  label: "prf:t-beta-markov-frobenius-collapse-convention-d",
  title: "Proof that the Markov trace at convention D is dagger-invariant and positive, with the three-row null cone",
  uses: [
    "prop:t-beta-markov-frobenius-collapse-convention-d",
    "prop:t-beta-markov-frobenius-collapse",
    "prop:categorical-mass-markov",
    "meqou-foundations:prop:hoefsmit-seminormal-form",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Lean support cited there: BraidKnotOctonion/WtraceTwistedPositivity.lean. Former wording: In Lean the anti-involution is `Hecke.dag`. Over an ordered commutative ring, for `seminormalRepOf`: the intertwining is `diag_mul_repOf_dag`, the positivity of the weights `pairW_pos_of_isUnit` (from `offDiag_pos_of_isUnit`), and the block null cone `trace_repOf_mul_dag_eq_zero_iff`, with its weighted-sum form `weighted_trace_repOf_mul_dag_eq_zero_iff`. Over an ordered field, for `wtrace`: (I) and (P) are `wtrace_dag` and `wtrace_mul_dag_nonneg`, the null cone `wtrace_mul_dag_eq_zero_iff`, and the whole statement `t_beta_collapse_conventionD`." },
  ],
});
