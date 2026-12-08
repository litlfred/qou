import Mathlib.LinearAlgebra.BilinearForm.Properties
import Mathlib.Algebra.Star.Basic

/-!
# Axiom 1 of a quantum observable universe from a faithful state

Content block `lem:qou-exists-axiom-1`. Let `A` be a `*`-algebra over a field
`K` and `h` a linear functional that is faithful: `h(a a*) = 0` forces
`a = 0` (for the Haar state of `𝒪_q(SU(2))` this is Woronowicz's theorem,
`h(a a*) > 0` for `a ≠ 0`, which is cited). Then the pairing `(a, b) ↦ h(ab)`
has trivial left radical, and on every finite-dimensional truncation closed
under `*` it is perfect: `W ≃ W^*`.
-/

namespace QOU.QuantumObservableUniverse.Axiom1

variable {K A : Type*} [Field K] [Ring A] [StarRing A] [Algebra K A]

/-- **Trivial left radical.** If `a` pairs to zero with everything, then `a = 0`. -/
theorem radical_trivial (h : A →ₗ[K] K) (hf : ∀ a : A, h (a * star a) = 0 → a = 0) (a : A)
    (ha : ∀ b : A, h (a * b) = 0) : a = 0 :=
  hf a (ha (star a))

/-- The pairing `(a, b) ↦ h(ab)` restricted to a subspace `W`. -/
def truncPairing (h : A →ₗ[K] K) (W : Submodule K A) : LinearMap.BilinForm K W :=
  ((LinearMap.mul K A).compl₁₂ W.subtype W.subtype).compr₂ h

/-- On a `*`-closed truncation the restricted pairing is non-degenerate. -/
theorem truncPairing_nondegenerate (h : A →ₗ[K] K) (hf : ∀ a : A, h (a * star a) = 0 → a = 0)
    (W : Submodule K A) (hW : ∀ a ∈ W, star a ∈ W) : (truncPairing h W).Nondegenerate := by
  intro a ha
  have := ha ⟨star (a : A), hW a a.2⟩
  exact Subtype.ext (hf a this)

/-- **Axiom 1 on truncations.** A faithful functional gives a perfect pairing
on every finite-dimensional `*`-closed truncation: `W ≃ W^*`. -/
noncomputable def exists_axiom_1_frobenius (h : A →ₗ[K] K)
    (hf : ∀ a : A, h (a * star a) = 0 → a = 0) (W : Submodule K A) [FiniteDimensional K W]
    (hW : ∀ a ∈ W, star a ∈ W) : W ≃ₗ[K] Module.Dual K W :=
  (truncPairing h W).toDual (truncPairing_nondegenerate h hf W hW)

theorem exists_axiom_1_frobenius_apply (h : A →ₗ[K] K)
    (hf : ∀ a : A, h (a * star a) = 0 → a = 0) (W : Submodule K A) [FiniteDimensional K W]
    (hW : ∀ a ∈ W, star a ∈ W) (a b : W) :
    exists_axiom_1_frobenius h hf W hW a b = h ((a : A) * b) :=
  LinearMap.BilinForm.toDual_def _

/-- **Axiom 1** from a faithful functional: the left radical of `(a, b) ↦ h(ab)`
is trivial, on every `*`-closed subspace the restricted pairing is
non-degenerate, and on every finite-dimensional `*`-closed subspace `W` the map
`a ↦ h(a ·)` is an isomorphism `W ≃ W^*` (`exists_axiom_1_frobenius`). -/
theorem exists_axiom_1_holds (h : A →ₗ[K] K) (hf : ∀ a : A, h (a * star a) = 0 → a = 0) :
    (∀ a : A, (∀ b : A, h (a * b) = 0) → a = 0) ∧
      (∀ W : Submodule K A, (∀ a ∈ W, star a ∈ W) → (truncPairing h W).Nondegenerate) ∧
      ∀ (W : Submodule K A) [FiniteDimensional K W], (∀ a ∈ W, star a ∈ W) →
        ∃ e : W ≃ₗ[K] Module.Dual K W, ∀ a b : W, e a b = h ((a : A) * b) :=
  ⟨radical_trivial h hf, fun W hW => truncPairing_nondegenerate h hf W hW,
    fun W _ hW => ⟨exists_axiom_1_frobenius h hf W hW, exists_axiom_1_frobenius_apply h hf W hW⟩⟩

-- Ref: [woronowicz1987-twisted-su2] faithfulness of the Haar state
-- Ref: [leitner2026] quantum-observable-universe/quantum-observable-universes/qou-exists-axiom-1.ts
end QOU.QuantumObservableUniverse.Axiom1
