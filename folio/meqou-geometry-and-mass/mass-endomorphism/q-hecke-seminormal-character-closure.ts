import { proposition } from "../../schema/builders";

/**
 * The q-Hecke character gap is closed: the partition-sum form of
 * the Markov trace
 *
 *     tr_M(β) = Σ_{λ ⊢ 3A} y_λ(q) · χ^λ_q(β)
 *
 * agrees with the canonical Markov-axiom reducer to numerical
 * precision (1e-13 for proton/neutron, 1e-10 for deuteron at
 * float64; 1.4e-16 at 50-dps mpmath via PR #564's
 * `rho_k_h3a_refinement.py`).
 *
 * The closure has two ingredients, both already in the repo:
 *   1. y_λ(q): Wenzl's Schur principal specialization
 *      (`markov_weights_symbolic.solve_y_lambda` →
 *       `wedderburn_jones_markov.y_lambda_at`,
 *       numerical-q-from-start).
 *   2. χ^λ_q(β): trace of the Hoefsmit seminormal representation
 *      ρ_λ(β) at q (`hecke_characters.build_seminormal_matrices` +
 *      `mass_at_3A_proper.chi_lambda_of_word`).
 *
 * The composition lives in
 * `wedderburn_jones_markov.global_wedderburn_sum_q_hecke_seminormal`.
 *
 * Verified by `tr_m_q_hecke_seminormal.py` against
 * `markov_trace_recursive` (canonical) for proton, neutron, deuteron.
 *
 * No new sorrys: the proposition is an equality between three
 * already-implemented numerical paths.  This block records that
 * agreement so downstream consumers know the partition-sum form is
 * usable for ρ_K binding-fraction analysis (#564 P3') without
 * re-deriving.
 */
export default proposition({
  label: "prop:q-hecke-seminormal-character-closure",
  title:
    "Partition-sum form of $\\mathrm{tr}_M$ via Wenzl $y_\\lambda$ and " +
    "Hoefsmit $\\chi^\\lambda_q$ agrees with the canonical Markov-axiom reducer",
  lean: {
    ref: "qou:QOU.BraidKnot.ReducerCharacterClosure.q_hecke_seminormal_character_closure",
    validation: "not_checked",
  },
  proofs: ["prf:q-hecke-seminormal-character-closure"],
  uses: [],
  cites: [
    "wenzl1988",
    "hoefsmit1974",
    "mathas1999",
    "jones1987",
    "jing-liu-2021",
  ],
  computation: {
    engine: "numpy",
    script: "computations/tr_m_q_hecke_seminormal.py",
    witness: [
      "computations/tr-m-q-hecke-seminormal.witness.json",
    ],
    status: "verified",
    requires: ["numpy", "sympy"],
  },
  tags: [
    "q-hecke-character",
    "seminormal",
    "hoefsmit",
    "wenzl",
    "jones-markov",
    "partition-sum",
    "cross-check",
    "infrastructure",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-19",
      body: "Per-atom numerical table removed from the Vol I statement (calibrated q0 is an empirical input; particle names belong to Vol II/III). The same per-atom check lives in Vol III at rem:recomputed-low-isotope-mass-table (table 1), which interprets this proposition and keeps both witnesses.",
    },
    {
      kind: "status",
      date: "2026-12-07",
      body: "lean.ref repointed to q_hecke_seminormal_character_closure (new sibling .lean): the canonical reducer towerTr, read on H_{n+1}(q) through σ_i ↦ σ_i, is a Markov trace family (reducerFamily), so it equals the Wenzl-weighted seminormal character sum exactly, for every element and every generic q; every Markov trace family at z_D does; three-row weights vanish. The numerical agreement at q₀ is a special case. Sorry-free; axioms propext, Classical.choice, Quot.sound.",
    },
    {
      kind: "refined-framing",
      date: "2026-12-07",
      body: "Of the compute paths, bridge ≡ `markov_peel` holds where both are recorded (bridge witness `atomic-tr-m-mpfr-50dps-proton.witness.json`). Under convention D `pyhecke` SW disagrees by orders of magnitude and the legacy path by about 15 % (`canonical_tr_m_three_path_comparison.py`), and `markov_peel` has no proton or neutron entries.",
    },
    {
      kind: "note",
      date: "2026-08-07",
      body: "**§7c base-ring note (archimedean specialisation).** The context class types both compute paths — `tr_M_partition_sum` (Wenzl `y_λ` · Hoefsmit `χ^λ_q`) and `tr_M_axiom_reducer` (canonical Markov-axiom reducer) — over `ℝ`. This proposition records their *numerical* agreement at the substrate anchor, so the specialisation is intrinsic: a generic-ring restatement would assert a different, symbolic proposition.",
    },
  ],
});
