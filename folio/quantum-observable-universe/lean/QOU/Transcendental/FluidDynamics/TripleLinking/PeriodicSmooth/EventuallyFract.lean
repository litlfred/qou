import QOU.Transcendental.FluidDynamics.TripleLinking.PeriodicSmooth.Defs

/-!
# Periodic extension of a smooth path that is constant near its ends: `eventually_fract`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PeriodicSmooth`.

Archimedean step: T2 `eventually_fract`

-- Ref: standard; used for [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open Set Real Filter Topology

namespace QOU.TripleLinking

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

omit [NormedSpace ℝ E] in
/-- The fractional part near a point where it is positive, and near an integer. -/
lemma eventually_fract {s : E → ℝ} (hs : Continuous s) (x : E) {δ : ℝ} (hδ : 0 < δ) (hδ1 : δ < 1) :
    (0 < Int.fract (s x) ∧ ∀ᶠ y in 𝓝 x, Int.fract (s y) = s y - ⌊s x⌋) ∨ ∀ᶠ y in 𝓝 x, Int.fract (s y) ≤ δ ∨ 1 - δ ≤ Int.fract (s y) := by
  rcases (Int.fract_nonneg (s x)).eq_or_lt with h | h
  · right
    have e : s x = ⌊s x⌋ := by have := Int.fract_add_floor (s x); rw [← h, zero_add] at this; exact this.symm
    have ho : Ioo ((⌊s x⌋ : ℝ) - δ) (⌊s x⌋ + δ) ∈ 𝓝 (s x) := Ioo_mem_nhds (by linarith) (by linarith)
    filter_upwards [hs.continuousAt ho] with y hy
    rcases le_or_gt (⌊s x⌋ : ℝ) (s y) with h' | h'
    · left
      have : ⌊s y⌋ = ⌊s x⌋ := Int.floor_eq_iff.2 ⟨h', by linarith [hy.2]⟩
      rw [Int.fract, this]; linarith [hy.2]
    · right
      have : ⌊s y⌋ = ⌊s x⌋ - 1 := Int.floor_eq_iff.2 ⟨by push_cast; linarith [hy.1], by push_cast; linarith⟩
      rw [Int.fract, this]; push_cast; linarith [hy.1]
  · left
    refine ⟨h, ?_⟩
    have ho : Ioo (⌊s x⌋ : ℝ) (⌊s x⌋ + 1) ∈ 𝓝 (s x) := Ioo_mem_nhds (by have := Int.self_sub_floor (s x); linarith) (Int.lt_floor_add_one _)
    filter_upwards [hs.continuousAt ho] with y hy
    rw [Int.fract, Int.floor_eq_iff.2 ⟨hy.1.le, hy.2⟩]

end QOU.TripleLinking
