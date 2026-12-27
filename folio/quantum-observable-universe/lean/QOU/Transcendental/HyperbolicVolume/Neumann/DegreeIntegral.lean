import QOU.Transcendental.HyperbolicVolume.Neumann.DegreeRegular
import QOU.Transcendental.HyperbolicVolume.Neumann.RegularValue

/-!
# The degree of a map from `ℍ³/Γ` to the rotation group

Let `u` be an invariant map to the unitary elements up to sign, constant outside a compact part of `ℍ³/Γ`. Then the integral of its density
`u*(h ∧ e ∧ f)` is an integer times `2π²`. The number `2π²` is, up to sign, the integral of `h ∧ e ∧ f` over the rotation group.

-- Ref: [meyerhoff1986] Meyerhoff, *Density of the Chern–Simons invariant for hyperbolic 3-manifolds*, §3.

Archimedean step: T3 exists_integral_density
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- **The integral of the density is an integer times `2π²`.** -/
theorem exists_integral_density {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (hD : D ⊆ upperHalfSpace)
    (h : IsFundamentalDomain Γ D hypVolume) (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1)
    {u : (Fin 3 → ℝ) → SL2C} (hlift : ∀ p ∈ upperHalfSpace, ∃ β, IsLift u p β) (hu : ∀ p ∈ upperHalfSpace, IsUnitary (u p))
    (hinv : ∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, SameFrame (u (γ • p)) (u p)) {K : Set (Fin 3 → ℝ)} (hK : IsCompact K) (hKU : K ⊆ upperHalfSpace)
    {E : Set SL2C} (hE : E.Finite) (hout : ∀ p ∈ upperHalfSpace, (∀ γ : Γ, γ • p ∉ K) → ∃ e ∈ E, ∀ᶠ q in 𝓝 p, SameFrame (u q) e)
    {κ : (Fin 3 → ℝ) → ℂ} (hκ : ∀ p ∈ upperHalfSpace, ∀ β, IsLift u p β → κ p = density β p) :
    ∃ n : ℤ, ∫ p in D, κ p = n * (2 * Real.pi ^ 2 : ℝ) := by
  obtain ⟨e₀, he, hreg, hE0⟩ := exists_regularValue hlift hu hE
  have hback : ∀ {p β}, IsLift (fun q => e₀⁻¹ * u q) p β → IsLift u p fun q => e₀ * β q := fun {p β} hβ => by
    have h1 := hβ.mul_left e₀
    simpa only [mul_inv_cancel_left] using h1
  have hdens : ∀ {p β}, IsLift (fun q => e₀⁻¹ * u q) p β → density (fun q => e₀ * β q) p = density β p := fun {p β} hβ => by
    have h1 := density_of_comp (β := β) (β' := fun q => e₀ * β q) (φ := fun q => q) e₀ (hasFDerivAt_id p)
      (fun i j => ((hback hβ).contDiffAt i j).differentiableAt (by norm_num)) (fun i j => (hβ.contDiffAt i j).differentiableAt (by norm_num))
      (Eventually.of_forall fun q => rfl)
    rw [h1, ContinuousLinearMap.det, ContinuousLinearMap.coe_id, LinearMap.det_id]
    simp
  have hsame : ∀ {g g' : SL2C}, SameFrame (e₀⁻¹ * g) g' → SameFrame g (e₀ * g') := fun {g g'} h1 => by
    simpa only [mul_inv_cancel_left] using h1.mul_left e₀
  refine exists_integral_of_regular hD h hfree (u := fun q => e₀⁻¹ * u q) (fun p hp => ?_) (fun p hp => he.inv.mul (hu p hp))
    (fun γ hγ p hp => (hinv γ hγ p hp).mul_left _) hK hKU (hE.image fun e => e₀⁻¹ * e) (fun p hp hp' => ?_) (fun p hp h1 β hβ => ?_) ?_
    (fun p hp β hβ => (hκ p hp _ (hback hβ)).trans (hdens hβ))
  · obtain ⟨β, hβ⟩ := hlift p hp
    exact ⟨_, hβ.mul_left _⟩
  · obtain ⟨e, h1, h2⟩ := hout p hp hp'
    exact ⟨_, mem_image_of_mem _ h1, h2.mono fun q hq => hq.mul_left _⟩
  · rw [← hdens hβ]
    exact hreg p hp (by simpa using hsame h1) _ (hback hβ)
  · rintro _ ⟨e, h1, rfl⟩ h2
    exact hE0 e h1 (by simpa using hsame h2)

end QOU.HyperbolicVolume.Neumann
