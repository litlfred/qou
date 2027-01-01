import QOU.Transcendental.BringsSurface.CurveTriangulation.Homeo
import QOU.Transcendental.BringsSurface.ReyesCaroccaCorrected

/-!
# Homogeneous coordinates of an embedded Riemann surface

Archimedean step: T3 `exists_isModel`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology MvPolynomial
open scoped Manifold ContDiff
open QOU.Brings.QuinticRoots
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

/-- The homogeneous coordinates of a Riemann surface embedded as Bring's curve. -/
theorem exists_isModel {X : CompactRiemannSurface} (hX : IsCurve X bringEqs) :
    ∃ E : X.X → Fin 5 → ℂ, IsModel E := by
  obtain ⟨F, hloc, hind, hinj, himg⟩ := hX
  have hne : ∀ x, F x x ≠ 0 := fun x => (hind x).ne_zero 0
  refine ⟨fun x => F x x, hne, fun x => ?_, fun x y c hc => hinj x y ⟨c, hc⟩, fun v hv hB => ?_, fun x₀ => ?_⟩
  · have h := (himg _ (hne x)).2 ⟨x, 1, one_ne_zero, (one_smul _ _).symm⟩
    refine ⟨?_, ?_, ?_⟩
    · simpa using h _ (.inl rfl)
    · simpa using h _ (.inr (.inl rfl))
    · simpa using h _ (.inr (.inr rfl))
  · refine (himg v hv).1 ?_
    rintro p (rfl | rfl | rfl)
    · simpa using hB.1
    · simpa using hB.2.1
    · simpa using hB.2.2
  · exact ⟨F x₀, (hloc x₀).self_of_nhds.1.continuousAt, (hloc x₀).mono fun x hx => hx.2⟩

end QOU.Brings.CurveChambers
