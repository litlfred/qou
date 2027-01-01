import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Identities.ParIsBigOThD

/-!
# Identities between forms: `isUpper`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `isUpper`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology PowerSeries Asymptotics Equiv BringSchottkyRelation
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits
  MathlibExt.BringSchottkyPolynomial MathlibExt.BringSchottkyCoefficients
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

variable {k : ℕ} {c d e : ℂ} {G : Fin 3 → ℂ → ℂ}

theorem isUpper : IsOpen {τ : ℂ | 0 < τ.im} ∧ IsPreconnected {τ : ℂ | 0 < τ.im} :=
  ⟨isOpen_lt continuous_const continuous_im, (convex_halfSpace_im_gt 0).isPreconnected⟩

end

end MathlibExt.BringSchottkyZeros
