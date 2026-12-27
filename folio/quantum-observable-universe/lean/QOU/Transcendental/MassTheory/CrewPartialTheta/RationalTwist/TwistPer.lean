import QOU.Transcendental.MassTheory.CrewPartialTheta.RationalTwist.TwistEven

/-!
# `twist_per`

A step of `RationalTwist`.

Archimedean step: T2 twist_per
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem twist_per {N : ℕ} (h : ∀ n, g (n + N) = g n) (r : ℚ) (n : ℤ) :
    twist g r (n + (N * r.den : ℕ)) = twist g r n := by
  have hp : Function.Periodic g (N : ℤ) := h
  have h1 : g (n + (N * r.den : ℕ)) = g n := by
    have := hp.int_mul r.den n
    push_cast; rw [mul_comm]; exact this
  rw [twist, twist, h1]
  congr 1
  have hd : (r.den : ℂ) ≠ 0 := by exact_mod_cast r.den_ne_zero
  have hr : (r : ℂ) = r.num / r.den := Rat.cast_def r
  rw [exp_eq_exp_iff_exists_int]
  refine ⟨(2 * n * N + N ^ 2 * r.den) * r.num, ?_⟩
  rw [hr]; push_cast; field_simp; ring

end MathlibExt.PartialTheta
