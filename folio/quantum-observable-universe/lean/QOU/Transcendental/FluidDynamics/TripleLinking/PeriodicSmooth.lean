import QOU.Transcendental.FluidDynamics.TripleLinking.PathGroup
import Mathlib.Analysis.SpecialFunctions.SmoothTransition

/-!
# Periodic extension of a smooth path that is constant near its ends

`contDiff_fract`: if `g (u, x)` is smooth and equal to a constant for `u` near `0` and `1`, then `g (fract (s x), x)` is smooth.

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

/-- **The periodic extension is smooth.** -/
theorem contDiff_fract {n : WithTop ℕ∞} {g : ℝ × E → F} (hg : ContDiff ℝ n g) {s : E → ℝ} (hs : ContDiff ℝ n s) {c : F} {δ : ℝ} (hδ : 0 < δ) (hδ1 : δ < 1)
    (h0 : ∀ u ≤ δ, ∀ x, g (u, x) = c) (h1 : ∀ u, 1 - δ ≤ u → ∀ x, g (u, x) = c) : ContDiff ℝ n fun x => g (Int.fract (s x), x) := by
  refine contDiff_iff_contDiffAt.2 fun x => ?_
  rcases eventually_fract hs.continuous x hδ hδ1 with ⟨-, h⟩ | h
  · refine ContDiffAt.congr_of_eventuallyEq (f := fun y => g (s y - ⌊s x⌋, y)) ?_ (h.mono fun y hy => by simp only [hy])
    exact (hg.comp ((hs.sub contDiff_const).prodMk contDiff_id)).contDiffAt
  · refine ContDiffAt.congr_of_eventuallyEq (f := fun _ => c) contDiffAt_const (h.mono fun y hy => ?_)
    rcases hy with hy | hy
    · exact h0 _ hy _
    · exact h1 _ hy _

/-- A smooth step: `0` for `u ≤ 1/6` and `1` for `u ≥ 1/3`. -/
noncomputable def stepA (u : ℝ) : ℝ := smoothTransition (6 * u - 1)

/-- A smooth step: `0` for `u ≤ 2/3` and `1` for `u ≥ 5/6`. -/
noncomputable def stepB (u : ℝ) : ℝ := smoothTransition (6 * u - 4)

lemma contDiff_stepA {n : ℕ∞} : ContDiff ℝ n stepA := smoothTransition.contDiff.comp ((contDiff_const.mul contDiff_id).sub contDiff_const)

lemma contDiff_stepB {n : ℕ∞} : ContDiff ℝ n stepB := smoothTransition.contDiff.comp ((contDiff_const.mul contDiff_id).sub contDiff_const)

lemma stepA_zero {u : ℝ} (h : u ≤ 1 / 6) : stepA u = 0 := smoothTransition.zero_of_nonpos (by linarith)

lemma stepA_one {u : ℝ} (h : 1 / 3 ≤ u) : stepA u = 1 := smoothTransition.one_of_one_le (by linarith)

lemma stepB_zero {u : ℝ} (h : u ≤ 2 / 3) : stepB u = 0 := smoothTransition.zero_of_nonpos (by linarith)

lemma stepB_one {u : ℝ} (h : 5 / 6 ≤ u) : stepB u = 1 := smoothTransition.one_of_one_le (by linarith)

end QOU.TripleLinking
