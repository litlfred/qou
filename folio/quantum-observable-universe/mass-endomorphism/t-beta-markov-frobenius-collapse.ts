import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:t-beta-markov-frobenius-collapse",
  title:
    "Minimum-Frobenius-norm collapse $T_\\beta = S \\cdot 1$ on $H_n(R, q)$",
  lean: {
    ref: "qou:QOU.QBeta.MarkovFrobeniusCollapse.t_beta_collapse",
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
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration t_beta_collapse proves $S^2 \\leq \\tau(XX^\\dagger)$ for every $X$ with $\\tau(X) = S$, with equality exactly at $X = S \\cdot 1$, for a positive-definite twisted trace; the case of the degenerate trace at $z = q^3/(q^2+1)$, where the minimiser is unique only up to the radical, is not formalised.",
    },
  ],
});
