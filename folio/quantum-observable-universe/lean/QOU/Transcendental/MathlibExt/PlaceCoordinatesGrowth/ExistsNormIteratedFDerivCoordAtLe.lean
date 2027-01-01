import QOU.Transcendental.MathlibExt.PlaceCoordinatesGrowth.NormIteratedFDerivConstMulLe

/-!
# The growth of the Gram–Schmidt coordinates near a translate, step 3 of 4: `exists_norm_iteratedFDeriv_coordAt_le`

The overview is in `QOU.Transcendental.MathlibExt.PlaceCoordinatesGrowth`.

Archimedean step: T3 `GramCoordinates.exists_norm_iteratedFDeriv_coordAt_le`
-/

namespace MathlibExt.GramCoordinates

open StarDot SmoothForms HermitianSquares
open scoped InnerProductSpace ContDiff Topology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [StarRing A]
  [StarModule ℝ A] [ContinuousStar A] {N : ℕ}

section Place

variable {𝕜 : Type*} [RCLike 𝕜] (π : A →+* Op 𝕜 N)

/-- The Gram–Schmidt coefficients of the inverse of a positive element at a place. -/
noncomputable def coordAt (k l : ℕ) (x : A) : 𝕜 := coord (stdVec 𝕜 N) (π (Ring.inverse x)) k l

/-- The squared Gram–Schmidt lengths of the inverse of a positive element at a place. -/
noncomputable def lenAt (k : ℕ) (x : A) : ℝ :=
  RCLike.re (len (stdVec 𝕜 N) (π (Ring.inverse x)) k)

variable (hπ : ∀ a, ‖π a‖ ≤ ‖a‖) (hs : ∀ a, π (star a) = star (π a))
include hπ hs

/-- **The derivatives of the Gram–Schmidt coefficients near a translate.** -/
theorem exists_norm_iteratedFDeriv_coordAt_le {k l : ℕ} (hk : k < N) (hl : l < N) :
    (∀ a : Aˣ, ContDiffAt ℝ ∞
      (fun x : Herm A => coordAt π k l (sandwich (a : A) (star (a : A)) x : Herm A)) 1) ∧
    ∀ (M : ℝ) (j : ℕ), ∃ C, 0 ≤ C ∧ ∀ a : Aˣ,
      (∀ m < N, ‖coordAt π m l (a * star (a : A))‖ ≤ M) → ‖iteratedFDeriv ℝ j
        (fun x : Herm A => coordAt π k l (sandwich (a : A) (star (a : A)) x : Herm A)) 1‖ ≤
          C * (‖(a : A)‖ * ‖(↑a⁻¹ : A)‖) := by
  have hc₁ : Ring.inverse ((1 : Herm A) : A) = 1 := by rw [coe_one, Ring.inverse_one]
  have hc : ContDiffAt ℝ ∞ (fun x : Herm A => Ring.inverse (x : A)) 1 := by
    have h₁ : ContDiffAt ℝ ∞ (fun y : A => Ring.inverse y) ((1 : Herm A) : A) := by
      rw [coe_one]
      exact contDiffAt_ringInverse ℝ (1 : Aˣ)
    exact h₁.comp (1 : Herm A) (selfAdjoint.submodule ℝ A).subtypeL.contDiff.contDiffAt
  let g (m : ℕ) (y : ℕ → ℕ → 𝕜) : 𝕜 := (gramRow y k k)⁻¹ * gramRow y k m
  have hg (m : ℕ) (hm : m < N) := exists_norm_iteratedFDeriv_gram_le π hπ
    hc hc₁ (g m)
    (((contDiffAt_gramRow_extend hk k).inv (by
      rw [gramRow_extend_one hk hk, if_pos rfl]
      exact one_ne_zero)).mul (contDiffAt_gramRow_extend hk m))
    fun y y' h => by simp only [g, gramRow_congr h hk hk, gramRow_congr h hk hm]
  choose! hg₁ C hC hg₂ using hg
  choose u α hα h using exists_coord_mul (N := N) π hπ hs
  have hev (a : Aˣ) : (fun x : Herm A => coordAt π k l (sandwich (a : A) (star (a : A)) x : Herm A))
      =ᶠ[𝓝 1] fun x => ∑ m ∈ Finset.range (l + 1), α a k m l *
        g m (gram (u a).1 (π (Ring.inverse (x : A)))) := by
    filter_upwards [(cone A).isOpen.mem_nhds one_mem_squares] with x ⟨c, hc⟩
    rw [coe_sandwich, hc]
    exact (h a c k hk).2 l hl
  have hm {m : ℕ} (hm : m ∈ Finset.range (l + 1)) : m < N :=
    (Finset.mem_range_succ_iff.1 hm).trans_lt hl
  have hd (a : Aˣ) (m : ℕ) (hm' : m ∈ Finset.range (l + 1)) : ContDiffAt ℝ ∞ (fun x : Herm A =>
      α a k m l * g m (gram (u a).1 (π (Ring.inverse (x : A))))) 1 :=
    contDiffAt_const.mul (hg₁ m (hm hm') (u a))
  refine ⟨fun a => (ContDiffAt.sum (hd a)).congr_of_eventuallyEq (hev a), fun M j => ?_⟩
  have hC₀ : 0 ≤ ∑ m ∈ Finset.range (l + 1), C m j :=
    Finset.sum_nonneg fun m hm' => hC m (hm hm') j
  refine ⟨|M| * ∑ m ∈ Finset.range (l + 1), C m j, by positivity, fun a ha => ?_⟩
  rw [((hev a).iteratedFDeriv ℝ j).eq_of_nhds]
  refine (norm_iteratedFDeriv_finset_sum_le _ (hd a) j).trans ?_
  rw [Finset.mul_sum, Finset.sum_mul]
  refine Finset.sum_le_sum fun m hm' => ?_
  refine (norm_iteratedFDeriv_const_mul_le _ (hg₁ m (hm hm') (u a)) j).trans ?_
  have h₁ : ‖α a k m l‖ ≤ ‖(a : A)‖ * ‖(↑a⁻¹ : A)‖ * |M| :=
    (hα a k hk m (hm hm') l hl).trans (mul_le_mul_of_nonneg_left
      ((ha m (hm hm')).trans (le_abs_self M)) (by positivity))
  refine (mul_le_mul h₁ (hg₂ m (hm hm') j (u a)) (norm_nonneg _) (by positivity)).trans_eq ?_
  ring

end Place

end MathlibExt.GramCoordinates
