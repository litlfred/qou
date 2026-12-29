import QOU.Transcendental.MassTheory.CrewPartialTheta.NaturalBoundary.TendstoFirstTerm

/-!
# Resurgence of partial theta series: the natural boundary: `bc_ge_one`

A step of `NaturalBoundary`.

Archimedean step: T2 bc_ge_one
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open QOU.MassTheory.McSpiritRolenModularResurgence (IsAsymptoticAt isAsymptoticAt_of_large
  ray_asymptotic)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem bc_ge_one (n : ℕ) : 1 ≤ ‖bc (-3 / 2) n‖ := by
  have h : ∀ n : ℕ, (n.factorial : ℝ) ≤ ‖∏ i ∈ Finset.range n, ((i : ℂ) - ((-3 / 2 : ℝ) : ℂ))‖ :=
    fun n => by
      induction n with
      | zero => simp
      | succ n ih =>
        rw [Finset.prod_range_succ, norm_mul, Nat.factorial_succ, Nat.cast_mul, mul_comm]
        gcongr
        rw [← ofReal_natCast, ← ofReal_sub, Complex.norm_real]
        refine le_trans ?_ (le_abs_self _)
        push_cast; linarith
  rw [bc, norm_div, Complex.norm_natCast, one_le_div (by exact_mod_cast n.factorial_pos)]
  exact h n

end MathlibExt.PartialTheta
