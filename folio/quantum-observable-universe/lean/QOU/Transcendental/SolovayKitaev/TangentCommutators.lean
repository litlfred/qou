import QOU.Transcendental.SolovayKitaev.TangentCommutators.ExistsCommutatorsOfSum

/-!
# Unitaries near the identity as products of commutators

A unitary `u` at distance `δ ^ 2` from the identity has a first-order part, half of `u - u*`, which
is skew and differs from `u - 1` by order `δ ^ 4`. Write it as a combination of brackets
`[P i, Q i]` with coefficients of order `δ ^ 2`, and split each coefficient as `δ` times order `δ`.
The subgroup contains elements with first-order parts `δ P i` and order `δ` times `Q i`, and the
product of their commutators has the right second-order part.

Archimedean step: T3 `exists_commutators_of_tangent`
-/

open scoped commutatorElement

namespace QOU.InformationTheory

variable {𝓡 : Type*} [NormedRing 𝓡] [NormedAlgebra ℝ 𝓡] [StarRing 𝓡] [CStarRing 𝓡]
  [StarModule ℝ 𝓡] [Nontrivial 𝓡]

/-- Suppose that every skew element is a combination, with bounded coordinates `x`, of the brackets of
tangent directions `P i`, `Q i` of `K`. Then a unitary at distance `δ ^ 2` from the identity is, up
to an error of order `δ ^ 3`, a product of commutators of elements of `K` at distance of order
`δ`. -/
theorem exists_commutators_of_tangent {K : Subgroup (unitary 𝓡)} {M : ℕ} (P Q : Fin M → 𝓡)
    (hP : ∀ i, P i ∈ tangentSpace K) (hQ : ∀ i, Q i ∈ tangentSpace K)
    (x : Fin M → 𝓡 → ℝ) {b : ℝ} (hb0 : 0 ≤ b) (hb : ∀ i X, |x i X| ≤ b * ‖X‖)
    (hx : ∀ X : 𝓡, star X = -X → X = ∑ i, x i X • (P i * Q i - Q i * P i)) :
    ∃ c : ℝ, ∀ δ : ℝ, 0 < δ → δ ≤ 1 → ∀ u : unitary 𝓡, ‖(u : 𝓡) - 1‖ ≤ δ ^ 2 →
      ∃ v w : Fin M → K, (∀ i, ‖((v i : unitary 𝓡) : 𝓡) - 1‖ ≤ c * δ) ∧
        (∀ i, ‖((w i : unitary 𝓡) : 𝓡) - 1‖ ≤ c * δ) ∧
        ‖(u : 𝓡) - (((List.ofFn fun i => ⁅v i, w i⁆).prod : K) : unitary 𝓡)‖ ≤ c * δ ^ 3 := by
  obtain ⟨c, hc⟩ := exists_commutators_of_sum P Q hP hQ (b := max b 1) (hb0.trans (le_max_left _ _))
  refine ⟨c, fun δ hδ hδ1 u hu => ?_⟩
  -- the skew part of `u - 1`
  set A : 𝓡 := (u : 𝓡) - 1 with hA
  set X : 𝓡 := (1 / 2 : ℝ) • (A - star A) with hX
  have hstarA : ‖star A‖ ≤ δ ^ 2 := by rw [norm_star]; exact hu
  have hskew : star X = -X := by rw [hX, star_smul, star_sub, star_star, star_trivial]; module
  have hXn : ‖X‖ ≤ δ ^ 2 := by
    rw [hX, norm_smul, Real.norm_of_nonneg (by norm_num)]
    have := norm_sub_le A (star A); linarith
  have hAX : ‖A - X‖ ≤ δ ^ 3 := by
    have h5 : A - X = (-(1 / 2) : ℝ) • (A * star A) := by
      have h6 : (u : 𝓡) * star (u : 𝓡) = 1 := Unitary.mul_star_self_of_mem u.2
      have h7 : A * star A = -(A + star A) := by
        rw [hA, star_sub, star_one, sub_mul, mul_sub, h6]; noncomm_ring
      rw [h7, hX]; module
    rw [h5, norm_smul]
    calc _ ≤ 1 / 2 * (δ ^ 2 * δ ^ 2) := by
          rw [norm_neg, Real.norm_of_nonneg (by norm_num)]
          have := norm_mul_le A (star A)
          have : ‖A‖ * ‖star A‖ ≤ δ ^ 2 * δ ^ 2 := by gcongr
          linarith
      _ ≤ δ ^ 3 := by
          have : δ ^ 4 ≤ δ ^ 3 := pow_le_pow_of_le_one hδ.le hδ1 (by norm_num)
          nlinarith [pow_pos hδ 4]
  refine hc δ hδ hδ1 u (fun i => x i X) (fun i => ?_) ?_
  · calc _ ≤ b * ‖X‖ := hb i X
      _ ≤ _ := by gcongr; exact le_max_left _ _
  · rw [← hx X hskew]
    exact hAX.trans (le_mul_of_one_le_left (by positivity) (le_max_right _ _))

end QOU.InformationTheory
