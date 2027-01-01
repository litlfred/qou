import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SingularGroup.Flow

/-!
# The divergence theorem on a group for fields with a singularity at the identity: definitions

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SingularGroup.Flux`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, §§5–7.
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology

namespace QOU.FluidDynamics.SingularGroup

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G] [MeasurableSpace G] [BorelSpace G]
  [SecondCountableTopology G] [LocallyCompactSpace G]
variable {ι : Type*} {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-- Functions `χ n` that vanish near `1` and tend to `1` elsewhere. Their derivatives are `ρ n * c' a`, and `ρ n * w` is an approximate
unit at `1`. -/
structure Cut (g : ι → ℝ → G) (μ : Measure G) (c' : ι → G → ℝ) (w : G → ℝ) (χ ρ : ℕ → G → ℝ) : Prop where
  flow : ∀ n, HasFlow g (χ n) fun a x => ρ n x * c' a x
  zero : ∀ n, ∀ᶠ x in 𝓝 (1 : G), χ n x = 0
  zero' : ∀ n, ∀ᶠ x in 𝓝 (1 : G), ρ n x = 0
  bound : ∀ n x, |χ n x| ≤ 1
  one : ∀ x, x ≠ 1 → ∀ᶠ n in atTop, χ n x = 1
  nonneg : ∀ n x, 0 ≤ ρ n x * w x
  int : ∀ n, Integrable (fun x => ρ n x * w x) μ
  lim : Tendsto (fun n => ∫ x, ρ n x * w x ∂μ) atTop (𝓝 1)
  shrink : ∀ U ∈ 𝓝 (1 : G), ∀ᶠ n in atTop, ∀ x ∉ U, ρ n x = 0
  crit : ∀ a x, w x = 0 → c' a x = 0

end QOU.FluidDynamics.SingularGroup
