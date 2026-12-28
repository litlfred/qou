import QOU.Transcendental.MathlibExt.SquareIntegrableClass.InnerLieHom

/-!
# The class of a square-integrable form on the cone, and integration by parts

Let `η` be a smooth form on the cone of the elements `g g*` that is invariant under a subgroup `Λ`
of `Aˣ`, and let `ν` be an invariant finite measure on `Aˣ/Λ`.  Suppose that the components `g ↦ (g*
η)(1)(v)` of `η`, as functions of the class of `g⁻¹`, and their derivatives along `Aˣ` are
square-integrable.  Then `η` has a class, an alternating form with values in `L²(Aˣ/Λ)`, that is
equivariant under the unitary group.  If `η` is closed, its class is orthogonal to the
codifferentials of all alternating forms with smooth values.

* `SquareIntegrableForms.isRep_formD`: the class of `dη` is half the differential of the class of
  `η`.
* `SquareIntegrableForms.IsSquareIntegrable`: the assumption on `η`.
* `SquareIntegrableForms.IsSquareIntegrable.toForm`: the class.
* `SquareIntegrableForms.IsSquareIntegrable.sum_inner_formDelta`: the orthogonality.

Archimedean step: T3 `SquareIntegrableForms.IsSquareIntegrable.sum_inner_formDelta`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory SmoothForms ManifoldForms HermitianSquares SmoothVectors
    HomogeneousRepresentation
  LieCohomology
open scoped Topology ContDiff ENNReal InnerProductSpace

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [MeasurableSpace A] [BorelSpace A] {Λ : Subgroup Aˣ} [MeasurableSpace (Aˣ ⧸ Λ)]
  [BorelSpace (Aˣ ⧸ Λ)] [MeasurableSMul Aˣ (Aˣ ⧸ Λ)] {ν : Measure (Aˣ ⧸ Λ)} [IsFiniteMeasure ν]
  [SMulInvariantMeasure Aˣ (Aˣ ⧸ Λ) ν] {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [StarRing A] [StarModule ℝ A] [ContinuousStar A] {n : ℕ}

namespace IsSquareIntegrable

variable {η : smoothForms E (cone A) n} (h : IsSquareIntegrable Λ ν η)
include h

/-- **The class of a closed form is orthogonal to the codifferentials.** -/
theorem sum_inner_formDelta [CompleteSpace E] (hη : d η = 0) {β : Type*} [Fintype β]
    (e : β → Herm A)
    (ψ : Herm A [⋀^Fin (n + 1)]→ₗ[ℝ] smoothVectors (rep Aˣ E ν 2)) :
    ∑ z : Fin n → β, ⟪h.toForm fun i => e (z i),
      (formDelta e ψ fun i => e (z i) : smoothVectors (rep Aˣ E ν 2)).1⟫_ℝ = 0 := by
  have h₁ := AlternatingPairing.sum_removeNth (R := ℝ) (bilinFormOfRealInner (F := Lp E 2 ν)) e
    (fun b z => h.derivClass (fun i => e (z i)) (e b))
    ((smoothVectors (rep Aˣ E ν 2)).subtype.compAlternatingMap ψ)
  have h₂ (x : Fin (n + 1) → β) : ∑ i : Fin (n + 1), (-1 : ℤ) ^ (i : ℕ) •
      h.derivClass (fun j => e (i.removeNth x j)) (e (x i)) = 0 := by
    refine Lp.ext ((coeFn_sum_smul_toLp Finset.univ (fun i : Fin (n + 1) => (-1 : ℤ) ^ (i : ℕ)) _
      fun i => h.memLp_fderiv (fun j => e (i.removeNth x j)) (e (x i))).trans ?_)
    filter_upwards [Lp.coeFn_zero E 2 ν] with y hy
    rw [hy]
    have h₃ := translate_d η (fun j => e (x j)) (Quotient.out y)⁻¹
    rw [hη] at h₃
    exact (eq_zero_or_eq_zero_of_smul_eq_zero h₃.symm).resolve_left (by norm_num)
  simp only [h₂, map_zero, LinearMap.zero_apply, Finset.sum_const_zero] at h₁
  refine Eq.trans (Finset.sum_congr rfl fun z _ => ?_)
    ((eq_zero_or_eq_zero_of_smul_eq_zero h₁.symm).resolve_left (Nat.succ_ne_zero _))
  rw [formDelta_apply, Submodule.coe_neg, AddSubmonoidClass.coe_finset_sum, inner_neg_right,
    inner_sum, ← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun b _ => ?_
  rw [neg_eq_iff_eq_neg]
  exact h.inner_lieHom _ _ _

end IsSquareIntegrable

end MathlibExt.SquareIntegrableForms
