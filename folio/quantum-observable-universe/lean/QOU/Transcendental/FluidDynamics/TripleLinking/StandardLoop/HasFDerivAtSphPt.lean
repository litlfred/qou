import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.Defs

/-!
# A path from `1` to `exp (-2π t i)` and the degree of the loop of rotations that it gives: `hasFDerivAt_sphPt`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop`.

Archimedean step: T2 `hasFDerivAt_sphPt`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- The derivative of a map given by polar coordinates. -/
lemma hasFDerivAt_sphPt {A φ : E3 → ℝ} {A' φ' : E3 →L[ℝ] ℝ} {x : E3} (hA : HasFDerivAt A A' x) (hφ : HasFDerivAt φ φ' x) (v : E3) :
    fderiv ℝ (fun y => sphPt (A y) (φ y)) x v = ⟨0, -sin (A x) * A' v, cos (A x) * cos (φ x) * A' v - sin (A x) * sin (φ x) * φ' v,
      cos (A x) * sin (φ x) * A' v + sin (A x) * cos (φ x) * φ' v⟩ := by
  have e : (fun y => sphPt (A y) (φ y)) = fun y => cos (A y) • ui + (sin (A y) * cos (φ y)) • uj + (sin (A y) * sin (φ y)) • uk := by
    funext y; ext <;> simp [sphPt, ui, uj, uk]
  have h := ((hA.cos.smul_const ui).add ((hA.sin.mul hφ.cos).smul_const uj)).add ((hA.sin.mul hφ.sin).smul_const uk)
  rw [e]
  refine (congrArg (fun L : E3 →L[ℝ] ℍ[ℝ] => L v) h.fderiv).trans ?_
  ext <;> simp [ui, uj, uk] <;> ring

end QOU.TripleLinking
