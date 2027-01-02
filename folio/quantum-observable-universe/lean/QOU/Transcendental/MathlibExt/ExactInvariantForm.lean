import QOU.Transcendental.MathlibExt.ExactInvariantForm.InnerDerivClassConst

/-!
# An invariant form with a square-integrable primitive is zero

Let `Λ` be a subgroup of the units `Aˣ` of a real Banach algebra of finite dimension with a
continuous involution, and `ν` an invariant finite measure on `Aˣ/Λ`.  Let `ξ` be a form on the cone
of the elements `g g*` that is invariant under `Λ` and square-integrable modulo `Λ` with its first
derivatives.  The integral over `Aˣ/Λ` of a derivative of a component of `ξ` along `Aˣ` is zero.  So
if `dξ` is invariant under `Aˣ`, it is zero.

* `SquareIntegrableForms.IsSquareIntegrable.inner_derivClass_const`: the integrals of the
  derivatives.
* `SquareIntegrableForms.IsSquareIntegrable.d_eq_zero`: the statement above.

Archimedean step: T3 `SquareIntegrableForms.IsSquareIntegrable.d_eq_zero`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory SmoothForms HermitianSquares SmoothVectors HomogeneousRepresentation
open scoped Topology ContDiff ENNReal InnerProductSpace

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [MeasurableSpace A] [BorelSpace A] {Λ : Subgroup Aˣ} [MeasurableSpace (Aˣ ⧸ Λ)]
  [BorelSpace (Aˣ ⧸ Λ)] [MeasurableSMul Aˣ (Aˣ ⧸ Λ)] {ν : Measure (Aˣ ⧸ Λ)} [IsFiniteMeasure ν]
  [SMulInvariantMeasure Aˣ (Aˣ ⧸ Λ) ν] {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [StarRing A] [StarModule ℝ A] [ContinuousStar A] {n : ℕ} [CompleteSpace E]

namespace IsSquareIntegrable

variable {ξ : smoothForms E (cone A) n} (h : IsSquareIntegrable Λ ν ξ)
include h

/-- **An invariant form that is the differential of a square-integrable form is zero.** -/
theorem d_eq_zero (hν : ν ≠ 0)
    (hξ : d ξ ∈ ((action A).formsρ (1 : Aˣ →* (E →L[ℝ] E)) (n + 1)).invariants) : d ξ = 0 := by
  have h₁ (g : Aˣ) (v : Fin (n + 1) → Herm A) : translate (d ξ).1 v g = (d ξ).1 1 v := by
    have h₂ := (action A).formsρ_apply (1 : Aˣ →* (E →L[ℝ] E)) g⁻¹ (d ξ) one_mem_squares
    rw [hξ g⁻¹] at h₂
    refine Eq.trans ?_ (congrArg (fun w : Herm A [⋀^Fin (n + 1)]→L[ℝ] E => w v) h₂).symm
    have h₃ : fderiv ℝ ((action A).act g) 1 = sandwich (g : A) (star (g : A)) :=
      (sandwich (g : A) (star (g : A)) : Herm A →L[ℝ] Herm A).fderiv
    rw [inv_inv, h₃]
    rfl
  have h₂ (v : Fin (n + 1) → Herm A) : (d ξ).1 1 v = 0 := by
    let w := (d ξ).1 1 v
    have h₃ : ∑ i : Fin (n + 1), (-1 : ℤ) ^ (i : ℕ) • h.derivClass (i.removeNth v) (v i) =
        Lp.const 2 ν ((2 : ℝ) • w) := by
      refine Lp.ext ((coeFn_sum_smul_toLp Finset.univ (fun i : Fin (n + 1) => (-1 : ℤ) ^ (i : ℕ)) _
        fun i => h.memLp_fderiv (i.removeNth v) (v i)).trans ?_)
      filter_upwards [Lp.coeFn_const 2 ν ((2 : ℝ) • w)] with y hy
      rw [hy]
      have h₄ := translate_d ξ v (Quotient.out y)⁻¹
      rw [h₁] at h₄
      change _ = (2 : ℝ) • (d ξ).1 1 v
      rw [h₄, smul_smul, mul_inv_cancel₀ (two_ne_zero' ℝ), one_smul]
      rfl
    have h₄ : ⟪Lp.const 2 ν ((2 : ℝ) • w), Lp.const 2 ν ((2 : ℝ) • w)⟫_ℝ = 0 := by
      nth_rw 1 [← h₃]
      rw [sum_inner]
      refine Finset.sum_eq_zero fun i _ => ?_
      rw [← Int.cast_smul_eq_zsmul ℝ, real_inner_smul_left, h.inner_derivClass_const, mul_zero]
    have : NeZero ν := ⟨hν⟩
    have h₅ := (Lp.coeFn_const 2 ν ((2 : ℝ) • w)).symm.trans
      ((congrArg (fun F : Lp E 2 ν => (F : Aˣ ⧸ Λ → E))
          (inner_self_eq_zero.1 h₄)).eventuallyEq.trans
        (Lp.coeFn_zero E 2 ν))
    obtain ⟨y, hy⟩ := h₅.exists
    exact (eq_zero_or_eq_zero_of_smul_eq_zero hy).resolve_left two_ne_zero
  refine (action A).eq_of_apply_eq _ one_mem_squares (fun x hx => action_transitive x hx) hξ
    (Submodule.zero_mem _) (ContinuousAlternatingMap.ext h₂)

end IsSquareIntegrable

end MathlibExt.SquareIntegrableForms
