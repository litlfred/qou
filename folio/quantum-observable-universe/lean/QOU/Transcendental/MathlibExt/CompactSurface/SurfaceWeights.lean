import QOU.Transcendental.MathlibExt.CompactSurface.SurfaceWeights.PoleSpaceEq

/-!
# Weierstrass weights on a compact Riemann surface and in its function field

`weight_eq`: the weight of a point of `X`, defined by the dimensions `ℓ(nP)`, is the weight of the
place `ord P` of the field of meromorphic functions.

Archimedean step: T3 weight_eq
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set RiemannRoch
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface}
variable [Algebra (Polynomial ℂ) (Mero X.X)] [Algebra (RatFunc ℂ) (Mero X.X)]
  [IsScalarTower (Polynomial ℂ) (RatFunc ℂ) (Mero X.X)] [IsScalarTower ℂ (Polynomial ℂ) (Mero X.X)]
  [IsScalarTower ℂ (RatFunc ℂ) (Mero X.X)] [FiniteDimensional (RatFunc ℂ) (Mero X.X)]
  [Algebra.IsSeparable (RatFunc ℂ) (Mero X.X)]

set_option synthInstance.maxHeartbeats 200000 in
/-- **The weights agree.** -/
theorem weight_eq {P : X.X} {p : Place (chart₁ ℂ (Mero X.X)) (chart₂ ℂ (Mero X.X))}
    (hp : (pord p : Mero X.X → ℤ) = ord P) :
    weight X P = weierstrassWeight ℂ (Mero X.X) p := by
  have h : ∀ n : ℕ, ell X P n = Module.finrank ℂ (L ℂ (Mero X.X) (pointDiv ℂ (Mero X.X) p n)) :=
    fun n => ell_eq.trans (congrArg (fun S : Submodule ℂ (Mero X.X) => Module.finrank ℂ S)
      (poleSpace_eq hp n))
  simp only [weight, weightOf, weierstrassWeight, h, genus_eq]

end CompactSurface
