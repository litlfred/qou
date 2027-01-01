import { remark } from "../../schema/builders";

export default remark({
  label: "rem:braided-monodromy-pressure",
  renamedFrom: ["rem:quantum-pressure-gradient-braided-origin"],
  title: "Braided monodromy pressure under the Hecke relation: $\\mathrm{P}(\\sigma^2) = h^2$",
  lean: {
    ref: "qou:QOU.FluidDynamics.ReebPressureBraided.reebOp_sq_hecke",
    validation: "not_checked",
  },
  uses: ["prop:tetrahedral-drift-sweedler-euler"],
  computation: {
    engine: "python+mpmath",
    script: "computations/standard_model/ntable_n18_n43_f12_probe.py",
    witness: "computations/standard_model/ntable-n18-n43-f12.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  tags: ["hecke-algebra", "braiding", "pressure", "ring-first", "interpretation"],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "Moved from Annex C (`rem:quantum-pressure-gradient-braided-origin`) under bean `qou-axp1` Tranche A5a (owner move-not-copy ruling, 2027-01-01); kind (`remark`) and `validation: \"not_checked\"` preserved from source. Lean, sorry-free, no measured input: `reebOp_sq`, `reebOp_sq_hecke`, `reebOp_sq_scalar`, `trace_sq_hecke` in `QOU/FluidDynamics/ReebPressureBraided.lean`. That the Reeb pressure is a bond length or force constant is NOT claimed.",
    },
  ],
});
