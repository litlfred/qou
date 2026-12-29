import QOU.Transcendental.SolovayKitaev.TangentComplex
import QOU.Transcendental.SolovayKitaev.TangentCommutators
import MathlibExt.ComplexSpan

/-!
# Brackets of tangent directions

A tangent direction in the complex span of brackets is a real combination of brackets of tangent
directions, and finitely many brackets with bounded coordinates are enough for all of them.

Archimedean step: T3 `exists_bracket_coordinates`
-/

namespace QOU.InformationTheory

open Complex

variable {𝓡 : Type*} [CStarAlgebra 𝓡] [Nontrivial 𝓡] [FiniteDimensional ℝ 𝓡] {K : Subgroup (unitary 𝓡)}

/-- The complex span of the brackets of the complex span of the tangent directions. -/
noncomputable def bspan (K : Subgroup (unitary 𝓡)) : Submodule ℂ 𝓡 :=
  Submodule.span ℂ {Z | ∃ X ∈ cspan K, ∃ Y ∈ cspan K, Z = X * Y - Y * X}

/-- Finitely many pairs of tangent directions, and bounded coordinates in their brackets. -/
theorem exists_bracket_coordinates (K : Subgroup (unitary 𝓡)) :
    ∃ (M : ℕ) (P Q : Fin M → 𝓡) (x : Fin M → 𝓡 → ℝ) (b : ℝ), 0 ≤ b ∧
      (∀ i, P i ∈ tangentSpace K) ∧ (∀ i, Q i ∈ tangentSpace K) ∧ (∀ i X, |x i X| ≤ b * ‖X‖) ∧
      ∀ X ∈ tangentSpace K, X ∈ bspan K → X = ∑ i, x i X • (P i * Q i - Q i * P i) := by
  obtain ⟨M, e, x, he, hx⟩ := Submodule.exists_coordinates
    {Z : 𝓡 | ∃ P ∈ tangentSpace K, ∃ Q ∈ tangentSpace K, Z = P * Q - Q * P}
  choose P hP Q hQ he using he
  let f : Fin M → 𝓡 →L[ℝ] ℝ := fun i => LinearMap.toContinuousLinearMap (x i)
  refine ⟨M, P, Q, fun i => x i, ∑ i, ‖f i‖, Finset.sum_nonneg fun _ _ => norm_nonneg _, hP, hQ,
    fun i X => ?_, fun X hX h => ?_⟩
  · calc |x i X| ≤ ‖f i‖ * ‖X‖ := (f i).le_opNorm X
      _ ≤ _ := by
        gcongr
        exact Finset.single_le_sum (f := fun i => ‖f i‖) (fun _ _ => norm_nonneg _) (Finset.mem_univ i)
  · conv_lhs => rw [hx X (Submodule.mem_span_lie_of_skew (fun _ => star_eq_neg_of_mem_tangentSpace)
      (star_eq_neg_of_mem_tangentSpace hX) h)]
    exact Finset.sum_congr rfl fun i _ => by rw [he i]

end QOU.InformationTheory
