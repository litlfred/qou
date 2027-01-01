import { remark } from "../../schema/builders";

export default remark({
  label: "rem:quantum-pressure-gradient-braided-origin",
  title: "Braided origin of the quantum-pressure gradient",
  interprets: "meqou-geometry-and-mass:prop:discrete-quantum-pressure",
  uses: ["meqou-foundations:prop:braided-monodromy-pressure", 
    "prop:tetrahedral-drift-sweedler-mean-and-euler-operator",
  ],
  lean: {
    ref: "qou:QOU.FluidDynamics.ReebPressureBraided.reebOp_sq_hecke",
    validation: "not_checked",
  },
  tags: ["appendix", "standard-model", "quantum-pressure", "braided-monoidal", "interpretation"],
  computation: {
    engine: "python+mpmath",
    script:
      "computations/standard_model/ntable_n18_n43_f12_probe.py",
    witness:
      "computations/standard_model/ntable-n18-n43-f12.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-12",
      body:
        "Scope (a), owner direction 2026-12-12 (push derived laws back to the braided structure). Lean, sorry-free, no measured input: `reebOp_sq` (pressure at `σ²` is `(σ - σi)²`, ring identity), `reebOp_sq_hecke` (under `σ² = hσ + 1`, `σ - σi = h` and the pressure is `h²`), `reebOp_sq_scalar`, `trace_sq_hecke` (`σ² + σi² = 2 + h²`), in `QOU/FluidDynamics/ReebPressureBraided.lean` (merged via PR #13851; not recompiled in this container). That the Reeb pressure is a bond length or force constant is NOT claimed: it is the open class `BondLengthFromPressure.BondLengthIsPressure`.",
    },
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «that identification is the open class `BondLengthIsPressure`.»" },
  ],
});
