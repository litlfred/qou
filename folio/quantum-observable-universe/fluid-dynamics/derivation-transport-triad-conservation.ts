import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:derivation-transport-triad-conservation",
  title: "Transport by derivations gives energy-conserving triads, without a trace",
  lean: { ref: "qou:QOU.FluidDynamics.ModalTriad.transfer_eq_advection_nc" },
  proofs: ["prf:derivation-transport-triad-conservation"],
  uses: ["prop:twisted-transport-energy-budget"],
  tags: ["triad", "energy-conservation", "galerkin", "derivation"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). Lean, sorry-free: `q_ns_triad_core` (`FusionTriad`, `TriadCoeff`, `galerkin_energy_conservation`), `q_ns_triad_derivation` (commutative case, `ofTransportSkew`), `q_ns_triad_noncomm` (`transport_skew_nc`, `modalDnc_skew`, `advectionTriadNc`, `transfer_eq_advection_nc`, `parsevalNc`, `innerDer_div_free_of_kms`)." },
  ],
});
