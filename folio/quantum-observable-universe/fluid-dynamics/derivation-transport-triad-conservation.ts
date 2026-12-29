import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:derivation-transport-triad-conservation",
  title: "Transport by derivations gives energy-conserving triads, without a trace",
  lean: { ref: "qou:QOU.FluidDynamics.ModalTriad.derivation_transport_triad_conservation" },
  proofs: ["prf:derivation-transport-triad-conservation"],
  uses: ["prop:twisted-transport-energy-budget"],
  tags: ["triad", "energy-conservation", "galerkin", "derivation"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.FluidDynamics.ModalTriad.derivation_transport_triad_conservation. Axioms propext, Classical.choice, Quot.sound at most. Issue #21123." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). Lean, sorry-free: `q_ns_triad_core` (`FusionTriad`, `TriadCoeff`, `galerkin_energy_conservation`), `q_ns_triad_derivation` (commutative case, `ofTransportSkew`), `q_ns_triad_noncomm` (`transport_skew_nc`, `modalDnc_skew`, `advectionTriadNc`, `transfer_eq_advection_nc`, `parsevalNc`, `innerDer_div_free_of_kms`)." },
  ],
});
