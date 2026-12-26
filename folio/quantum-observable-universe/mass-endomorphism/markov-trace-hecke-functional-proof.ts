import { proof } from "../../schema/builders";

export default proof({
  label: "prf:markov-trace-hecke-functional",
  title: "Proof that the Markov trace is a linear functional on $H_n(q)$, and of the connected-sum rule",
  uses: ["prop:markov-trace-hecke-functional", "prop:markov-trace-recursive-reducer"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-07",
      body: "(Superseded 2026-12-23: the knot factor in Lean is now existsUnique_central_tauC, which uses the dual basis of tau and no splitting, as the narrative does.) The Lean formalisation proves descent directly (rel_ctx: the word trace kills each relation in every context) rather than through Ocneanu's existence theorem, and builds the knot factor from a splitting (markov_trace_eq_tau_mul_knotFactor); the narrative uses non-degeneracy of tau instead, which needs no splitting.",
    },
  ],
});
