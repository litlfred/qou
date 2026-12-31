import { conjecture } from "../../schema/builders";

/**
 * Conjecture: confinement forces the NF support of a compound braid
 * to lie in the sub-lattice of NH_n indexed by the LP/SDP active
 * partitions, with the shift deviation bounded by the LP duality gap.
 *
 * Setup.
 *   For β = β₁ ⋆ I ⋆ β₂ ∈ B_n (I a basis "interface" braid), the
 *   operator-selection LP from prop:operator-selection-lp returns
 *   dual variables y_λ* ≥ 0 over Wedderburn channels {V_λ : λ ⊢ n}.
 *   Define the active set A := {λ : y_λ* > 0}.
 *
 * Confinement hypothesis. |A| < dim H_n(q) = n!.
 *
 * Conjecture (this block).
 *   Confinement forces the Wedderburn maximizer of shift_NF(β) to lie in A.
 *   (A former part (b), |Δ| ≤ LP duality gap, was removed as refuted by its
 *   own witness: the gap is 0 and Δ = 2, 2, 2, 3 in four of the six cases.)
 *
 * Empirical evidence — witness.
 *   Across 6 test compounds at n ∈ {3, 4} the witness records:
 *     - confinement holds (|A|/n! ∈ {2/6, 4/24});
 *     - maximizer-in-active 6/6;
 *     - LP duality gap = 0 in all cases;
 *     - Δ = ℓ(β₁) + ℓ(β₂) in all six (reported, not part of the conjecture).
 *
 * Status.
 *   conjecture (no Lean proof attempted; the witness compares
 *   predicted vs observed NF support across a small bench).
 *
 * @see prop:operator-selection-lp — provides the LP/SDP framework
 * @see prop:alpha-shift-torus-knot — establishes α_shift(I) for torus interfaces
 * @see computations/lp_confinement_nf_forcing.py — the probe
 * @see computations/nh_basis_shift.py — baseline shift_NF table
 * @see docs/audits/2026-05-04-nh-knots-confinement-shift.md — full audit
 */
export default conjecture({
  authorNotes: [
    { kind: "status", date: "2026-12-31", body: "Part 2 removed by owner card 2026-12-31, option \"A Drop part 2 (Recommended)\": the shift bound |Δ| ≤ duality_gap is refuted by its own witness (gap 0 in all six cases, Δ = 0, 2, 2, 0, 2, 3). The producer's old test compared |Δ| with max(gap bound, ℓ(β₁)+ℓ(β₂)) and so always passed; fixed and the witness regenerated. The sentence \"The test outputs conform strictly to the continuous strong-duality theorem predictions\" was removed. Computation status set from verified to experimental: six cases probe a conjecture. Part 1 stays a conjecture." },
    { kind: "note", date: "2026-12-07", body: "Tracking: bean qou-cj05 holds the open work on this conjecture (result-completeness case (b), issue #13032)." },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "**§7c base-ring note.** The Lean class " +
        "`ConfinementNfStructureForcing` carries `shiftNF`, `alphaShift`, " +
        "`delta` and `dualityGap`, all `ℝ`. The conjecture's second half is a " +
        "**duality-bounded** claim — the structural NF shift decomposes as " +
        "`shift_NF(β) = α_shift(I) + Δ(β₁,β₂;A)` with the deviation bounded " +
        "by the LP/SDP duality gap — so the content is an inequality between " +
        "magnitudes, which has no generic-`CommRing` form. `dualityGap` is " +
        "moreover a solver-reported numerical quantity. `ℝ` is load-bearing.",
    },
  ],
  label: "conj:confinement-nf-structure-forcing",
  title:
    "Confinement → NF-structure forcing: the Wedderburn maximizer lies in the active set",
  lean: { ref: "qou:QOU.BraidKnot.ConfinementNfStructureForcing", validation: "stub" },
  uses: ["prop:alpha-shift-torus-knot"],
  computation: {
    engine: "scipy",
    script: "computations/lp_confinement_nf_forcing.py",
    witness: [
      "computations/lp-confinement-nf-forcing.witness.json",
      "computations/nh-basis-shift.witness.json",
    ],
    status: "experimental",
    requires: ["scipy", "sympy", "numpy", "mpmath"],
  },
  // No Lean stub: this is a conjecture (AGENTS.md §3b).
  tags: [
    "tier:S",
    "conjecture",
    "confinement",
    "nh-basis",
    "lp-duality",
    "shift-exponent",
    "operator-selection",
    "wedderburn-channels",
  ],
});
