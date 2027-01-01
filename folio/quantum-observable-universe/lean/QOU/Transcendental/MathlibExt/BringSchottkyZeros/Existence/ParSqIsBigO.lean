import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Zeros.FZeroIffJInv

/-!
# The relation has a zero: `par_sq_isBigO`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `par_sq_isBigO`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology Asymptotics BringSchottkyRelation
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits MathlibExt.IntegralMobius
  MathlibExt.BringSchottkyPolynomial MathlibExt.BringSchottkyCoefficients
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

theorem par_sq_isBigO : (fun τ => par 4 τ ^ 2) =O[comap Complex.im atTop] thT := by
  refine IsBigO.of_pow (n := 4) (by norm_num) ?_
  refine par_isBigO_thD.congr (fun τ => ?_) fun τ => ?_
  · simp only [Pi.pow_apply]; ring
  · simp only [Pi.pow_apply, thT_pow]

end

end MathlibExt.BringSchottkyZeros
