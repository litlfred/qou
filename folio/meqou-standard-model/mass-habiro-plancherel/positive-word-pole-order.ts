import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:positive-word-pole-order",
  title: "Pole order at $q = 0$ of a positive braid word: at most its length, attained on $V_{(1^n)}$",
  uses: ["prop:alpha-shift-torus-knot"],
  proofs: ["prf:positive-word-pole-order"],
  lean: { ref: "qou:QOU.BraidsAndKnots.PositiveWordPoleOrder.trace_scaled_prod_mem" },
  tags: ["pole-order", "positive-braid", "wedderburn-channel", "lattice", "alpha-shift"],
  authorNotes: [
    { kind: "status", date: "2026-12-31", body: "Proposed text (draft) for an owner card; argument from swarm manager #2, checked here. Lean proves the generic lattice bound (`trace_scaled_prod_mem`) and the attainment by the sign value (`sign_scaled_pow_mem`, `sign_scaled_pow_not_mem`); the Hecke lattice itself (the existence of a q·T_i-stable lattice in each irreducible) is argued in the proof, not formalised. Checked on the six compounds of the confinement witness and on 30 random positive words at n = 3, 4, 5 (exact sympy, exploratory); (1^n) attains the maximum but is often not the unique maximiser." },
  ],
});
