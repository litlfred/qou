import QOU.Transcendental.MathlibExt.CompactSurface.PoleDimension
import QOU.Transcendental.MathlibExt.CompactSurface.Genus
import QOU.MathlibExt.RiemannHurwitz.SimpleWeights
import QOU.MathlibExt.RiemannHurwitz.TransitiveQuartics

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
theorem poleSpace_eq {P : X.X} {p : Place (chart₁ ℂ (Mero X.X)) (chart₂ ℂ (Mero X.X))}
    (hp : (pord p : Mero X.X → ℤ) = ord P) (n : ℕ) :
    poleSpace P n = L ℂ (Mero X.X) (pointDiv ℂ (Mero X.X) p (n : ℤ)) := by
  ext F
  by_cases h0 : F = 0
  · rw [h0]; exact iff_of_true (zero_mem _) (zero_mem _)
  rw [mem_L_pointDiv h0, hp]
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨h2.resolve_left h0, fun q hq => ?_⟩
    obtain ⟨x, hx⟩ := mem_curvePoints_iff_ord.1 (pord_mem_curvePoints (k := ℂ) q)
    rw [hx]
    refine (h1 x fun e => hq ?_).resolve_left h0
    exact place_unique fun f _ => by rw [hx, hp, e]
  · rintro ⟨h1, h2⟩
    refine ⟨fun x hx => .inr ?_, .inr h1⟩
    obtain ⟨q, hq⟩ := mem_curvePoints_iff.1 (ord_mem x)
    rw [hq]
    exact h2 q fun e => hx (ord_injective (hq.trans (e ▸ hp)))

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
