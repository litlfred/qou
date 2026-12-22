import QOU.Transcendental.Nuclear.EigenphaseQuantization.NotBraidEigenphaseOfTwoCosMemIoo
import QOU.Transcendental.Nuclear.EigenphaseQuantization

/-!
# `EigenphaseQuantization`, step 5 of 6: `phase_quantized`

Split from `QOU.Transcendental.Nuclear.EigenphaseQuantization` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 phase_quantized
-/

set_option autoImplicit false

namespace QOU.QBeta.EigenphaseQuantization

open Real

/-- **The five-element phase set.** On `[0, π]`, the five quantised cosine
values pin `α` to exactly `{0, π/3, π/2, 2π/3, π}`.

`Real.injOn_cos` is what makes this an equality rather than a containment. -/
theorem phase_quantized {α : ℝ} (hmem : α ∈ Set.Icc 0 π)
    (h : Real.cos α = -1 ∨ Real.cos α = -1/2 ∨ Real.cos α = 0
      ∨ Real.cos α = 1/2 ∨ Real.cos α = 1) :
    α = 0 ∨ α = π/3 ∨ α = π/2 ∨ α = 2*π/3 ∨ α = π := by
  have hpi := Real.pi_pos
  have h0 : (0:ℝ) ∈ Set.Icc 0 π := ⟨le_refl _, le_of_lt hpi⟩
  have h3 : π/3 ∈ Set.Icc 0 π := ⟨by linarith, by linarith⟩
  have h2 : π/2 ∈ Set.Icc 0 π := ⟨by linarith, by linarith⟩
  have h23 : 2*π/3 ∈ Set.Icc 0 π := ⟨by linarith, by linarith⟩
  have hp : π ∈ Set.Icc 0 π := ⟨le_of_lt hpi, le_refl _⟩
  have hcos23 : Real.cos (2*π/3) = -(1/2) := by
    have e : (2 * π / 3) = π - π / 3 := by ring
    rw [e, Real.cos_pi_sub, Real.cos_pi_div_three]
  rcases h with h | h | h | h | h
  · right; right; right; right
    exact Real.injOn_cos hmem hp (by rw [h, Real.cos_pi])
  · right; right; right; left
    exact Real.injOn_cos hmem h23 (by rw [h, hcos23]; ring)
  · right; right; left
    exact Real.injOn_cos hmem h2 (by rw [h, Real.cos_pi_div_two])
  · right; left
    exact Real.injOn_cos hmem h3 (by rw [h, Real.cos_pi_div_three])
  · left
    exact Real.injOn_cos hmem h0 (by rw [h, Real.cos_zero])

end QOU.QBeta.EigenphaseQuantization
