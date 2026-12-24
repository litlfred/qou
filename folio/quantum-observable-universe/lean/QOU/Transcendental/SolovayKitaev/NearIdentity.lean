import Mathlib.Analysis.CStarAlgebra.Basic
import Mathlib.Algebra.Star.Unitary
import Mathlib.Algebra.Group.Commutator
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# A closed subgroup that is dense to third order is open

Correcting an approximation by an approximation of the remaining factor gives a sequence in the
subgroup that converges to the given unitary.

Archimedean step: T3 `mem_of_norm_sub_one_le`
-/

namespace QOU.InformationTheory

/-- A closed subgroup that approximates every unitary at distance `δ ^ 2` from the identity to order
`δ ^ 3` contains all unitaries in a neighbourhood of the identity. -/
theorem mem_of_norm_sub_one_le {𝓡 : Type*} [NormedRing 𝓡] [StarRing 𝓡] [CStarRing 𝓡]
    [Nontrivial 𝓡] {K : Subgroup (unitary 𝓡)} (hK : IsClosed (K : Set (unitary 𝓡))) {c : ℝ}
    (happ : ∀ δ : ℝ, 0 < δ → δ ≤ 1 → ∀ u : unitary 𝓡, ‖(u : 𝓡) - 1‖ ≤ δ ^ 2 →
      ∃ g ∈ K, ‖(u : 𝓡) - g‖ ≤ c * δ ^ 3) :
    ∃ r : ℝ, 0 < r ∧ ∀ u : unitary 𝓡, ‖(u : 𝓡) - 1‖ ≤ r → u ∈ K := by
  have hright : ∀ (a b g : unitary 𝓡), ‖((a * g : unitary 𝓡) : 𝓡) - (b * g : unitary 𝓡)‖ =
      ‖(a : 𝓡) - b‖ := fun a b g => by
    push_cast; rw [← sub_mul, CStarRing.norm_mul_coe_unitary]
  set c' : ℝ := max c 1 with hc'
  have h1 : 1 ≤ c' := le_max_right _ _
  set δ₀ : ℝ := 1 / (4 * c') with hδ₀
  have h0 : 0 < δ₀ := by positivity
  have h01 : δ₀ ≤ 1 := by rw [hδ₀, div_le_one (by positivity)]; linarith
  have hc4 : c' * δ₀ = 1 / 4 := by rw [hδ₀]; field_simp
  refine ⟨δ₀ ^ 2, by positivity, fun u hu => ?_⟩
  have step : ∀ n : ℕ, ∃ h ∈ K, ‖(u : 𝓡) - h‖ ≤ (δ₀ * (1 / 2) ^ n) ^ 2 := by
    intro n
    induction n with
    | zero => exact ⟨1, K.one_mem, by simpa using hu⟩
    | succ n ih =>
      obtain ⟨h, hh, hd⟩ := ih
      set δ : ℝ := δ₀ * (1 / 2) ^ n with hδ
      have hδ0 : 0 < δ := by positivity
      have hδδ : δ ≤ δ₀ := mul_le_of_le_one_right h0.le (pow_le_one₀ (by norm_num) (by norm_num))
      have h2 : ‖((u * h⁻¹ : unitary 𝓡) : 𝓡) - 1‖ ≤ δ ^ 2 := by
        have := hright u h h⁻¹
        rw [mul_inv_cancel] at this
        exact this.le.trans hd
      obtain ⟨g, hg, hgd⟩ := happ δ hδ0 (hδδ.trans h01) _ h2
      refine ⟨g * h, K.mul_mem hg hh, ?_⟩
      have h3 := hright (u * h⁻¹) g h
      rw [inv_mul_cancel_right] at h3
      rw [h3]
      calc _ ≤ c * δ ^ 3 := hgd
        _ ≤ c' * δ ^ 3 := by gcongr; exact le_max_left _ _
        _ = (c' * δ) * δ ^ 2 := by ring
        _ ≤ (c' * δ₀) * δ ^ 2 := by gcongr
        _ = _ := by rw [hc4, hδ]; ring
  rw [← SetLike.mem_coe, ← hK.closure_eq, Metric.mem_closure_iff]
  intro ε hε
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hε (by norm_num : (1 / 2 : ℝ) < 1)
  obtain ⟨h, hh, hd⟩ := step n
  refine ⟨h, hh, ?_⟩
  rw [Subtype.dist_eq, dist_eq_norm]
  have hp : (0 : ℝ) < (1 / 2) ^ n := by positivity
  have hp1 : ((1 : ℝ) / 2) ^ n ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  calc _ ≤ _ := hd
    _ ≤ (1 * (1 / 2) ^ n) ^ 2 := by gcongr
    _ ≤ (1 / 2) ^ n := by nlinarith
    _ < ε := hn

end QOU.InformationTheory
