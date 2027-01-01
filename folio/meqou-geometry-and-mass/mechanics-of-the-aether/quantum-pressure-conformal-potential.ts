import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-pressure-conformal-potential",
  title: "Quantum pressure as the potential of a conjugated Laplacian",
  lean: { ref: "qou:QOU.FluidDynamics.DiscreteWeylConjugation.quantum_pressure_conformal_potential" },
  proofs: ["prf:quantum-pressure-conformal-potential"],
  uses: ["prop:discrete-quantum-pressure"],
  cites: ["lichnerowicz1963"],
  tags: ["quantum-pressure", "graph-laplacian", "conformal-rescaling", "weitzenbock"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.FluidDynamics.DiscreteWeylConjugation.quantum_pressure_conformal_potential. Axioms propext, Classical.choice, Quot.sound at most. Issue #21123." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). Lean, sorry-free: `DiscreteWeylConjugation` (`lap_conj`, `qp_eq_zero_iff`, `lap_eq_neg_qp_mul`), `DiscreteLichnerowicz` (`edge_diff`, `lichnerowicz`)." },
  ],
});
