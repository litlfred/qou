import QOU.Transcendental.MassTheory.KZHolonomy.Holomorphic.DiscMaps
import QOU.Transcendental.MassTheory.KZHolonomy.Holomorphic.NonResonantOfNorm
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.CableMonodromy

/-!
# The cabling intertwiner is holomorphic in the coupling

`exists_cable_disc`: for small `r` there is one invertible element `C` of the disc algebra such that, for each `κ` with `|κ| ≤ r`, the value `C(κ)` has the
properties of `exists_conj_cable`: it carries the monodromy of the block sums to the crossings of blocks of strands, and the monodromy inside one block to
the generators inside that block, and it commutes with all that commutes with the residues.

Archimedean step: T3 `exists_cable_disc`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Metric General QOU.KZ.FuchsianFormal QOU.MathlibExt.Braid QOU.HeckeTemperleyLieb.CableBraid

variable {m k : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
  {ρ : Equiv.Perm (Fin (m + 1) × Fin (k + 1)) →* A}
  {Ω : Fin (m + 1) × Fin (k + 1) → Fin (m + 1) × Fin (k + 1) → A} {r : ℝ}

theorem norm_discLin (hr : 0 ≤ r) (X : A) : ‖discLin (A := A) r X‖ ≤ r * ‖X‖ :=
  (ContinuousMap.norm_le _ (by positivity)).2 fun κ => by
    change ‖(κ : ℂ) • X‖ ≤ _
    rw [norm_smul]
    exact mul_le_mul_of_nonneg_right (mem_closedBall_zero_iff.1 κ.2) (norm_nonneg _)

/-- The three properties of the cabling intertwiner `C` for the coupling `κ`. -/
structure IsCable [CompleteSpace A] (hΩ : PairFourT Ω) (hρ : Equivariant ρ Ω) (κ : ℂ) (C : Aˣ) : Prop where
  crossing : ∀ j : Fin m, kzBraidRepOf (m := len m k) (strands_fourT hΩ) κ (strands_equivariant hρ) (blockCrossing k j) =
    C * kzBraidRepOf (blockSum_fourT hΩ) κ (blockSum_equivariant hρ) (σ j) * C⁻¹
  inner : ∀ (a : Fin (m + 1)) (i : Fin k), kzBraidRepOf (m := len m k) (strands_fourT hΩ) κ (strands_equivariant hρ) (inBlock a i) =
    C * kzBraidRepOf (innerRes_fourT hΩ a) κ (innerRes_equivariant hρ a) (σ i) * C⁻¹
  comm : ∀ Y : A, (∀ x y, Commute Y (Ω x y)) → Commute Y (C : A)

/-- A continuous homomorphism that carries `Ω'` to `κ Ω` carries an intertwiner for the coupling `1` to one for the coupling `κ`. -/
theorem IsCable.map [CompleteSpace A] {B : Type*} [NormedRing B] [NormedAlgebra ℂ B] [CompleteSpace B] (f : B →ₐ[ℂ] A) (hf : Continuous f) {κ : ℂ}
    {ρ' : Equiv.Perm (Fin (m + 1) × Fin (k + 1)) →* B} {Ω' : Fin (m + 1) × Fin (k + 1) → Fin (m + 1) × Fin (k + 1) → B}
    {hΩ' : PairFourT Ω'} {hρ' : Equivariant ρ' Ω'} {C : Bˣ} (h : IsCable hΩ' hρ' 1 C) (hΩ : PairFourT Ω) (hρ : Equivariant ρ Ω)
    (h1 : ∀ a b, f (Ω' a b) = κ • Ω a b) (h2 : ∀ π, f (ρ' π) = ρ π) (hc : ∀ Y : A, ∃ Z : B, f Z = Y ∧ ((∀ a b, Commute Y (Ω a b)) → ∀ a b, Commute Z (Ω' a b))) :
    IsCable hΩ hρ κ (Units.map (f : B →* A) C) := by
  have hs := kz_map_smul (m := len m k) f hf κ (strands_fourT hΩ) (strands_equivariant hρ) (strands_fourT hΩ') (strands_equivariant hρ')
    (fun a b => h1 (finProdFinEquiv.symm a) (finProdFinEquiv.symm b)) (fun π => h2 (finProdFinEquiv.symm.permCongr π))
  refine ⟨fun j => Units.ext ?_, fun a i => Units.ext ?_, fun Y hY => ?_⟩
  · refine (hs _).symm.trans ((congrArg (fun u : Bˣ => f u.1) (h.crossing j)).trans ?_)
    simp only [Units.val_mul, map_mul]
    rw [kz_map_smul f hf κ (blockSum_fourT hΩ) (blockSum_equivariant hρ) (blockSum_fourT hΩ') (blockSum_equivariant hρ')
      (fun a b => by simp only [blockSum, map_sum, h1, Finset.smul_sum]) (fun _ => h2 _)]
    rfl
  · refine (hs _).symm.trans ((congrArg (fun u : Bˣ => f u.1) (h.inner a i)).trans ?_)
    simp only [Units.val_mul, map_mul]
    rw [kz_map_smul f hf κ (innerRes_fourT hΩ a) (innerRes_equivariant hρ a) (innerRes_fourT hΩ' a) (innerRes_equivariant hρ' a)
      (fun _ _ => h1 _ _) (fun _ => h2 _)]
    rfl
  · obtain ⟨Z, rfl, hZ⟩ := hc Y
    exact (h.comm Z (hZ hY)).map f

/-- **The cabling intertwiner is holomorphic in the coupling.** -/
theorem exists_cable_disc [CompleteSpace A] (hΩ : PairFourT Ω) (hρ : Equivariant ρ Ω) (hr : 0 ≤ r)
    (hD : 2 * (r * ‖clusterSum Prod.fst Ω‖) < 1) :
    ∃ C : (Disc A r)ˣ, ∀ κ : closedBall (0 : ℂ) r, IsCable hΩ hρ κ (Units.map (discEval (A := A) κ : Disc A r →* A) C) := by
  have hc : clusterSum Prod.fst (fun x y => discLin (A := A) r (Ω x y)) = discLin (A := A) r (clusterSum Prod.fst Ω) := by
    simp only [clusterSum, map_sum]
    exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by rw [apply_ite (discLin (A := A) r), map_zero]
  have hΩ' := pairFourT_disc (r := r) hΩ
  have hρ' := equivariant_disc (r := r) hρ
  obtain ⟨C, h1, h2, h3⟩ := exists_conj_cable hΩ' hρ' 1 (nonResonant_of_norm (by
    rw [one_smul, hc]; exact lt_of_le_of_lt (mul_le_mul_of_nonneg_left (norm_discLin hr _) zero_le_two) hD))
  exact ⟨C, fun κ => IsCable.map (discEval (A := A) κ) (continuous_discEval κ) (hΩ' := hΩ') (hρ' := hρ') ⟨h1, h2, h3⟩ hΩ hρ (fun _ _ => rfl) (fun _ => rfl)
    fun Y => ⟨discConst (A := A) r Y, rfl, fun hY x y => disc_ext fun z => by
      rw [map_mul, map_mul, discEval_lin, discEval_const]; exact ((hY x y).smul_right _).eq⟩⟩

end KZHolonomy.Cabling
