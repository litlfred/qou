import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffSmul
import QOU.Transcendental.HyperbolicVolume.Neumann.Discrete
import QOU.Transcendental.HyperbolicVolume.Neumann.MixedField
import QOU.Transcendental.MathlibExt.CutoffExistence

/-!
# The divergence theorem on `ℍ³/Γ`, for every group with a fundamental domain

Such a group acts properly discontinuously and by smooth maps, so there is a function whose translates sum to `1`.

Archimedean step: T3 integral_exact_eq_zero
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Topology ContDiff
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume
open MathlibExt.SmoothForms

attribute [local instance] mobiusAction

/-- The upper half-space as an open set. -/
def halfOpens : TopologicalSpace.Opens (Fin 3 → ℝ) := ⟨upperHalfSpace, isOpen_lt continuous_const (continuous_apply 2)⟩

/-- `Γ` acts on `ℍ³` by smooth maps. -/
noncomputable def smoothAction (Γ : Subgroup SL2C) : SmoothAction Γ halfOpens where
  act γ p := γ • p
  mapsTo γ p hp := (mobiusSMul_mem_iff (γ : SL2C) p).2 hp
  one_act p _ := one_smul _ p
  mul_act γ δ p _ := mul_smul γ δ p
  contDiffOn γ p hp := ((contDiffAt_poincareExt (γ : SL2C).2 p hp).congr_of_eventuallyEq (by
    filter_upwards [halfOpens.isOpen.mem_nhds hp] with q hq using mobiusSMul_of_mem hq)).contDiffWithinAt

/-- **The divergence theorem on `ℍ³/Γ`.** Let the 2-form of the vector field `W` be invariant under `Γ`, with support in the translates of
a compact set. Then the integral of its derivative over a fundamental domain is zero. -/
theorem integral_exact_eq_zero {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (hD : D ⊆ upperHalfSpace)
    (h : IsFundamentalDomain Γ D hypVolume) {W : (Fin 3 → ℝ) → Fin 3 → ℂ} (hW : ∀ i, ContDiffOn ℝ 1 (fun q => W q i) upperHalfSpace)
    (hinv : IsInvariantField Γ W)
    (hdiv : ∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, ((γ • p) 2 : ℂ) ^ 3 * div W (γ • p) = (p 2 : ℂ) ^ 3 * div W p)
    {K : Set (Fin 3 → ℝ)} (hK : IsCompact K) (hKU : K ⊆ upperHalfSpace)
    (hsupp : ∀ p ∈ upperHalfSpace, W p ≠ 0 → ∃ γ ∈ Γ, γ • p ∈ K) : ∫ p in D, div W p = 0 := by
  have hA : (smoothAction Γ).IsProperlyDiscontinuous := fun K hK hKU => finite_smul_mem h hK hKU
  obtain ⟨c⟩ := hA.nonempty_cutoff
  exact setIntegral_div_eq_zero hD h hW hinv hdiv hK hKU hsupp (c.contDiffOn.of_le (by norm_cast))
    c.locallyFinite c.sum_eq_one

end QOU.HyperbolicVolume.Neumann
