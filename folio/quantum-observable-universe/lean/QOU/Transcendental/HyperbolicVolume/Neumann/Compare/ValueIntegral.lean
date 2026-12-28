import QOU.Transcendental.HyperbolicVolume.Neumann.Link.FrameIndependence
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.TubeTorsion

/-!
# The complex volume as an integral over a fundamental domain

The density of the frame of a section, minus the divergence of the 2-form near its singular curves, integrates to the complex volume. The divergence
integrates to the torsion term.

Archimedean step: T3 TurnSection.TubeFrame.Form.exists_value_eq
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- **The complex volume is `i` times the integral of the corrected density**, modulo `π² i`. The section agrees with a frame field that gives the
complex volume outside the translates of a compact set. -/
theorem TurnSection.TubeFrame.Form.exists_value_eq {Γ : Subgroup SL2C} [Countable Γ] (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1)
    {S₀ : FrameField Γ} {κ₀ : (Fin 3 → ℝ) → ℂ} (hκ₀ : S₀.IsDensity κ₀) {D₀ D : Set (Fin 3 → ℝ)} (hD₀ : D₀ ⊆ upperHalfSpace)
    (h₀ : IsFundamentalDomain Γ D₀ hypVolume) (hi : IntegrableOn κ₀ D₀) (hD : D ⊆ upperHalfSpace) (h : IsFundamentalDomain Γ D hypVolume)
    {S : TurnSection Γ} {F : S.TubeFrame} (E : F.Form) {K : Set (Fin 3 → ℝ)} (hKU : K ⊆ upperHalfSpace) (hK : IsCompact K)
    (hs : ∀ p ∈ upperHalfSpace, (∀ γ : Γ, γ • p ∉ K) → S.s p = S₀.s p) {κ : (Fin 3 → ℝ) → ℂ}
    (hκ : ∀ p ∈ upperHalfSpace \ S.link, ∀ β, IsLift S.s p β → κ p = density β p - div E.W p) :
    IntegrableOn κ D ∧ ∃ k : ℤ, (Complex.I * (∫ p in D₀, κ₀ p) - Real.pi / 2 * ∑ j, (S₀.curve j).torsion) =
      Complex.I * (∫ p in D, κ p) + k * (Real.pi ^ 2 * Complex.I) := by
  obtain ⟨R, r1, r2, r3⟩ := S₀.exists_turnSection
  obtain ⟨e1, e2⟩ := hκ₀.setIntegral_eq hD₀ hD h₀ h
  have hR : ∀ p ∈ upperHalfSpace \ R.link, ∀ β, IsLift R.s p β → κ₀ p = density β p := fun p hp β hβ => by
    rw [r2] at hp
    rw [r1] at hβ
    obtain ⟨β', h1, h2⟩ := S₀.exists_isLift hp
    exact (h2 κ₀ hκ₀).trans (density_of_lift p β β' (hβ.eq_or_neg h1))
  obtain ⟨i1, n, hn⟩ := R.exists_sub_eq hD h hfree S hK hKU (finite_singleton 1) (fun p hp hpK => ⟨1, rfl, by
      filter_upwards [isOpen_upperHalfSpace.mem_nhds hp.1, eventually_smul_notMem h hK hKU hp.1 hpK] with q h1 h2
      exact Or.inl (by rw [r1, ← hs q h1 h2, inv_mul_cancel])⟩) hR (κ' := fun p => κ p + div E.W p)
    (fun p hp β hβ => by show κ p + div E.W p = _; rw [hκ p hp β hβ, sub_add_cancel]) (e2.1 hi)
  obtain ⟨w1, w2⟩ := E.integral_div hD h hfree
  have i2 : IntegrableOn κ D := (i1.sub w1).congr (.of_forall fun p => add_sub_cancel_right (κ p) (div E.W p))
  refine ⟨i2, n, ?_⟩
  rw [integral_add i2 w1, w2, r3] at hn
  rw [e1]
  linear_combination hn - (Real.pi / 2 * S.torsion) * Complex.I_sq

end QOU.HyperbolicVolume.Neumann
