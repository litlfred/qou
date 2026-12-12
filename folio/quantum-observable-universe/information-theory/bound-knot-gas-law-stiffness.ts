import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:quantum-ideal-gas-law",
  label: "rem:bound-knot-gas-law-stiffness",
  title: "Bound-knot gas law: binding term, equilibrium stiffness and anharmonic term",
  uses: ["prop:quantum-ideal-gas-law"],
  tags: ["ideal-gas", "bound-state", "partition-function", "stiffness"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-12",
      body:
        "Owner request 2026-12-12 (braided remarks for derived laws). Lean: " +
        "`QOU.FluidDynamics.BoundKnotGasLaw.bound_law`, " +
        "`QOU.FluidDynamics.BoundKnotEquilibriumDerivatives.deriv_partition`, `second_deriv_at_root`, " +
        "`third_deriv_at_root`. Scope (a): that the weight $W$ is the diatomic Gibbs factor and that " +
        "its root is the bond length are the open classes `BoundStateZeroPressure` and " +
        "`BondLengthIsPressure`; no spectroscopic value is derived here.",
    },
  ],
});
