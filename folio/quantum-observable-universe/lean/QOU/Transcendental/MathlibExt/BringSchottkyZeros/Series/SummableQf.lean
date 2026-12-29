import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Series.SummableSq4

/-!
# Convergence of the theta constants: `summable_qf`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `summable_qf`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology PowerSeries BringSiegelFixedLine BringSchottkyRelation
  MathlibExt.BringSchottkyCoefficients
open MathlibExt.SingularModuli
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

variable {f g : PowerSeries ℤ} {F G : ℂ → ℂ}

theorem summable_qf (e : Fin 4 → ℤ) {r : ℝ} (h0 : 0 ≤ r) (h1 : r < 1) :
    Summable fun n => r ^ (qf e n).toNat := by
  refine .of_nonneg_of_le (fun _ => by positivity) (fun n => ?_) (summable_sq4 e h0 h1)
  rw [Finset.prod_pow_eq_pow_sum]
  refine pow_le_pow_of_le_one h0 h1.le ((Int.le_toNat (by
    exact (Finset.sum_nonneg fun i _ => sq_nonneg _).trans (sum_sq_le e n))).2 ?_)
  push_cast
  simp only [Int.toNat_of_nonneg (sq_nonneg _)]
  exact sum_sq_le e n

end

end MathlibExt.BringSchottkyZeros
