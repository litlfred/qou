import { proof } from "../../schema/builders";

export default proof({
  label: "prf:chiral-quark-b3-slots-and-jarlskog-cp",
  of: "thm:chiral-quark-b3-slots-and-jarlskog-cp",
  title:
    "Two-dimensional Specht hook power induction, $3 \\times 3$ Gaussian Hermitian commutator determinant expansion, and $R[\\zeta_5]$ cyclotomic residue arithmetic",
  uses: [
    "thm:chiral-quark-b3-slots-and-jarlskog-cp",
    "thm:garside-amphichirality-and-strong-cp-vanishing",
    "thm:bring-genus-adams-cabling-three-generations",
  ],
  lean: {
    ref: "qou:QOU.EightfoldWay.specht21_odd_winding_positivity_and_local_patch_monotonicity",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-17",
      body: "Machine-checked clause-by-clause in `QOU/EightfoldWay/ChiralQuarkB3SlotNoncommutativityAndJarlskogCp.lean`: Clause 1 via `specht21_hecke_quadratic_and_braid_garside`, `specht21_odd_winding_powers_and_commutator`, `specht21_odd_winding_positivity_and_local_patch_monotonicity`, `specht21_odd_winding_det_strictly_increasing_357` (strict monotonicity in `q` on `{3, 5, 7}²`), and `distinct_b3_slots_break_shared_word_det_square_lock` (`M_u = ρ(σ₀)³ ⊕ c_u`, `M_d = ρ(σ₁⁻¹)² ⊕ c_d`, `q > 1`); Clause 2 via `real_ckm_and_real_symmetric_commutator_zero_jarlskog` and `hermitian_commutator_det_and_coboundary_rephasing_invariance`; Clause 3 via `bring_zeta5_ring_and_357_plaquette_nonzero_jarlskog` and `bring_pentagon_gauss_phase_nonzero_jarlskog`.",
    },
  ],
});
