import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:twisted-transport-energy-budget",
  title: "A twisted transport has a first-order energy defect; the balanced difference has none",
  lean: { ref: "qou:QOU.FluidDynamics.ModalTriad.twisted_transport_energy_budget" },
  proofs: ["prf:twisted-transport-energy-budget"],
  uses: ["meqou-foundations:prop:oq-su2-haar-functional"],
  cites: ["woronowicz1987-twisted-su2"],
  tags: ["energy-budget", "twisted-derivation", "q-difference", "quantum-su2"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.FluidDynamics.ModalTriad.twisted_transport_energy_budget. Axioms propext, Classical.choice, Quot.sound at most. Issue #21150." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). Lean, sorry-free: `q_ns_twisted_transport` (`twisted_energy_budget`, `qDiff_leibniz`, `qDiff_div_free`, `qDiff_energy_budget`, `qDiff_neg`, `qCen_energy_conserving`, `theta3D_energy`), `q_ns_cartan_transport_budget` (`haarState_cartan_div_free`, `haarState_cartan_transport_energy`, `haarState_cartan_transport_dissipates`)." },
  ],
});
