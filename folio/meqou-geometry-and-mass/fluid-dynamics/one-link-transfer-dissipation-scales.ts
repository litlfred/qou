import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:one-link-transfer-dissipation-scales",
  title: "Transfer against dissipation on one triad link: two scales",
  lean: { ref: "qou:QOU.FluidDynamics.QLegendreClassical.one_link_transfer_dissipation" },
  proofs: ["prf:one-link-transfer-dissipation-scales"],
  uses: ["prop:raising-coupling-range-near-one"],
  tags: ["triad", "dissipation-window", "viscosity", "model"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.FluidDynamics.QLegendreClassical.one_link_transfer_dissipation. Axioms propext, Classical.choice, Quot.sound at most. Issue #21134." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). The one-link rate is a model, not a term of def:q-navier-stokes. Lean, sorry-free: `q_ns_qlegendre_link_flux` (`linkRate`, `sq_le_of_linkRate_nonneg`, `lamz_pow_eq_lam`, `rhoz_pow_eq`, `rhoz_bounds`, `rhoz_infinitesimal_iff`, `rhoz_not_finite_iff`, `nuq_comparable`), `q_ns_qlegendre_scales` (`rho_crossover_bounds`, `rho_tail_bound`, `nu_lam_window_bounds`), `q_ns_qlegendre_dissipation_window` (`nu_lamz_le`, `nu_lamz_ge`, `dissipation_infinitesimal_of_shallow`, `deep_mode_of_dissipation`)." },
  ],
});
