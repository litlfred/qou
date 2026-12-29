import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Series.ExpSgn

/-!
# Convergence of the theta constants: `thetaP_eq`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `thetaP_eq`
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

theorem thetaP_eq (e h : Fin 4 → ℤ) (τ : ℂ) : thetaP e h τ =
    ∑' n : Fin 4 → ℤ, (sgn (∑ i, h i * n i) : ℂ) * par 4 τ ^ (qf e n).toNat := by
  refine tsum_congr fun n => ?_
  have hq : 0 ≤ qf e n := (Finset.sum_nonneg fun i _ => sq_nonneg _).trans (sum_sq_le e n)
  rw [← exp_sgn, par, ← Complex.exp_nat_mul, ← Complex.exp_add]
  congr 1
  rw [show (((qf e n).toNat : ℕ) : ℂ) = ((qf e n : ℤ) : ℂ) by
    exact_mod_cast congrArg (Int.cast : ℤ → ℂ) (Int.toNat_of_nonneg hq), qf]
  push_cast
  simp only [Fin.sum_univ_four]
  ring

end

end MathlibExt.BringSchottkyZeros
