import Mathlib.Analysis.Complex.Polynomial.Basic
import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Eisenstein.EisFour

/-!
# Points with the same `j` have homothetic lattices: `eis_smul`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `eis_smul`
-/

set_option autoImplicit false
open MathlibExt.SingularModuli
open Complex hiding I
open Complex (I)

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

theorem eis_smul (ω : G →+ ℂ) (c : ℂ) (k : ℕ) :
    eis ((AddMonoidHom.mulLeft c).comp ω) k = (c ^ k)⁻¹ * eis ω k := by
  rw [eis, eis, ← tsum_mul_left]
  exact tsum_congr fun g => by
    rw [AddMonoidHom.comp_apply, AddMonoidHom.coe_mulLeft, mul_pow, mul_inv]

end

end MathlibExt.ModularInvariantOrbits
