import QOU.Transcendental.MathlibExt.PlaceCoordinates.ExistsNormIteratedFDerivGramLe

/-!
# The derivatives of Gram–Schmidt coordinates

The Gram–Schmidt data of the operators `π(κ(y))` along an orthonormal family are smooth functions of
`y`, and their derivatives at a point where the operator is `1` are bounded uniformly in the family.
A translation by a unit changes the coordinates to those along another orthonormal family.

* `GramCoordinates.exists_norm_iteratedFDeriv_gram_le`: the uniform bounds.
* `GramCoordinates.exists_coord_mul`: the coordinates of a translate.

Archimedean step: T1 `GramCoordinates.exists_coord_mul`
-/

namespace MathlibExt.GramCoordinates

open StarDot SmoothForms
open scoped InnerProductSpace ContDiff Topology

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] {𝕜 : Type*} [RCLike 𝕜]
  {N : ℕ} (π : A →+* Op 𝕜 N) (hπ : ∀ a, ‖π a‖ ≤ ‖a‖)
include hπ

omit hπ [NormedAlgebra ℝ A] [CompleteSpace A] in
/-- **The Gram–Schmidt coordinates near a translate.**  The coordinates at `a c c* a*` are those at
`c c*` along an orthonormal family, multiplied by numbers that are at most `‖a‖ ‖a⁻¹‖` times the
coordinates at `a a*`. -/
theorem exists_coord_mul (hπ : ∀ a, ‖π a‖ ≤ ‖a‖) [StarRing A] (hs : ∀ a, π (star a) = star (π a))
    (a : Aˣ) : ∃ (u : Frames 𝕜 N) (α : ℕ → ℕ → ℕ → 𝕜),
      (∀ k < N, ∀ m < N, ∀ l < N, ‖α k m l‖ ≤ ‖(a : A)‖ * ‖(↑a⁻¹ : A)‖ *
        ‖coord (stdVec 𝕜 N) (π (Ring.inverse (a * star (a : A)))) m l‖) ∧
      ∀ c : Aˣ, ∀ k < N,
        RCLike.re (len (stdVec 𝕜 N) (π (Ring.inverse (a * (c * star (c : A)) * star (a : A)))) k) =
          RCLike.re (len (stdVec 𝕜 N) (π (Ring.inverse (a * star (a : A)))) k) *
            RCLike.re (len u.1 (π (Ring.inverse (c * star (c : A)))) k) ∧
        ∀ l < N, coord (stdVec 𝕜 N) (π (Ring.inverse (a * (c * star (c : A)) * star (a : A)))) k l =
          ∑ m ∈ Finset.range (l + 1), α k m l *
            coord u.1 (π (Ring.inverse (c * star (c : A)))) k m := by
  let P (c : Aˣ) : (Op 𝕜 N)ˣ := Units.map (π : A →* Op 𝕜 N) c⁻¹
  have hP (c : Aˣ) : π (Ring.inverse (c * star (c : A))) = normSq (P c) := by
    have h₁ : Ring.inverse (c * star (c : A)) = star (↑c⁻¹ : A) * ↑c⁻¹ := by
      have h₂ : (c * star (c : A)) = ↑(c * star c) := rfl
      rw [h₂, Ring.inverse_unit, mul_inv_rev, Units.val_mul, ← Units.coe_star_inv]
    rw [h₁, map_mul, hs]
    rfl
  have hac (c : Aˣ) : (a * (c * star (c : A)) * star (a : A)) = ↑(a * c) * star (↑(a * c) : A) := by
    rw [Units.val_mul, star_mul]
    simp only [mul_assoc]
  have hPm (c : Aˣ) : P (a * c) = P c * P a := by
    simp only [P, mul_inv_rev, map_mul]
  obtain ⟨u, b, hu, -, hb, h⟩ := exists_triangular (P a)
  have hPa : ‖(P a : Op 𝕜 N)‖ ≤ ‖(↑a⁻¹ : A)‖ := hπ _
  have hPa' : ‖(↑(P a)⁻¹ : Op 𝕜 N)‖ ≤ ‖(a : A)‖ := by
    have h₁ : (P a)⁻¹ = Units.map (π : A →* Op 𝕜 N) a := by simp only [P, map_inv, inv_inv]
    rw [h₁]
    exact hπ _
  refine ⟨⟨u, hu⟩, fun k m l => (b k k)⁻¹ * b m l, fun k hk m hm l hl => ?_, fun c k hk => ⟨?_, ?_⟩⟩
  · obtain ⟨-, h₁, -, -, h₂⟩ := hb m hm
    obtain ⟨-, -, h₃, -, -⟩ := hb k hk
    change ‖(b k k)⁻¹ * b m l‖ ≤ _
    rw [h₂, hP, ← mul_assoc, norm_mul, norm_mul]
    refine mul_le_mul_of_nonneg_right ?_ (norm_nonneg _)
    exact mul_le_mul (h₃.trans hPa') (h₁.trans hPa) (norm_nonneg _) (norm_nonneg _)
  · obtain ⟨-, -, -, h₁, -⟩ := hb k hk
    have h₂ : star (b k k) * b k k = ((‖b k k‖ ^ 2 : ℝ) : 𝕜) := by
      rw [RCLike.star_def, RCLike.conj_mul, RCLike.ofReal_pow]
    rw [hac, hP, hP, hP, hPm, (h (P c) k hk).1, ← h₁, h₂, RCLike.re_ofReal_mul, RCLike.ofReal_re]
  · intro l hl
    rw [hac, hP, hP, hPm, (h (P c) k hk).2 l hl]

end MathlibExt.GramCoordinates
