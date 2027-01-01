import QOU.InformationTheory.CocenterTraceFactor
import QOU.InformationTheory.MagnitudeTraceCommutator
import QOU.InformationTheory.MagnitudeAxisBoundary
import QOU.InformationTheory.OuterDerivationResidue

/-!
# Co-located Capstone — `prop:cocenter-trace-and-outer-derivation-wall`

Packages the four `[CommRing R]` / finite-combinatorial theorems of
`CocenterTraceFactor`, `MagnitudeTraceCommutator`, `MagnitudeAxisBoundary`, and
`OuterDerivationResidue` (`0 sorry`, `0 ℝ`, `0 Matrix`, `0 Classical`) into the
single conjunction `QOU.Information.cocenter_trace_and_outer_derivation_wall`.
-/

namespace QOU.Information

open BilinearTrace (IsCyclic)

/-- **Hochschild cocenter factorisation, conjugation quantifier blindness, census
    decision blindness, and inner-derivation trace annihilation**
    (`prop:cocenter-trace-and-outer-derivation-wall`). -/
theorem cocenter_trace_and_outer_derivation_wall
    {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
    {V : Type*} [AddCommGroup V] [Module R V] [Module.Free R V] [Module.Finite R V] :
    ((∀ (τ : A →ₗ[R] R) (hτ : IsCyclic (⇑τ)),
        commutatorSubmodule R A ≤ LinearMap.ker τ ∧
        (∀ a : A, traceCocenter τ hτ (Submodule.Quotient.mk a) = τ a) ∧
        (∀ {a b : A}, a - b ∈ commutatorSubmodule R A → τ a = τ b)) ∧
      (∀ (φ : A →ₗ[R] R) {a b : A},
        a - b ∈ commutatorSubmodule R A → φ a ≠ φ b → ¬ IsCyclic (⇑φ))) ∧
    (∀ u : (V →ₗ[R] V)ˣ,
      (LinearMap.trace R V).comp (conjOp u) = LinearMap.trace R V ∧
      (LinearMap.trace R V).comp (conjOp u - LinearMap.id) = 0) ∧
    ((∀ {k : ℕ} {α : Type} (b : ℕ → α),
        FactorsThroughCensus (fun p : Fin k → Bool => b (census p))) ∧
      (∃ p q : Fin 2 → Bool, p ≠ q ∧
        ∀ {α : Type} (F : (Fin 2 → Bool) → α), FactorsThroughCensus F → F p = F q) ∧
      (∃ p q : Fin 2 → Bool, census p ≠ census q)) ∧
    (∀ (x : A),
      (∀ a b : A, innerDerivation (R := R) x (a * b) =
        innerDerivation (R := R) x a * b + a * innerDerivation (R := R) x b) ∧
      (∀ a : A, innerDerivation (R := R) x a ∈ commutatorSubmodule R A) ∧
      (∀ (τ : A →ₗ[R] R), IsCyclic (⇑τ) → ∀ a : A, τ (innerDerivation (R := R) x a) = 0)) := by
  refine ⟨⟨?_, ?_⟩, ?_, ⟨?_, census_blind_to_decision, census_separates_on_magnitude⟩, ?_⟩
  · intro τ hτ
    exact ⟨commutatorSubmodule_le_ker_of_trace τ hτ,
      traceCocenter_mk τ hτ,
      fun h => trace_eq_of_sub_mem_commutator τ hτ h⟩
  · intro φ a b hab hsep
    exact not_trace_of_separates_commutator φ hab hsep
  · intro u
    exact ⟨trace_comp_conjOp u, trace_comp_conjOp_sub_id u⟩
  · intro k α b
    exact factorsThroughCensus_comp_census b
  · intro x
    exact ⟨innerDerivation_leibniz x,
      innerDerivation_mem_commutator x,
      fun τ hτ a => trace_comp_innerDerivation_eq_zero τ hτ x a⟩

end QOU.Information
