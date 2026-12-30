import { proof } from "../../schema/builders";

export default proof({
  label: "prf:qns-shell-tail-collapse",
  title: "Proof of per-amplitude tail collapse in the discrete $q$-shell hierarchy",
  lean: { ref: "qou:QOU.FluidDynamics.PhysicalLayerLeray.shell_tail_collapse" },
  uses: ["prop:qns-shell-tail-collapse"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): QOU.FluidDynamics.PhysicalLayerLeray: rung_equilibrium_forced, trajectory_ladder_bounds, trajectory_tail_collapse, rung_equilibrium_two_source, two_source_ladder_collapse, trajectory_two_source_bounds, multi_source_ladder_uniform" },
  ],
});
