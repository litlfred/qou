import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:discrete-quantum-pressure",
  lean: {
    ref: "qou:QOU.FluidDynamics.DiscreteQuantumPressure.discrete_quantum_pressure",
    validation: "not_checked",
  },
  title: "Discrete quantum pressure on a weighted graph and on a fusion graph",
  uses: ["rem:madelung-fluid", "meqou-foundations:prop:kron-reduction"],
  cites: ["madelung1927", "bohm1952"],
  tags: ["madelung", "quantum-pressure", "fluid-dynamics", "fusion-graph", "discrete"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-08",
      body:
        "Parts (a)-(g) are bundled in `discrete_quantum_pressure` " +
        "(`QOU/FluidDynamics/DiscreteQuantumPressure.lean`), over an arbitrary commutative " +
        "ring with `IsUnit` for nonvanishing, from `qp_smul`, `qp_boxProd`, " +
        "`two_mul_sum_sq_qp`, `qp_eq_of_stationary`, `qp_fusion`, `chainQp_profile`, " +
        "`two_sub_qtwo` and `qp_starMesh`. In (f) the Clebsch-Gordan rule (half-line fusion " +
        "graph and the recursion of quantum dimensions) is an input, not derived. The " +
        "amplitude is an input; no physical identification is made. Bean `qou-0r9y`.",
    },
  ],
});
