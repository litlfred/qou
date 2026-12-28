import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pressure-gradient-boundary-flux",
  title: "The flux of a pressure gradient out of a region",
  lean: { ref: "qou:QOU.FluidDynamics.CausalConeBoundaryFlux.boundary_flux_every_item" },
  proofs: ["prf:pressure-gradient-boundary-flux"],
  uses: ["prop:relational-quantum-pressure-gradient"],
  cites: ["lyons-peres2016"],
  tags: ["quantum-pressure", "divergence-theorem", "graph-laplacian"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.FluidDynamics.CausalConeBoundaryFlux.boundary_flux_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21242." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). Lean, sorry-free: `CausalConeBoundaryFlux` (`interior_flux_eq_zero`, `net_flux_eq_boundary_flux`, `net_qpGrad_flux_eq_boundary_flux`)." },
  ],
});
