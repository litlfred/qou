import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:t-beta-markov-frobenius-collapse",
  title:
    "Minimum-Frobenius-norm collapse $T_\\beta = S \\cdot 1$ on $H_n(R, q)$",
  lean: {
    ref: "qou:QOU.MassTheory.Backing.TBetaMarkovFrobeniusCollapse.t_beta_collapse_mod_radical",
    validation: "not_checked",
  },
  uses: [
    "prop:markov-trace-frobenius-selection",
  ],
  cites: ["jones1987", "wenzl1988"],
  computation: {
    engine: "sympy",
    script:
      "computations/qbeta/qbeta_markov_trace_norm_probe.py",
    witness:
      "computations/qbeta/qbeta-markov-trace-norm-probe.witness.json",
    status: "verified",
  },
  tags: [
    "markov-trace",
    "frobenius",
    "q-beta",
    "min-norm",
    "categorical-collapse",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-11",
      body: "Statement narrowed to what the Lean proves (owner standing rule 2026-12-11, rules 2 and 4). The hidden hypotheses are stated: (I) †-invariance of the trace and (P) positivity of the twisted form. The conclusion is the bound with equality exactly on S·1 plus the null cone, with no non-degeneracy assumed. lean.ref repointed from QOU.QBeta.MarkovFrobeniusCollapse.t_beta_collapse (which proved only X = S ⇒ X·X = S·S in the aether model A = R) to t_beta_collapse_mod_radical (QOU/MassTheory/Backing/TBetaMarkovFrobeniusCollapse.lean), over an ordered commutative ring and any unital algebra; axioms propext, Quot.sound. The source of (I) and (P), the identification of the null cone at z = q³/(q²+1) with the blocks of three or more rows (general n: bean qou-ifuw), the untwisted counterexample, the c_k corollary and the categorical reading moved to rem:t-beta-markov-frobenius-collapse-context.",
    },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration t_beta_collapse proves $S^2 \\leq \\tau(XX^\\dagger)$ for every $X$ with $\\tau(X) = S$, with equality exactly at $X = S \\cdot 1$, for a positive-definite twisted trace; the case of the degenerate trace at $z = q^3/(q^2+1)$, where the minimiser is unique only up to the radical, is not formalised.",
    },
  ],
});
