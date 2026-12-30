import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:t-beta-markov-frobenius-collapse-convention-d",
  title:
    "At $z = q^3/(q^2+1)$ the Markov trace is $\\dagger$-invariant and positive on $Y Y^\\dagger$; its null cone is the three-row part",
  lean: {
    ref: "qou:QOU.SchurWeyl.SeminormalRep.t_beta_collapse_conventionD",
    validation: "not_checked",
  },
  uses: [
    "prop:t-beta-markov-frobenius-collapse",
    "prop:categorical-mass-markov",
    "meqou-foundations:prop:hoefsmit-seminormal-form",
  ],
  cites: ["wenzl1988", "hoefsmit1974"],
  proofs: ["prf:t-beta-markov-frobenius-collapse-convention-d"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body:
        "Promoted from the first section of rem:t-beta-markov-frobenius-collapse-context (bean qou-ifuw): hypotheses (I) and (P) of prop:t-beta-markov-frobenius-collapse for every n, the null-cone identification, and the collapse they give. Lean BraidKnotOctonion/WtraceTwistedPositivity.lean: t_beta_collapse_conventionD bundles wtrace_dag, wtrace_mul_dag_nonneg and the new wtrace_mul_dag_eq_zero_iff with the completed square. The file was restated ring-first: the diagonal form D, the intertwining D·ρ(X†) = ρ(X)ᵀ·D, D > 0 and the block null cone (trace_repOf_mul_dag_eq_zero_iff, weighted_trace_repOf_mul_dag_eq_zero_iff) are over an ordered commutative ring for seminormalRepOf (q·qi = 1, poles units, 1 < q); only the last step is over an ordered field, because wtrace and seminormalRep are defined over a field. Its field_simp is gone. Axioms: propext, Classical.choice, Quot.sound. The route is not the orthogonal form (it needs square roots): Young's seminormal form is self-adjoint for a positive diagonal form D (pairW).",
    },
  ],
  tags: ["markov-trace", "frobenius", "q-beta", "min-norm", "star-pairing", "convention-d", "trace-convention"],
});
