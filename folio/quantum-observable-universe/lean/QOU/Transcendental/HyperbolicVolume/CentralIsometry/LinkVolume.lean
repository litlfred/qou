import QOU.Transcendental.HyperbolicVolume.CentralIsometry.TorusLinkNotHyperbolic

/-!
# Groups with a common commuting isometry: `isLinkVolume_iff_eq_zero`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.CentralIsometry`.

Archimedean step: T3 `isLinkVolume_iff_eq_zero`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- **`v` is the hyperbolic volume of the link `L`.** If the complement has a complete hyperbolic structure of finite volume,
`v` is the least volume of a measurable set of `H³` that covers it. If it has none, `v = 0` by convention. -/
def IsLinkVolume (L : Set S3) (v : ℝ) : Prop :=
  (IsHyperbolicOfFiniteVolume (Lᶜ : Set S3) → 0 ≤ v ∧ ∃ q : H3 → (Lᶜ : Set S3), IsHyperbolicCover q ∧
    IsLeast {w | ∃ F, MeasurableSet F ∧ q '' F = univ ∧ w = H3.vol F} (ENNReal.ofReal v)) ∧
  (¬ IsHyperbolicOfFiniteVolume (Lᶜ : Set S3) → v = 0)

/-- `0` is the one volume of a link that is not hyperbolic. -/
theorem isLinkVolume_iff_eq_zero {L : Set S3} (h : ¬ IsHyperbolicOfFiniteVolume (Lᶜ : Set S3)) {v : ℝ} :
    IsLinkVolume L v ↔ v = 0 :=
  ⟨fun hv => hv.2 h, fun hv => ⟨fun h' => absurd h' h, fun _ => hv⟩⟩

end QOU.HyperbolicVolume
