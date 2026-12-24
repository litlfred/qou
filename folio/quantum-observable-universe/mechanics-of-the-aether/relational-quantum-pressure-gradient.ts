import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:relational-quantum-pressure-gradient",
  lean: {
    ref: "qou:QOU.FluidDynamics.RelationalQuantumPressureGradient.relational_quantum_pressure_gradient_and_burau_spiroid",
    validation: "not_checked",
  },
  title: "Relational quantum-pressure gradient and the reduced Burau chiral transfer matrix",
  uses: ["prop:discrete-quantum-pressure"],
  cites: ["madelung1927", "bohm1952"],
  tags: ["madelung", "quantum-pressure", "fluid-dynamics", "burau", "discrete"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-08",
      body:
        "Parts (a)-(g) are bundled one-to-one in " +
        "`QOU.FluidDynamics.RelationalQuantumPressureGradient.relational_quantum_pressure_gradient_and_burau_spiroid`, " +
        "pure `[CommRing K]` (with `[LinearOrder L] [IsStrictOrderedRing L]` for the two ordered-ring " +
        "discriminant inequalities in (g), zero `Real`, zero custom axioms). Keeps the first-order " +
        "osmotic velocity 1-cochain `osmoticCochain` (`Phi_B - Phi_A = log_q(a_B/a_A)`) distinct from " +
        "the second-order quantum-pressure gradient `qpGrad` (`Q_B - Q_A`, `qou-0r9y`), and uses the " +
        "quadratic Burau skein parameter `t` (`(B_i + t)(B_i - 1) = 0` on the `(2,1)` summand of `H_3`, " +
        "`qou-kblq`). Certified at 85 dps (`0` float64) by " +
        "`computations/probes/relational_quantum_pressure_gradient_probe.py` and " +
        "`computations/probes/relational-quantum-pressure-gradient-probe.witness.json`. Bean `qou-wsnq`.",
    },
  ],
});
