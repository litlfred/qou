import BraidKnotOctonion.PositiveDaggerSU2
import QOU.Transcendental.MathlibExt.UnitarianTrick

/-!
# The positive dagger on unitary representations: every item

The algebra is `positive_dagger_algebra`. The analytic input is that a continuous representation of a compact group on
`ℂ^ι` is unitary in a suitable basis, by averaging the standard inner product over the group.

Archimedean step: T3 `positive_dagger_every_item`
-/

set_option autoImplicit false

namespace QOU.BraidKnot.PositiveDaggerSU2

/-- **The positive dagger, every item.** -/
theorem positive_dagger_every_item.{u, v} :
    -- the dagger over a commutative ring with involution
    (∀ (R : Type u) [CommRing R] [StarRing R] (ι κ μ : Type v) [Fintype ι] [Fintype κ] [Fintype μ] [DecidableEq ι]
      [DecidableEq κ] [DecidableEq μ] (f : (ι → R) →ₗ[R] (κ → R)),
      (∀ i j, dag f (Pi.single i 1) j = star (f (Pi.single j 1) i)) ∧
      (∀ v w, herm (f v) w = herm v (dag f w)) ∧
      (∀ g : (κ → R) →ₗ[R] (ι → R), (∀ v w, herm (f v) w = herm v (g w)) → g = dag f) ∧
      dag (dag f) = f ∧ (∀ g : (κ → R) →ₗ[R] (μ → R), dag (g ∘ₗ f) = dag f ∘ₗ dag g) ∧
      dag (LinearMap.id : (ι → R) →ₗ[R] (ι → R)) = LinearMap.id ∧
      (∀ (c : R) (g : (ι → R) →ₗ[R] (κ → R)), dag (c • f + g) = star c • dag f + dag g) ∧
      (∀ (ν : Type v) [Fintype ν] [DecidableEq ν] (g : (μ → R) →ₗ[R] (ν → R)), dag (tens f g) = tens (dag f) (dag g)) ∧
      (∀ (U : (ι → R) →ₗ[R] (ι → R)) (U' : (κ → R) →ₗ[R] (κ → R)), U ∘ₗ dag U = LinearMap.id →
        dag U' ∘ₗ U' = LinearMap.id → f ∘ₗ U = U' ∘ₗ f → dag f ∘ₗ U' = U ∘ₗ dag f)) ∧
    -- positivity over `ℂ`
    (∀ (ι κ : Type v) [Fintype ι] [Fintype κ] [DecidableEq ι] [DecidableEq κ] (f : (ι → ℂ) →ₗ[ℂ] (κ → ℂ)),
      (∀ v, herm (dag f (f v)) v = (sq (f v) : ℂ) ∧ 0 ≤ sq (f v)) ∧
      (∀ (c : ℂ) (v : ι → ℂ), v ≠ 0 → dag f (f v) = c • v → ∃ r : ℝ, 0 ≤ r ∧ c = r) ∧
      (dag f ∘ₗ f = 0 → f = 0) ∧
      (∀ M : ℝ, 0 ≤ M → ((∀ v, sq (f v) ≤ M * sq v) ↔ ∀ v, sq (dag f (f v)) ≤ M ^ 2 * sq v))) ∧
    -- `SU(2)` on `ℂ²`
    (∀ a b : ℂ, a * star a + b * star b = 1 → ∀ v w, herm (su a b v) (su a b w) = herm v w) ∧
    (∀ f : (Fin 2 → ℂ) →ₗ[ℂ] (Fin 2 → ℂ),
      (∀ a b : ℂ, a * star a + b * star b = 1 → f ∘ₗ su a b = su a b ∘ₗ f) →
      ∃ c : ℂ, f = c • LinearMap.id ∧ dag f ∘ₗ f = (Complex.normSq c : ℂ) • LinearMap.id) ∧
    (∃ f : (Fin 2 → ℂ) →ₗ[ℂ] (Fin 2 → ℂ), ∀ c : ℂ, f ≠ c • LinearMap.id) ∧
    -- a continuous representation of a compact group is unitary in a suitable basis, and `SU(2)` is compact
    (∀ (G : Type u) [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G] (ι : Type v) [Fintype ι]
      (ρ : G →* Module.End ℂ (ι → ℂ)), (∀ v, Continuous fun g => ρ g v) →
      ∃ P : (ι → ℂ) ≃ₗ[ℂ] (ι → ℂ), ∀ g v w, herm (P (ρ g v)) (P (ρ g w)) = herm (P v) (P w)) ∧
    IsCompact {p : ℂ × ℂ | p.1 * star p.1 + p.2 * star p.2 = 1} ∧
    -- `SL₂(ℂ)` preserves no positive form
    (¬∃ N : (Fin 2 → ℂ) → ℝ, (∀ (c : ℂ) v, N (c • v) = Complex.normSq c * N v) ∧ (∀ v, v ≠ 0 → 0 < N v) ∧
      ∀ a b c d : ℂ, a * d - b * c = 1 → ∀ v, N (act a b c d v) = N v) := by
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := positive_dagger_algebra.{u, v}
  exact ⟨h1, h2, h3, h4, h5, fun G _ _ _ _ ι _ ρ hρ => (MathlibExt.UnitarianTrick.exists_unitary_basis ρ hρ).1,
    (MathlibExt.UnitarianTrick.exists_unitary_basis (G := Unit) (ι := Unit) 1 fun _ => continuous_const).2, h6⟩

end QOU.BraidKnot.PositiveDaggerSU2
