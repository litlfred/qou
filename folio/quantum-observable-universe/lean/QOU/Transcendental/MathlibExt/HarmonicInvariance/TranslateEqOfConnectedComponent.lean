import MathlibExt.LieCohomology.UnitaryFormCount.Invariance
import QOU.Transcendental.MathlibExt.HarmonicInvariance.ExpUnitMemConnectedComponent

/-!
# Forms that are invariant under the identity component, step 3 of 4: `translate_eq_of_connectedComponent`

The overview is in `QOU.Transcendental.MathlibExt.HarmonicInvariance`.

Archimedean step: T3 `HermitianSquares.translate_eq_of_connectedComponent`
-/

namespace MathlibExt.HermitianSquares

open Set SmoothForms SmoothVectors LieCohomology
open scoped Topology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A] {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

variable [FiniteDimensional ℝ A] {ι : Type} [Fintype ι] {𝕜 : ι → Type*} [∀ i, RCLike (𝕜 i)]
  {V : ι → Type} [∀ i, NormedAddCommGroup (V i)] [∀ i, InnerProductSpace (𝕜 i) (V i)]
  [∀ i, FiniteDimensional (𝕜 i) (V i)] [∀ i, Module ℝ (V i)] [∀ i, IsScalarTower ℝ (𝕜 i) (V i)]

omit [FiniteDimensional ℝ A] in
/-- **The components of a form that is invariant under the identity component are constant.** -/
theorem translate_eq_of_connectedComponent (e : A ≃⋆ₐ[ℝ] ∀ i, Module.End (𝕜 i) (V i))
    (hn : ∀ i, if Module.finrank ℝ (𝕜 i) = 1 then 2 * n < Module.finrank (𝕜 i) (V i)
      else n ≤ Module.finrank (𝕜 i) (V i)) (hc : IsPreconnected (cone A : Set (Herm A)))
    {τ : smoothForms F (cone A) n} (h : ∀ g ∈ connectedComponent (1 : Aˣ), ∀ (k : Aˣ) v,
      translate τ.1 v (g * k) = translate τ.1 v k) (g : Aˣ) (v : Fin n → Herm A) :
    translate τ.1 v (g : A) = translate τ.1 v 1 := by
  have h₀ (g) (hg : g ∈ connectedComponent (1 : Aˣ)) (v) :
      translate τ.1 v (g : A) = translate τ.1 v 1 := by
    have h₁ := h g hg 1 v
    rwa [Units.val_one, mul_one] at h₁
  let c : Herm A [⋀^Fin n]→L[ℝ] F := (τ.1 (sandwich 1 (star 1) 1)).compContinuousLinearMap
    (sandwich (1 : A) (star (1 : A)))
  have hc₁ (v) : c v = translate τ.1 v 1 := rfl
  have hder (d) (hd : d ∈ commDer ℝ A) : sumUpdate d c.toAlternatingMap = 0 := by
    obtain ⟨x, hx, hd⟩ := hd
    refine AlternatingMap.ext fun v => ?_
    rw [sumUpdate_apply]
    refine (Finset.sum_congr rfl fun i _ => ?_).trans
      (sum_update_commutator_of_expUnit (α := c) hx v fun t => ?_)
    · refine congrArg (fun z => c (Function.update v i z)) ?_
      exact (proj_coe (d (v i))).symm.trans (congrArg _ (hd _))
    · rw [hc₁, hc₁, ← h₀ _ (expUnit_mem_connectedComponent x t) v,
        ← translate_mul_unitary _ _ _ (expUnit_mul_star hx t), one_mul]
  have hinv := (mem_invAlt_places
    (fun i => (ArchimedeanPlace.starBasis (stdOrthonormalBasis (𝕜 i) (V i))).2)
    (fun i => ArchimedeanPlace.isPlace_re (𝕜 i)) e
    (fun j hj _ => isUnit_iff_ne_zero.mpr (Nat.cast_ne_zero.mpr hj.pos.ne'))
    (fun i => by rw [Fintype.card_fin]; exact hn i) (fun i => ArchimedeanPlace.toComplex (𝕜 i))
    Complex.reLm Complex.one_re hder).2
  have hu (k : Aˣ) (hk : (k : A) * star (k : A) = 1) (v : Fin n → Herm A) :
      translate τ.1 (fun j => sandwich (k : A) (star (k : A)) (v j)) 1 = translate τ.1 v 1 :=
    DFunLike.congr_fun (hinv (sandwich (k : A) (star (k : A))).toLinearMap
      ⟨k, by rw [← left_inv_eq_right_inv k.inv_mul hk, Units.inv_mul], hk, coe_sandwich (k : A)⟩) v
  let G : Subgroup Aˣ := Subgroup.connectedComponentOfOne Aˣ
  have : G.Normal := ⟨fun k hk g => by
    have h₁ : Continuous fun k : Aˣ => g * k * g⁻¹ := by fun_prop
    have h₂ := h₁.mapsTo_connectedComponent 1 hk
    rwa [mul_one, mul_inv_cancel] at h₂⟩
  have : LocallyConnectedSpace Aˣ := (Units.isOpenEmbedding_val (R := A)).locallyConnectedSpace
  have hGo : IsOpen (G : Set Aˣ) := isOpen_connectedComponent
  obtain ⟨p, hp, hpg⟩ := exists_square_eq hGo hc (x := square g) ⟨g, sandwich_one (g : A)⟩
  have hk : ((p⁻¹ * g : Aˣ) : A) * star ((p⁻¹ * g : Aˣ) : A) = 1 := by
    have h₁ : square (p⁻¹ * g) = 1 := by
      rw [square_mul, ← hpg]
      exact sandwich_inv_sandwich p 1
    exact (sandwich_one _).symm.trans (congrArg Subtype.val h₁)
  have h₂ := translate_mul_unitary τ.1 v (p : A) hk
  rw [← Units.val_mul, mul_inv_cancel_left] at h₂
  rw [h₂, h₀ p hp, hu _ hk]

end MathlibExt.HermitianSquares
