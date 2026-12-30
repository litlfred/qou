import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:forward-chain-cut-flux",
  title: "Energy flux across a cut in a chain of transfers",
  lean: { ref: "qou:QOU.FluidDynamics.ChainCutFlux.forward_chain_cut_flux" },
  proofs: ["prf:forward-chain-cut-flux"],
  uses: ["prop:one-link-transfer-dissipation-scales"],
  tags: ["energy-flux", "cascade", "model", "infinitesimal"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.FluidDynamics.ChainCutFlux.forward_chain_cut_flux. Axioms propext, Classical.choice, Quot.sound at most. Issue #21123." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). A model of pairwise forward transfers, not a term of def:q-navier-stokes. Lean, sorry-free: `q_ns_chain_cut_flux` (`cut_balance`, `transfer_conserves`, `deep_balance`, `cutFlux_nonneg`, `flux_ge_of_shallow_loss`, `flux_not_infinitesimal`, `flux_not_infinitesimal_window`)." },
  ],
});
