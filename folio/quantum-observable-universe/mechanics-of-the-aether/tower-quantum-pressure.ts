import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tower-quantum-pressure",
  lean: {
    ref: "qou:QOU.FluidDynamics.DiscreteQuantumPressure.tower_quantum_pressure_every_item",
    validation: "not_checked",
  },
  title: "Quantum pressure on every level of a tower of algebras",
  uses: ["prop:discrete-quantum-pressure"],
  tags: ["quantum-pressure", "fluid-dynamics", "bratteli", "tower", "hecke", "discrete"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.FluidDynamics.DiscreteQuantumPressure.tower_quantum_pressure_every_item (QOU/FluidDynamics/TowerPressureEveryItem.lean); before, it named tower_quantum_pressure only. Axioms propext, Classical.choice, Quot.sound at most. Issue #21345." },
    {
      kind: "note",
      date: "2026-12-08",
      body:
        "(Superseded 2026-12-28.) Parts (a)-(d) are bundled in `tower_quantum_pressure` " +
        "(`QOU/FluidDynamics/DiscreteQuantumPressure.lean`), over an arbitrary commutative " +
        "ring, from `qp_levelGauge`, `qp_force_eq_deg_sub`, `qp_up_sub_down` and " +
        "`plancherel_mass_conserved`; the Pieri and branching rules enter only as " +
        "hypotheses. The corner count on the Young lattice is a remark, not formalised; it " +
        "is checked exactly to n = 8 by " +
        "`computations/substrate/tower_quantum_pressure_probe.py` (14/14), preregistered in " +
        "`docs/audits/2026-12-03-tower-quantum-pressure/`. Issue #10959.",
    },
  ],
});
