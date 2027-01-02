import QOU.Transcendental.MathlibExt.MurakamiYokota.Corrected.NormLogLimit

/-!
# The theorem of Murakami and Yokota, corrected for real parameters: `norm_neg_real`

A step of `Corrected`.

Archimedean step: T3 norm_neg_real
-/

set_option autoImplicit false

open Filter Topology MathlibExt.FigureEightGrowth
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_bar_symmetric habiroTerm)
open scoped ComplexConjugate

namespace MathlibExt.MurakamiYokota

/-- The norm of `J_N` does not change under `u ↦ -u`. -/
theorem norm_neg_real (u : ℝ) (N : ℕ) :
    ‖coloredJones41 (Complex.exp ((((-u : ℝ) : ℂ) + 2 * Real.pi * Complex.I) / N)) N‖ =
      ‖coloredJones41 (Complex.exp ((u + 2 * Real.pi * Complex.I) / N)) N‖ := by
  have h1 : ∀ q : ℂ, coloredJones41 (conj q) N = conj (coloredJones41 q N) := by
    intro q
    simp only [coloredJones41, habiroTerm, map_sum, map_prod, map_mul, map_sub, map_pow, map_one,
      Ring.inverse_eq_inv', map_inv₀]
  have h2 : Complex.exp ((((-u : ℝ) : ℂ) + 2 * Real.pi * Complex.I) / N) =
      Ring.inverse (conj (Complex.exp ((u + 2 * Real.pi * Complex.I) / N))) := by
    rw [Ring.inverse_eq_inv', ← Complex.exp_conj, ← Complex.exp_neg]
    congr 1
    simp only [map_div₀, map_add, map_mul, Complex.conj_ofReal, Complex.conj_I, map_ofNat,
      map_natCast]
    push_cast; ring
  rw [h2, coloredJones41_bar_symmetric ((map_ne_zero _).2 (Complex.exp_ne_zero _)).isUnit, h1,
    RCLike.norm_conj]

end MathlibExt.MurakamiYokota
