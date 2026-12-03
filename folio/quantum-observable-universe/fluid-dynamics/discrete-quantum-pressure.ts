import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:discrete-quantum-pressure",
  lean: {
    ref: "qou:QOU.FluidDynamics.DiscreteQuantumPressure.two_mul_sum_sq_qp",
    validation: "not_checked",
  },
  title: "Discrete quantum pressure on a weighted graph and on a fusion graph",
  uses: ["rem:madelung-fluid", "prop:kron-reduction"],
  cites: ["madelung1927", "bohm1952"],
  tags: ["madelung", "quantum-pressure", "fluid-dynamics", "fusion-graph", "discrete"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-03",
      body:
        "All parts are proved in `QOU/FluidDynamics/DiscreteQuantumPressure.lean` over an " +
        "arbitrary field: `qp_eq_ratio`, `qp_smul`, `qp_boxProd`, `two_mul_sum_sq_qp`, " +
        "`qp_eq_of_stationary`, `qp_fusion`, `qp_chain_bulk`, `two_sub_qtwo`. The " +
        "amplitude is an input; no physical identification is made. Bean `qou-0r9y`.",
    },
  ],
});
