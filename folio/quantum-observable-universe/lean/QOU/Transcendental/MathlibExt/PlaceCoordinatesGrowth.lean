import QOU.Transcendental.MathlibExt.PlaceCoordinatesGrowth.ExistsNormIteratedFDerivCoordAtLe

/-!
# The growth of the Gram–Schmidt coordinates near a translate

The derivatives of the Gram–Schmidt coefficients and of the ratios of the Gram–Schmidt lengths at a
translate of the identity are bounded by the values there, up to the norm of the translation.

* `GramCoordinates.exists_norm_iteratedFDeriv_coordAt_le`: the coefficients.
* `GramCoordinates.exists_norm_iteratedFDeriv_ratio_le`: the ratios of the lengths.

Archimedean step: T1 `GramCoordinates.exists_norm_iteratedFDeriv_ratio_le`
-/

namespace MathlibExt.GramCoordinates

open StarDot SmoothForms HermitianSquares
open scoped InnerProductSpace ContDiff Topology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [StarRing A]
  [StarModule ℝ A] [ContinuousStar A] {N : ℕ}

/-- **The derivatives of the ratios of the Gram–Schmidt lengths near a translate.** -/
theorem exists_norm_iteratedFDeriv_ratio_le {𝕜 𝕜' : Type*} [RCLike 𝕜] [RCLike 𝕜']
    (π : A →+* Op 𝕜 N) (hπ : ∀ a, ‖π a‖ ≤ ‖a‖) (hs : ∀ a, π (star a) = star (π a))
    (π' : A →+* Op 𝕜' N) (hπ' : ∀ a, ‖π' a‖ ≤ ‖a‖) (hs' : ∀ a, π' (star a) = star (π' a))
    {k l : ℕ} (hk : k < N) (hl : l < N) :
    (∀ a : Aˣ, ContDiffAt ℝ ∞ (fun x : Herm A =>
      lenAt π k (sandwich (a : A) (star (a : A)) x : Herm A) /
        lenAt π' l (sandwich (a : A) (star (a : A)) x : Herm A)) 1) ∧
    ∀ j : ℕ, ∃ C, 0 ≤ C ∧ ∀ a : Aˣ, ‖iteratedFDeriv ℝ j (fun x : Herm A =>
      lenAt π k (sandwich (a : A) (star (a : A)) x : Herm A) /
        lenAt π' l (sandwich (a : A) (star (a : A)) x : Herm A)) 1‖ ≤
          C * |lenAt π k (a * star (a : A)) / lenAt π' l (a * star (a : A))| := by
  have hc₁ : Ring.inverse ((1 : Herm A) : A) = 1 := by rw [coe_one, Ring.inverse_one]
  have hc : ContDiffAt ℝ ∞ (fun x : Herm A => Ring.inverse (x : A)) 1 := by
    have h₁ : ContDiffAt ℝ ∞ (fun y : A => Ring.inverse y) ((1 : Herm A) : A) := by
      have h := contDiffAt_ringInverse ℝ (n := ∞) (1 : Aˣ)
      rw [Units.val_one] at h
      rw [coe_one]
      exact h
    exact h₁.comp (1 : Herm A) (selfAdjoint.submodule ℝ A).subtypeL.contDiff.contDiffAt
  have h₁ := exists_norm_iteratedFDeriv_gram_le π hπ hc
    hc₁ (fun y => RCLike.re (gramRow y k k))
    ((RCLike.reCLM (K := 𝕜)).contDiff.contDiffAt.comp _ (contDiffAt_gramRow_extend hk k))
    fun y y' h => by simp only [gramRow_congr h hk hk]
  have h₂ := exists_norm_iteratedFDeriv_gram_le π' hπ' hc
    hc₁ (fun y => (RCLike.re (gramRow y l l))⁻¹)
    (((RCLike.reCLM (K := 𝕜')).contDiff.contDiffAt.comp _ (contDiffAt_gramRow_extend hl l)).inv (by
      change RCLike.re (gramRow _ l l) ≠ 0
      rw [gramRow_extend_one hl hl, if_pos rfl, RCLike.one_re]
      exact one_ne_zero))
    fun y y' h => by simp only [gramRow_congr h hl hl]
  obtain ⟨h₁, h₁'⟩ := h₁
  obtain ⟨h₂, h₂'⟩ := h₂
  choose u α _ h using exists_coord_mul (N := N) π hπ hs
  choose u' α' _ h' using exists_coord_mul (N := N) π' hπ' hs'
  let ψ (a : Aˣ) (x : Herm A) : ℝ := RCLike.re (gramRow (gram (u a).1 (π (Ring.inverse (x : A)))) k
      k) •
    (RCLike.re (gramRow (gram (u' a).1 (π' (Ring.inverse (x : A)))) l l))⁻¹
  have hψ (a : Aˣ) : ContDiffAt ℝ ∞ (ψ a) 1 := (h₁ (u a)).smul (h₂ (u' a))
  have hev (a : Aˣ) : (fun x : Herm A => lenAt π k (sandwich (a : A) (star (a : A)) x : Herm A) /
      lenAt π' l (sandwich (a : A) (star (a : A)) x : Herm A)) =ᶠ[𝓝 1] fun x =>
        lenAt π k (a * star (a : A)) / lenAt π' l (a * star (a : A)) * ψ a x := by
    filter_upwards [(cone A).isOpen.mem_nhds one_mem_squares] with x ⟨c, hc⟩
    simp only [ψ]
    rw [coe_sandwich, hc, lenAt, lenAt, (h a c k hk).1, (h' a c l hl).1, mul_div_mul_comm,
      smul_eq_mul, ← div_eq_mul_inv]
    rfl
  refine ⟨fun a => (contDiffAt_const.mul (hψ a)).congr_of_eventuallyEq (hev a), fun j => ?_⟩
  obtain ⟨C, hC, h₃⟩ := exists_norm_iteratedFDeriv_smul_le (X := Aˣ) (H := fun _ => (1 : ℝ))
    (fun _ => le_rfl) (fun a => h₁ (u a)) (fun a => h₂ (u' a))
    (fun j => (h₁' j).imp fun _ h => ⟨h.1, fun a => by simpa using h.2 (u a)⟩)
    (fun j => (h₂' j).imp fun _ h => ⟨h.1, fun a => by simpa using h.2 (u' a)⟩) j
  refine ⟨C, hC, fun a => ?_⟩
  rw [((hev a).iteratedFDeriv ℝ j).eq_of_nhds]
  refine (norm_iteratedFDeriv_const_mul_le (𝕜 := ℝ) _ (hψ a) j).trans ?_
  rw [Real.norm_eq_abs, mul_comm]
  refine mul_le_mul_of_nonneg_right ((h₃ a).trans_eq ?_) (abs_nonneg _)
  rw [one_pow, mul_one]

end MathlibExt.GramCoordinates
