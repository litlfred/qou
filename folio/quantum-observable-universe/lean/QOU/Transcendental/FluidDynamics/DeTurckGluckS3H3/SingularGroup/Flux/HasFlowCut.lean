import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SingularGroup.Flux.ContinuousCut
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SingularGroup.Flux.Defs

/-!
# The divergence theorem on a group for fields with a singularity at the identity: `hasFlow_cut`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SingularGroup.Flux`.

Archimedean step: T2 `hasFlow_cut`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, §§5–7.
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology

namespace QOU.FluidDynamics.SingularGroup

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G] [MeasurableSpace G] [BorelSpace G]
  [SecondCountableTopology G] [LocallyCompactSpace G]
variable {ι : Type*} {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

variable {g : ι → ℝ → G} {μ : Measure G} {c' : ι → G → ℝ} {w : G → ℝ} {χ ρ : ℕ → G → ℝ} {F F' : ι → G → E}

/-- The product of a cutoff function and a function that is singular at `1`. -/
lemma hasFlow_cut (hg : Flows g) (a : ι) {χ₁ ρ₁ : G → ℝ} (hχ : HasFlow g χ₁ fun a x => ρ₁ x * c' a x)
    (h0 : ∀ᶠ x in 𝓝 (1 : G), χ₁ x = 0) (h0' : ∀ᶠ x in 𝓝 (1 : G), ρ₁ x = 0) {F₁ F₁' : G → E} (hF : ContinuousOn F₁ {1}ᶜ)
    (hF' : ContinuousOn F₁' {1}ᶜ) (hd : ∀ x, x ≠ 1 → HasDerivAt (fun s => F₁ (g a s * x)) (F₁' x) 0) :
    HasFlow (fun _ : Unit => g a) (fun x => χ₁ x • F₁ x) fun _ x => χ₁ x • F₁' x + (ρ₁ x * c' a x) • F₁ x := by
  refine ⟨continuous_cut hχ.cont h0 hF, fun _ => (continuous_cut hχ.cont h0 hF').add
    (continuous_cut (hχ.cont' a) (h0'.mono fun x hx => by rw [hx, zero_mul]) hF), fun _ x => ?_⟩
  by_cases hx : x = 1
  · subst hx
    have ht : Tendsto (fun s => g a s * 1) (𝓝 0) (𝓝 (1 : G)) := by
      have := ((hg.cont a).fun_mul (continuous_const (y := (1 : G)))).tendsto 0
      simpa [hg.zero] using this
    rw [h0.self_of_nhds, h0'.self_of_nhds, zero_smul, zero_mul, zero_smul, add_zero]
    exact (hasDerivAt_const (0 : ℝ) (0 : E)).congr_of_eventuallyEq
      ((ht.eventually h0).mono fun s hs => by simp only [hs, zero_smul])
  · have := (hχ.deriv a x).fun_smul (hd x hx)
    simpa only [hg.zero, one_mul] using this

end QOU.FluidDynamics.SingularGroup
