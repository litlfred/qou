import QOU.Transcendental.MathlibExt.SingularModuli.Theta.Th2Inv

/-!
# Theta nullvalues: `sqrt_pow`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `sqrt_pow`
-/

set_option autoImplicit false
open Complex hiding I
open UpperHalfPlane hiding I
open Complex (I)
open Filter Topology
open scoped Real MatrixGroups ModularForm

namespace MathlibExt.SingularModuli

noncomputable section

theorem sqrt_pow (τ : ℂ) : ((-I * τ) ^ (1 / 2 : ℂ)) ^ 8 = τ ^ 4 := by
  rw [← cpow_nat_mul]
  norm_num
  rw [neg_pow, mul_pow, I_pow_four]; norm_num

end

end MathlibExt.SingularModuli
