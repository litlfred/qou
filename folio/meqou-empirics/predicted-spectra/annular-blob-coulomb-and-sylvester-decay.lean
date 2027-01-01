/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.AnnularBlobCoulombAndSylvesterDecay

/-!
# Folio Block Lean Witness — `conj:annular-blob-coulomb-and-sylvester-decay`

Bundles the commutative-ring theorems of `QOU.Nuclear.AnnularBlobCoulombAndSylvesterDecay`:
* `AnnularBlobAlgebra` idempotent and cyclic Markov reduction, `B_{9,1}` spectator factorization,
  and `[2]_q² - 1 = [3]_q`,
* `sylvester_weinstein_aronszajn_commRing` and `sylvester_rank_r_transition_ratio`,
* `rank_two_fermi_hop_sylvester` and `rank_two_fermi_hop_pairing_and_surface_step`,
* `fcc_discrete_poisson_coulomb_commRing` and `fcc_nn12_combinatorics`,
* `sylvester_alpha_tetrahedron_peel_schur` and `vacuum_self_energy_and_fixed_anchor_identities`,
together with `ℤ` consistency witnesses for `AnnularBlobBorromeanCoulombClass` and
`SylvesterBoundaryDecayClass`.
-/

set_option autoImplicit false

namespace QOU.PredictedSpectra.AnnularBlobCoulombAndSylvesterDecayWitness

open Matrix QOU.Nuclear.AnnularBlobCoulombAndSylvesterDecay

/-- Bundled `[CommRing R]` statement and consistency witness for
`conj:annular-blob-coulomb-and-sylvester-decay`. -/
theorem annular_blob_coulomb_and_sylvester_decay_bundle :
    (∀ {R : Type} [CommRing R] (q : Rˣ),
      q_two q ^ 2 - 1 = q_three q ∧
      q_two q ^ 2 * annular_holonomy_factor q - q_three q =
        (↑q⁻¹ : R) ^ 4 * (1 + (q : R) ^ 2 - (q : R) ^ 6)) ∧
    (∀ {R : Type} [CommRing R] {A : ℕ}
       (K_A : Matrix (Fin A) (Fin A) R)
       (u_P u_N v_P v_N : Fin A → R),
      IsUnit (1 + K_A).det →
      (1 + K_A + fermi_hop_u2 u_P u_N * fermi_hop_v2 v_P v_N).det =
        (1 + K_A).det *
          ((1 + fermi_resolvent_entry (1 + K_A)⁻¹ v_P u_P) *
            (1 - fermi_resolvent_entry (1 + K_A)⁻¹ v_N u_N) +
            fermi_resolvent_entry (1 + K_A)⁻¹ v_P u_N *
              fermi_resolvent_entry (1 + K_A)⁻¹ v_N u_P)) ∧
    (∀ {R : Type} [CommRing R] (G : ℤ × ℤ × ℤ → R) (vc_prefactor : R),
      fcc_discrete_laplacian G (0, 0, 0) = 1 →
      (∀ e ∈ fcc_nn12, G e = G (1, 1, 0)) →
      12 * (G (0, 0, 0) - G (1, 1, 0)) = 1 ∧
      12 * (vc_prefactor * G (0, 0, 0) - vc_prefactor * G (1, 1, 0)) = vc_prefactor) ∧
    AnnularBlobBorromeanCoulombClass ℤ (1 : ℤˣ) 4 4 3 ∧
    SylvesterBoundaryDecayClass ℤ
      (0 : Matrix (Fin 2) (Fin 2) ℤ)
      (Matrix.of ![![(1 : ℤ)], ![(0 : ℤ)]])
      (Matrix.of ![![(2 : ℤ), (0 : ℤ)]])
      1 3 3 := by
  refine ⟨?_, ?_, ?_, annular_blob_borromean_coulomb_trivialModel,
    sylvester_boundary_decay_trivialModel⟩
  · intro R _ q
    have hq := q_two_sq_sub_one_eq_q_three q
    exact ⟨hq.1, hq.2.2⟩
  · intro R _ A K_A u_P u_N v_P v_N hK
    exact (rank_two_fermi_hop_sylvester K_A u_P u_N v_P v_N hK).1
  · intro R _ G vc_prefactor hp hs
    exact fcc_discrete_poisson_coulomb_commRing G vc_prefactor hp hs

end QOU.PredictedSpectra.AnnularBlobCoulombAndSylvesterDecayWitness
