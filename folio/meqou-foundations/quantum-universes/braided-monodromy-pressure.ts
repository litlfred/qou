import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:braided-monodromy-pressure",
  title: "Braided monodromy pressure under the Hecke relation: $\\mathrm{P}(\\sigma^2) = h^2$",
  lean: {
    ref: "qou:QOU.FluidDynamics.ReebPressureBraided.reebOp_sq_hecke",
    validation: "leanok",
  },
  uses: [],
  tags: ["hecke-algebra", "braiding", "pressure", "ring-first"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Promoted from Annex C (`rem:quantum-pressure-gradient-braided-origin`) under bean `qou-axp1` Tranche A5a; particle-free ring identity backed directly by `QOU.FluidDynamics.ReebPressureBraided.reebOp_sq_hecke` (and companion `reebOp_sq`, `trace_sq_hecke`).",
    },
  ],
});
