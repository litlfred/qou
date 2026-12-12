import { remark } from "../../schema/builders";

export default remark({
  label: "rem:quantum-pressure-gradient-braided-origin",
  title: "Where the quantum-pressure gradient comes from in the braided structure",
  interprets: "prop:discrete-quantum-pressure",
  uses: [
    "prop:discrete-quantum-pressure",
    "prop:tetrahedral-drift-sweedler-mean-and-euler-operator",
  ],
  lean: {
    ref: "qou:QOU.FluidDynamics.ReebPressureBraided.reebOp_sq_hecke",
    validation: "not_checked",
  },
  tags: ["appendix", "standard-model", "quantum-pressure", "braided-monoidal", "interpretation"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-12",
      body:
        "Scope (a), owner direction 2026-12-12 (push derived laws back to the braided structure). Lean, sorry-free, no measured input: `reebOp_sq` (pressure at `σ²` is `(σ - σi)²`, ring identity), `reebOp_sq_hecke` (under `σ² = hσ + 1`, `σ - σi = h` and the pressure is `h²`), `reebOp_sq_scalar`, `trace_sq_hecke` (`σ² + σi² = 2 + h²`), in `QOU/FluidDynamics/ReebPressureBraided.lean` (cherry-picked from PR #13851, commit 8886789f90; not yet compiled in this branch's container). That the Reeb pressure is a bond length or force constant is NOT claimed: it is the open class `BondLengthFromPressure.BondLengthIsPressure`.",
    },
  ],
});
