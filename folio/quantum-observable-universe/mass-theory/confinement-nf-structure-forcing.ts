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
 *   Confinement forces:
 *     (a) the Wedderburn maximizer of shift_NF(β) lies in A;
 *     (b) shift_NF(β) = α_shift(I) + Δ(β₁, β₂; A) with
 *         |Δ| bounded by the LP duality gap.
 *
 * Status. conjecture; benchmark in rem:confinement-nf-structure-forcing-benchmark.
 *
 * @see prop:operator-selection-lp — provides the LP/SDP framework
 * @see prop:alpha-shift-torus-knot — establishes α_shift(I) for torus interfaces
 * @see computations/lp_confinement_nf_forcing.py — the probe
 * @see computations/nh_basis_shift.py — baseline shift_NF table
 * @see docs/audits/2026-05-04-nh-knots-confinement-shift.md — full audit
 */
export default conjecture({
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Tracking: bean qou-cj05 holds the open work on this conjecture (result-completeness case (b), issue #13032)." },
    { kind: "status", date: "2026-12-11", body: "Owner card 2026-12-11 (\"Apply all\"): the benchmark paragraph moved out of the statement into rem:confinement-nf-structure-forcing-benchmark. The Lean carrier `ConfinementNfStructureForcing` (a class of free real fields with the conjecture as its axioms, no instance) and its only consumer `WedderburnCatalanConfinementBridge` were retired to fsh-guts. Bean qou-cj05 tracks defining NF shift, active set and duality gap on real compound braids." },
  ],
  label: "conj:confinement-nf-structure-forcing",
  title:
    "Confinement → NF-structure forcing: $\\mathrm{shift}_{\\mathrm{NF}}(\\beta_1 \\star I \\star \\beta_2) = \\alpha_{\\mathrm{shift}}(I) + \\Delta$ with $|\\Delta|$ bounded by the LP duality gap",
  uses: ["prop:alpha-shift-torus-knot"],
  computation: {
    engine: "scipy",
    script: "computations/lp_confinement_nf_forcing.py",
    witness: [
      "computations/lp-confinement-nf-forcing.witness.json",
      "computations/nh-basis-shift.witness.json",
    ],
    status: "verified",
    requires: ["scipy", "sympy", "numpy", "mpmath"],
  },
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
