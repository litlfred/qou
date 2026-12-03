import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tower-quantum-pressure",
  lean: {
    ref: "qou:QOU.FluidDynamics.DiscreteQuantumPressure.qp_up_sub_down",
    validation: "not_checked",
  },
  title: "Quantum pressure on every level of a tower of algebras",
  uses: ["prop:discrete-quantum-pressure"],
  tags: ["quantum-pressure", "fluid-dynamics", "bratteli", "tower", "hecke", "discrete"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-03",
      body:
        "Parts (a)-(d) are proved over an arbitrary field in " +
        "`QOU/FluidDynamics/DiscreteQuantumPressure.lean` (`qp_levelGauge`, " +
        "`qp_force_eq_deg_sub`, `qp_up_sub_down`, `plancherel_mass_conserved`); the Pieri " +
        "and branching rules enter only as hypotheses. Part (e) is elementary corner " +
        "combinatorics, checked exactly to n = 8 by " +
        "`computations/substrate/tower_quantum_pressure_probe.py` (14/14). Expectations " +
        "were preregistered in `docs/audits/2026-12-03-tower-quantum-pressure/`; the sl2 " +
        "wall appearing only at even levels was not foreseen. Issue #10959.",
    },
  ],
});
