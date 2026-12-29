import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Existence.TendstoThD

/-!
# The relation has a zero: `thT_five_isLittleO`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `thT_five_isLittleO`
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

/-- The square of the product at `5τ` is small against the one at `τ`. -/
theorem thT_five_isLittleO : (fun τ => thT (5 * τ)) =o[comap Complex.im atTop] thT := by
  refine thT_five_isBigO'.trans_isLittleO ?_
  simpa using ((isLittleO_one_iff ℂ).2 tendsto_thD).mul_isBigO (isBigO_refl thT _)

end

end MathlibExt.BringSchottkyZeros
