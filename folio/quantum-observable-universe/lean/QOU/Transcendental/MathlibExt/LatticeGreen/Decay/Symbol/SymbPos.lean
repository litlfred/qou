import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt
import Mathlib.MeasureTheory.Measure.Haar.NormedSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol.IntegralGauss

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol`: `symb_pos`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)

theorem symb_pos [DecidableEq ι] {θ : ι → ℝ} (hθ : θ ∈ zone ι) (h : θ ≠ 0) : 0 < W.symb θ := by
  refine (W.symb_nonneg θ).lt_of_ne' fun h0 => h ?_
  rw [symb, Finset.sum_eq_zero_iff_of_nonneg
    fun y _ => mul_nonneg (W.nonneg y) (by linarith [cos_le_one (dot y θ)])] at h0
  have h1 := W.forall_of_support
    { carrier := {y | ∃ n : ℤ, n * (2 * π) = dot y θ}
      zero_mem' := ⟨0, by simp [dot]⟩
      add_mem' := fun {a b} ⟨m, hm⟩ ⟨n, hn⟩ => ⟨m + n, by
        rw [Int.cast_add, add_mul, hm, hn]
        simp only [dot, Pi.add_apply, Int.cast_add, add_mul, Finset.sum_add_distrib]⟩
      neg_mem' := fun {a} ⟨m, hm⟩ => ⟨-m, by rw [dot_neg, ← hm]; push_cast; ring⟩ }
    (fun y hy => (cos_eq_one_iff _).1 (by
      have := (mul_eq_zero.1 (h0 y hy)).resolve_left (W.w_pos hy).ne'
      linarith))
  funext i
  obtain ⟨n, hn⟩ := h1 (Pi.single i 1)
  rw [dot_single] at hn
  have h2 := hθ i trivial
  rw [← hn] at h2
  have h3 : |(n : ℝ)| < 1 := by
    rw [abs_lt]; constructor <;> nlinarith [h2.1, h2.2, pi_pos]
  have h4 : n = 0 := Int.abs_lt_one_iff.1 (by exact_mod_cast h3)
  rw [← hn, h4]; simp

end Walk

end LatticeWalk.Decay
