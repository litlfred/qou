import QOU.Transcendental.FluidDynamics.DSSSingularSet.Defs
import Mathlib.Tactic

/-!
# `DSSSingularSet`: `singularSet_subset_of_bound`

One step of `QOU.Transcendental.FluidDynamics.DSSSingularSet`; the overview is in that file.

Archimedean step: T3 singularSet_subset_of_bound
-/

namespace QOU.FluidDynamics.DSSSingularSet

open Filter Topology Set

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

omit [NormedSpace ℝ E] [NormedSpace ℝ F] in
/-- Under the scale-critical bound no point other than `(T, x₀)` is singular. No self-similarity
is needed. -/
theorem singularSet_subset_of_bound {u : ℝ → E → F} {T : ℝ} {x₀ : E}
    (h : ScaleCriticalBound u T x₀) : singularSet u T ⊆ {(T, x₀)} := by
  obtain ⟨C, hC⟩ := h
  rintro ⟨t₁, x₁⟩ ⟨ht₁, hs⟩
  by_contra hne
  apply hs
  simp only at ht₁
  set g : ℝ × E → ℝ := fun z => ‖z.2 - x₀‖ ^ 2 + (T - z.1) with hg
  have hcont : Continuous g := by fun_prop
  have hpos : 0 < g (t₁, x₁) := by
    rcases ht₁.lt_or_eq with h | h
    · have := sub_pos.2 h
      simp only [hg]; positivity
    · have hx : x₁ - x₀ ≠ 0 := fun hx => hne (by simp [h, sub_eq_zero.1 hx])
      have := norm_pos_iff.2 hx
      simp only [hg, h, sub_self, add_zero]; positivity
  set a := g (t₁, x₁) / 2
  have ha : 0 < a := half_pos hpos
  have hev : ∀ᶠ z in 𝓝 (t₁, x₁), a < g z :=
    hcont.continuousAt.eventually (lt_mem_nhds (half_lt_self hpos))
  refine ⟨C / a + 1, ?_⟩
  filter_upwards [mem_nhdsWithin_of_mem_nhds hev, self_mem_nhdsWithin] with z hz hzT
  have h1 := hC z.1 hzT (z.2 - x₀)
  rw [add_sub_cancel] at h1
  have h2 : a * ‖u z.1 z.2‖ ^ 2 ≤ C :=
    (mul_le_mul_of_nonneg_right (le_of_lt hz) (sq_nonneg _)).trans h1
  have h3 : ‖u z.1 z.2‖ ^ 2 ≤ C / a := by rw [le_div_iff₀ ha]; linarith
  nlinarith [sq_nonneg (‖u z.1 z.2‖ - 1), norm_nonneg (u z.1 z.2)]

end QOU.FluidDynamics.DSSSingularSet
