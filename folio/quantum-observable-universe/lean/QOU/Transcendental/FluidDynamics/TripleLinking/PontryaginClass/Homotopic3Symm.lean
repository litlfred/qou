import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass.Defs

/-!
# Pontryagin's invariant is defined modulo twice the greatest common divisor of the degrees: `symm`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass`.

Archimedean step: T2 `symm`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

lemma Homotopic3.symm {g g' : E3 → E3} (h : Homotopic3 g g') : Homotopic3 g' g := by
  obtain ⟨H, cH, H0, H1, pH, uH⟩ := h
  exact ⟨fun q => H (1 - q.1, q.2), cH.comp ((continuous_const.sub continuous_fst).prodMk continuous_snd), fun x => by simp [H1], fun x => by simp [H0],
    fun t => pH (1 - t), fun q => uH _⟩

end QOU.TripleLinking
