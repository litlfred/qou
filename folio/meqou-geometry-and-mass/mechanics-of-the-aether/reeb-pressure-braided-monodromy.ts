import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:discrete-quantum-pressure",
  label: "rem:reeb-pressure-braided-monodromy",
  title: "The Reeb pressure of the braid monodromy is the squared Hecke coefficient",
  uses: ["prop:discrete-quantum-pressure", "rem:discrete-quantum-pressure-madelung-factor"],
  tags: ["quantum-pressure", "hecke", "braided-monoidal", "reeb"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-12",
      body:
        "Owner request 2026-12-12 (braided remarks for derived laws). Lean: " +
        "`QOU.FluidDynamics.ReebPressureBraided.reebOp_sq`, `reebOp_sq_hecke`, `trace_sq_hecke`, " +
        "`reebOp_sq_scalar`; `QOU.FluidDynamics.BondLengthFromPressure.reebPressure_eq`. " +
        "Scope (a): the identification of this pressure with a bond length is the open class " +
        "`BondLengthIsPressure` and is not claimed.",
    },
  ],
});
