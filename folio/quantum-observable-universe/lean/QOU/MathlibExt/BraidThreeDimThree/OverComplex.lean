/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.MathlibExt.BraidThreeDimThree.Witness
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.LinearAlgebra.Eigenspace.Triangularizable

/-!
# Conductor seven: the full statement

Over `ℂ` an irreducible pair has scalar commutant (Schur's lemma), so `conductor_seven` applies to every irreducible pair. The
representation of `Witness.lean` exists over `ℂ`, so the hypotheses are not contradictory.
-/

set_option autoImplicit false

namespace MathlibExt.BraidThreeDimThree

open Module

/-- Schur's lemma over `ℂ`: an operator that commutes with an irreducible pair is a scalar. -/
theorem scalarCommutant_of_irreducible {V : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] {a b : V ≃ₗ[ℂ] V}
    (hirr : IsIrreduciblePair a b) : HasScalarCommutant a b := by
  intro z ha hb
  rcases subsingleton_or_nontrivial V with h | h
  · exact ⟨0, fun v => Subsingleton.elim _ _⟩
  obtain ⟨μ, hμ⟩ := Module.End.exists_eigenvalue z
  have hinv : ∀ g : V ≃ₗ[ℂ] V, (∀ v, z (g v) = g (z v)) → ∀ v ∈ Module.End.eigenspace z μ, g v ∈ Module.End.eigenspace z μ := by
    intro g hg v hv
    rw [Module.End.mem_eigenspace_iff] at hv ⊢
    rw [hg, hv, map_smul]
  rcases hirr _ (hinv a ha) (hinv b hb) with h0 | h1
  · exact absurd h0 hμ
  · exact ⟨μ, fun v => Module.End.mem_eigenspace_iff.1 (h1 ▸ Submodule.mem_top)⟩

universe u v

/-- **Conductor seven.** First, over every field of characteristic zero: for an absolutely irreducible, primitive, not projectively
self-dual representation of the three-strand braid group on a three-dimensional space, finite up to scalars, `aⁿ` is a scalar
exactly when `7 ∣ n`. Second, over `ℂ`, where irreducibility is enough. Third, such a representation exists. -/
theorem conductor_seven_complete :
    (∀ (k : Type u) (V : Type v) [CommRing k] [CharZero k] [AddCommGroup V] [Module k V], IsField k → finrank k V = 3 →
      ∀ a b : V ≃ₗ[k] V, a * b * a = b * a * b → IsIrreduciblePair a b → HasScalarCommutant a b →
        FiniteUpToScalars (Subgroup.closure {a, b}) → ¬ IsMonomialPair a b → ¬ IsProjectivelySelfDual a b →
          ∀ n : ℤ, (∃ x : k, ∀ v, (a ^ n) v = x • v) ↔ 7 ∣ n) ∧
    (∀ (V : Type v) [AddCommGroup V] [Module ℂ V], finrank ℂ V = 3 →
      ∀ a b : V ≃ₗ[ℂ] V, a * b * a = b * a * b → IsIrreduciblePair a b →
        FiniteUpToScalars (Subgroup.closure {a, b}) → ¬ IsMonomialPair a b → ¬ IsProjectivelySelfDual a b →
          ∀ n : ℤ, (∃ x : ℂ, ∀ v, (a ^ n) v = x • v) ↔ 7 ∣ n) ∧
    ∃ a b : (ℂ × ℂ × ℂ) ≃ₗ[ℂ] ℂ × ℂ × ℂ, a * b * a = b * a * b ∧ IsIrreduciblePair a b ∧ HasScalarCommutant a b ∧
      FiniteUpToScalars (Subgroup.closure {a, b}) ∧ ¬ IsMonomialPair a b ∧ ¬ IsProjectivelySelfDual a b := by
  refine ⟨fun k V _ _ _ _ hk hV a b hab h1 h2 h3 h4 h5 n => conductor_seven hk hV hab h1 h2 h3 h4 h5 n,
    fun V _ _ hV a b hab h1 h3 h4 h5 n => ?_, ?_⟩
  · haveI : FiniteDimensional ℂ V := Module.finite_of_finrank_pos (by omega)
    exact conductor_seven (Field.toIsField ℂ) hV hab h1 (scalarCommutant_of_irreducible h1) h3 h4 h5 n
  · obtain ⟨z, hz⟩ := IsAlgClosed.exists_pow_nat_eq (-7 : ℂ) (n := 2) (by norm_num)
    exact witness (θ := (1 + z) / 2) (Field.toIsField ℂ) (by linear_combination hz / 4)

end MathlibExt.BraidThreeDimThree
