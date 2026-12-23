import QOU.Transcendental.HyperbolicVolume.CentralIsometry.TorusLinkNotHyperbolic

/-!
# Groups with a common commuting isometry: `linkVolume_eq_zero`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.CentralIsometry`.

Archimedean step: T3 `linkVolume_eq_zero`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- **The hyperbolic volume of a link**, with the convention that it is `0` when the complement has no complete hyperbolic
structure of finite volume. It is the least volume of a measurable set of `H³` that covers the complement; without such a
structure the infimum is `⊤`, whose real value is `0`. -/
noncomputable def linkVolume (L : Set S3) : ℝ :=
  (sInf {v | ∃ q : H3 → (Lᶜ : Set S3), IsHyperbolicCover q ∧ ∃ F, MeasurableSet F ∧ q '' F = univ ∧ v = H3.vol F}).toReal

/-- The volume of a link that is not hyperbolic is `0`. -/
theorem linkVolume_eq_zero {L : Set S3} (h : ¬ IsHyperbolicOfFiniteVolume (Lᶜ : Set S3)) : linkVolume L = 0 := by
  rw [linkVolume, sInf_eq_top.2, ENNReal.toReal_top]
  rintro _ ⟨q, hq, F, hF, hFX, rfl⟩
  exact not_lt_top_iff.1 fun hv => h ⟨q, hq, F, hF, hFX, hv⟩

/-- **The volume of every torus link is `0`.** -/
theorem linkVolume_torusLink {p q : ℕ} (hp : p ≠ 0) (hq : q ≠ 0) : linkVolume (torusLink p q) = 0 :=
  linkVolume_eq_zero (torusLink_not_hyperbolic hp hq)

end QOU.HyperbolicVolume
