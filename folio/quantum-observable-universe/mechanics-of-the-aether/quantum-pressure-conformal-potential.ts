import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-pressure-conformal-potential",
  title: "Quantum pressure as the potential of a conjugated Laplacian",
  lean: { ref: "qou:QOU.FluidDynamics.DiscreteWeylConjugation.lap_conj" },
  proofs: ["prf:quantum-pressure-conformal-potential"],
  uses: ["prop:discrete-quantum-pressure"],
  cites: ["lichnerowicz1963"],
  tags: ["quantum-pressure", "graph-laplacian", "conformal-rescaling", "weitzenbock"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). Lean, sorry-free: `DiscreteWeylConjugation` (`lap_conj`, `qp_eq_zero_iff`, `lap_eq_neg_qp_mul`), `DiscreteLichnerowicz` (`edge_diff`, `lichnerowicz`)." },
  ],
});
