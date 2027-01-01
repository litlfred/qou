import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-crossing-stochastic-tick",
  title: "The Hecke crossing as one step of an exclusion process",
  lean: { ref: "qou:QOU.FluidDynamics.HeckeStochasticTick.hecke_crossing_stochastic_tick" },
  proofs: ["prf:hecke-crossing-stochastic-tick"],
  uses: ["meqou-annexes:rem:glossary-hecke-algebra"],
  tags: ["hecke-algebra", "exclusion-process", "stochastic-matrix", "braid-relation"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "lean.ref is hecke_crossing_stochastic_tick (bean qou-tcat), one theorem for all parts, for any linearly ordered set of states. New: exchangeStep_nonneg, inv_sq_mem_unit_interval, and bondT_ne_mul_self (T is not a square over an ordered ring), which replaces the exponential argument; nothing about continuous-time processes is needed in Lean." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). Lean, sorry-free: `HeckeStochasticTick` (`sigma1_braid_one`, `sigma1_braid_two`, `bondT_col_sums`, `bond_quadratic`, `bond_det`, `bond_det_neg`, `bgk_R2`, `gap_bgk_R2`, `gap_poisson_R1`, `gap_eq_zero_iff`, `gap_ne_zero`; for any ordered set of states `exchangeStep_quadratic`, `exchangeStep_braid`, `exchangeStep_add_swap`, `exchangeStep_comp_monotone`), `HeckeMultispeciesLift` (`tick3_quadratic`, `tick3_symmetrised`, `tick3_lump1`, `tick3_lump2`, `euler_jacobian_diag`)." },
  ],
});
