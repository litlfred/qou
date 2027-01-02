import { proposition } from "../../schema/builders";

/**
 * Proposition (was conj:confinement-nf-structure-forcing): the closed-form
 * active set of the channel program, the automatic confinement bound, and
 * the sign channel as a pole-order maximiser in the active set for positive
 * braids. Sharpness: rem:confinement-nf-structure-forcing-counterexamples.
 */
export default proposition({
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Part 1 settled and the block restated as a proposition. Owner card tap 2027-01-02 22:05Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMHZ83tibsKM3FtoTq5bQKMu), verbatim option \"Yes, all ten, four PRs\". The channel program has a closed-form active set (channels below the largest trace), so the confinement hypothesis is automatic; for positive words the sign channel is a pole-order maximiser in the active set; the every-maximiser form and the general-braid form are false (rem:confinement-nf-structure-forcing-counterexamples). Lean: QOU.BraidKnot.ConfinementLocalisation. The pole bound for positive words is cited (Dipper-James Specht modules over Z[q^2]). Old text: fsh-guts retired-text/confinement-nf-structure-forcing-2027-01-02. Notes: /mnt/project-files/ten-stalled-conjectures-2027-01-02/verdicts.md section 10." },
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
  label: "prop:confinement-nf-structure-forcing",
  renamedFrom: ["conj:confinement-nf-structure-forcing"],
  proofs: ["prf:confinement-nf-structure-forcing"],
  title:
    "Confinement → NF-structure forcing: for a positive braid the sign channel is a pole-order maximiser in the active set",
  lean: { ref: "qou:QOU.BraidKnot.ConfinementLocalisation.sign_below_trivial", validation: "not_checked" },
  citedSteps: [{ cite: "dipper-james1986" }],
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
  tags: [
    "tier:S",
    "confinement",
    "nh-basis",
    "lp-duality",
    "shift-exponent",
    "operator-selection",
    "wedderburn-channels",
  ],
});
