import { remark } from "../../schema/builders";

/**
 * Interpretive remark: the recomputed low-isotope mass table after
 * the q-Hecke character gap closure (PR #572).
 *
 * Three production paths to tr_M(K) agree to the 60-digit serialization
 * floor (~1e-49 relative) at the proton-anchored q_0 across
 * {proton, neutron, deuteron, tritium, helium-3} under the Borromean
 * intra-nucleon word and `pn_convention = "bring_color_weighted"`:
 *
 *   1. Hoefsmit + Wenzl bridge / Markov-peel arbiter (`atomic-tr-m-mpfr-50dps-proton.witness.json`)
 *   2. q-Hecke seminormal partition-sum (`tr-m-q-hecke-seminormal.witness.json`, 80 dps mpmath)
 *   3. Canonical branching / Laurent-q pipeline (`low-isotope-mass-table.witness.json`)
 *
 * Mass predictions via #564's ρ_K^LO ansatz are anchor-driven:
 * M(p) = m_p, M(n) = m_n by construction, and M(D) = m_p + m_n
 * (zero binding) for the leading-order ρ_K.  The non-zero rel err
 * on D, T, ³He, ⁴He is the actual nuclear binding energy that the
 * framework needs to predict beyond leading order — territory of
 * `rho_k_h3a_refinement.py` (#564 P3') and the per-block
 * binding-fraction Δ_λ closed form.
 */
export default remark({
  label: "rem:recomputed-low-isotope-mass-table",
  title:
    "Recomputed low-isotope mass table after the q-Hecke " +
    "character gap closure (proton, neutron, D, T, ³He)",
  interprets: "meqou-geometry-and-mass:prop:q-hecke-seminormal-character-closure",
  uses: [
    "meqou-geometry-and-mass:prop:q-hecke-seminormal-character-closure",
    "meqou-geometry-and-mass:prop:markov-trace-recursive-reducer",
  ],
  cites: [
    "wenzl1988",
    "hoefsmit1974",
    "codata2022",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/tr_m_q_hecke_seminormal.py",
    witness: [
      "computations/tr-m-q-hecke-seminormal.witness.json",
      "computations/atomic-tr-m-mpfr-50dps-proton.witness.json",
      "computations/atomic-tr-m-mpfr-50dps.witness.json",
      "computations/low-isotope-mass-table.witness.json",
      // LP / SDP duals supplying shadow-price structure for the
      // operator-selection step that picks per-Wedderburn-block
      // contributions to the binding-energy ansatz. Per AGENTS.md
      // (LP/SDP duals first-class infra) every operator-selection
      // compute must emit primal + dual; these three witnesses are
      // the dual companions to this mass-table block:
      "computations/rho-k-h3a-lp-dual.witness.json",
      "computations/rho-k-h3a-gg-trajectory.witness.json",
      "computations/binding-k-solver.witness.json",
      // Derived m_p witness consumed by low_isotope_mass_table.py
      // under the no-calibration rule (replaces the previous CODATA
      // hardcode of M_P_MEV).
      "computations/proton-mass-codata-50dps.witness.json",
    ],
    status: "verified",
    requires: ["numpy", "sympy"],
  },
  tags: [
    "mass-table",
    "low-isotopes",
    "binding-energy",
    "tr-m",
    "q-hecke-character",
    "machine-epsilon",
    "cross-validation",
    "lp-dual",
    "shadow-price",
    "operator-selection-lp",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "The closed form $18Z + 21N + 1$ formerly quoted here is superseded: prop:per-nucleon-shift-additive-linearity proves that, for the production word in convention D, the pole order at $u = 0$ is $12Z + 20N + 14$ for $Z, N \\geq 1$ (owner card 19:34:20Z 2026-12-15, \"Proposition, 12Z+20N+14\"). The text of this block was rewritten to the proved law on 2026-12-15 (owner card 20:21:00Z, \"Rewrite all three\"); the earlier wording is in fsh-guts under retired-text/pole-order-18-21-1." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): Witness: [`atomic-mass-via-rho-k.witness.json`](../../../computations/atomic-mass-via-rho-k.witness.json).\n\n" },
  ],
});
