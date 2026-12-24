import Mathlib.Algebra.Module.LinearMap.Basic
import Mathlib.Algebra.Module.Equiv.Defs

/-!
# Quantum flatness and the instanton equation for `INN(G)`

Content block `prop:emergence-to-quantum-flat`. Curvatures and 2-form fields
take values in an `R`-module `Ω` (the `Ad(P)`-valued 2-forms) split by a
projection `p⁻` onto the anti-self-dual part (`p⁻ ∘ p⁻ = p⁻`). A crossed
module enters through its Lie-algebra differential `∂ : 𝔥 → Ω`; for the
inner-automorphism 2-group `INN(G)` it is the identity, and in general the
statement needs only that `∂` is a linear isomorphism. Vanishing fake
curvature is `F = ∂ B`, and simplicity of `B` is `p⁻ B = 0`.
-/

namespace QOU.QuantumFlatness

variable {R Ω H : Type*} [Ring R] [AddCommGroup Ω] [Module R Ω] [AddCommGroup H] [Module R H]

/-- Step 3: vanishing fake curvature plus simplicity of `B` gives `F⁻ = 0`,
for any crossed module whose differential commutes with the projection. -/
theorem instanton_of_flat_simple (pm : Ω →ₗ[R] Ω) (pmH : H →ₗ[R] H) (dd : H →ₗ[R] Ω)
    (hcomm : ∀ x, pm (dd x) = dd (pmH x)) (F : Ω) (B : H)
    (hflat : F = dd B) (hsimple : pmH B = 0) : pm F = 0 := by
  rw [hflat, hcomm, hsimple, map_zero]

/-- Step 4 and uniqueness: when `∂` is a linear isomorphism (the identity for
`INN(G)`) commuting with the projections, a connection with `F⁻ = 0` has
exactly one 2-form field `B` that is simple and has vanishing fake curvature,
namely `B = ∂⁻¹ F`. -/
theorem existsUnique_flat_simple (pm : Ω →ₗ[R] Ω) (pmH : H →ₗ[R] H) (dd : H ≃ₗ[R] Ω)
    (hcomm : ∀ x, pm (dd x) = dd (pmH x)) (F : Ω) (hF : pm F = 0) :
    ∃! B : H, F = dd B ∧ pmH B = 0 := by
  refine ⟨dd.symm F, ⟨by simp, ?_⟩, ?_⟩
  · apply dd.injective
    rw [← hcomm, LinearEquiv.apply_symm_apply, hF, map_zero]
  · rintro B ⟨hB, -⟩
    rw [hB, LinearEquiv.symm_apply_apply]

/-- **Emergence of quantum flatness for `INN(G)`.** For the identity crossed
module (`∂ = id`), quantum flatness under simplicity is equivalent to the
instanton equation: `F⁻ = 0` iff some simple `B` has `F = B`, and that `B` is
unique (it is `F`). -/
theorem emergence_to_quantum_flat (pm : Ω →ₗ[R] Ω) (F : Ω) :
    pm F = 0 ↔ ∃! B : Ω, F = B ∧ pm B = 0 := by
  constructor
  · intro hF
    exact existsUnique_flat_simple pm pm (LinearEquiv.refl R Ω) (fun _ => rfl) F hF
  · rintro ⟨B, ⟨hB, hs⟩, -⟩
    exact instanton_of_flat_simple pm pm LinearMap.id (fun _ => rfl) F B hB hs

-- Ref: [leitner2026] quantum-observable-universe/quantum-observable-universes/emergence-to-quantum-flat.ts
-- Ref: [baez-schreiber2007] §4 (vanishing fake curvature); [baez2004] (INN(G))
end QOU.QuantumFlatness
