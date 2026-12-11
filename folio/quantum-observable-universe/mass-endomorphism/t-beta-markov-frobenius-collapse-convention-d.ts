import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:t-beta-markov-frobenius-collapse-convention-d",
  title:
    "At $z = q^3/(q^2+1)$ the Markov trace is $\\dagger$-invariant and positive on $Y Y^\\dagger$; its null cone is the three-row part",
  lean: {
    ref: "qou:QOU.SchurWeyl.SeminormalRep.t_beta_hypotheses_conventionD",
    validation: "not_checked",
  },
  uses: [
    "prop:t-beta-markov-frobenius-collapse",
    "prop:categorical-mass-markov",
    "prop:hoefsmit-seminormal-form",
  ],
  cites: ["wenzl1988", "hoefsmit1974"],
  proofs: ["prf:t-beta-markov-frobenius-collapse-convention-d"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body:
        "Promoted from the first section of rem:t-beta-markov-frobenius-collapse-context (bean qou-ifuw): hypotheses (I) and (P) of prop:t-beta-markov-frobenius-collapse for general n, and the null-cone identification. Lean BraidKnotOctonion/WtraceTwistedNullCone.lean: t_beta_hypotheses_conventionD bundles wtrace_dag and wtrace_mul_dag_nonneg (BraidKnotOctonion/WtraceTwistedPositivity.lean, already on main and not cited before) with the new trace_rep_mul_dag_eq_zero_iff and wtrace_mul_dag_eq_zero_iff. Ordered field, 1 < q; the seminormal form needs the field, the order gives the signs. Axioms: propext, Classical.choice, Quot.sound. The route is not the orthogonal form (it needs square roots): Young's seminormal form is self-adjoint for a positive diagonal form D (pairW).",
    },
  ],
  tags: ["markov-trace", "frobenius", "q-beta", "min-norm", "star-pairing", "convention-d", "trace-convention"],
});
