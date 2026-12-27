import QOU.Transcendental.MathlibExt.GaussLinking.CrossingCount
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# Gauss's linking integral of a small ellipse around a point of a curve: `exists_unique_angle`

One step towards `gaussInt_ellipse`; see `RingCrossing.lean`.

Archimedean step: T2 exists_unique_angle
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

lemma exists_unique_angle {x y : ℝ} (h : x ^ 2 + y ^ 2 = 1) (hy : y ≠ 0) :
    ∃ s ∈ Ioo (0 : ℝ) 1, cos (2 * π * s) = x ∧ sin (2 * π * s) = y ∧
      ∀ s' ∈ Icc (0 : ℝ) 1, cos (2 * π * s') = x → sin (2 * π * s') = y → s' = s := by
  have h2 := two_pi_pos
  obtain ⟨θ, h3, h4⟩ : ∃ θ : ℝ, cos θ = x ∧ sin θ = y := by
    refine ⟨Complex.arg ⟨x, y⟩, ?_, ?_⟩
    · have hn : ‖(⟨x, y⟩ : ℂ)‖ = 1 := by
        rw [Complex.norm_def, Complex.normSq_mk, ← pow_two, ← pow_two, h, sqrt_one]
      rw [Complex.cos_arg (fun e => hy (congrArg Complex.im e)), hn, div_one]
    · have hn : ‖(⟨x, y⟩ : ℂ)‖ = 1 := by
        rw [Complex.norm_def, Complex.normSq_mk, ← pow_two, ← pow_two, h, sqrt_one]
      rw [Complex.sin_arg, hn, div_one]
  let s := Int.fract (θ / (2 * π))
  have h5 : 2 * π * s = θ - ⌊θ / (2 * π)⌋ * (2 * π) := by
    change 2 * π * (θ / (2 * π) - ⌊θ / (2 * π)⌋) = _
    field_simp
  have h6 : cos (2 * π * s) = x := by rw [h5, cos_sub_int_mul_two_pi, h3]
  have h7 : sin (2 * π * s) = y := by rw [h5, sin_sub_int_mul_two_pi, h4]
  have h8 : s ≠ 0 := fun e => hy (by rw [← h7, e, mul_zero, sin_zero])
  have h9 : s ∈ Ioo (0 : ℝ) 1 :=
    ⟨lt_of_le_of_ne (Int.fract_nonneg _) h8.symm, Int.fract_lt_one _⟩
  refine ⟨s, h9, h6, h7, fun s' hs' h10 h11 => ?_⟩
  have h12 : cos (2 * π * s' - 2 * π * s) = 1 := by
    rw [cos_sub, h10, h11, h6, h7]; linear_combination h
  obtain ⟨n, hn⟩ := (cos_eq_one_iff _).1 h12
  have h13 : s' - s = n := by
    have : (s' - s - n) * (2 * π) = 0 := by linarith
    rcases mul_eq_zero.1 this with h | h
    · linarith
    · exact absurd h h2.ne'
  have h14 : |(n : ℝ)| < 1 := by
    rw [← h13, abs_lt]; constructor <;> linarith [hs'.1, hs'.2, h9.1, h9.2]
  have h15 : n = 0 := Int.abs_lt_one_iff.1 (by exact_mod_cast h14)
  rw [h15, Int.cast_zero] at h13
  linarith

end MathlibExt.KhesinClosed
