import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE.IsFundSolContinuousOn
import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE
import Mathlib.Analysis.ODE.PicardLindelof
import Mathlib.Analysis.ODE.Gronwall
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Normed.Operator.Mul

/-!
# `LinearODE`, step 10 of 11: `IsFundSol.exists_inverse`

Split from `QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 IsFundSol.exists_inverse
-/


open Set NNReal

namespace KZHolonomy

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormOneClass A]


omit [NormOneClass A] in
/-- Two-sided inverse of the fundamental solution: `L U = U L = 1` where `L' = -(L X)`. -/
theorem IsFundSol.exists_inverse {X U : ℝ → A} (hX : ContinuousOn X (Icc 0 1))
    (hU : IsFundSol X U) :
    ∃ L : ℝ → A, ∀ t ∈ Icc (0:ℝ) 1, L t * U t = 1 ∧ U t * L t = 1 := by
  obtain ⟨L, hL0, hL⟩ := clm_exists (B := fun t => -((ContinuousLinearMap.mul ℝ A).flip (X t)))
    (continuousOn_mulRight hX).neg (1 : A)
  simp only [ContinuousLinearMap.neg_apply, ContinuousLinearMap.flip_apply,
    ContinuousLinearMap.mul_apply'] at hL
  refine ⟨L, fun t ht => ⟨?_, ?_⟩⟩
  · -- `(L U)' = 0`
    have hP : ∀ τ ∈ Icc (0:ℝ) 1,
        HasDerivWithinAt (fun τ => L τ * U τ) ((fun _ => (0:A)) τ * (L τ * U τ)) (Icc 0 1) τ := by
      intro τ hτ
      refine ((hL τ hτ).mul (hU.2 τ hτ)).congr_deriv ?_
      simp only [zero_mul]
      rw [neg_mul, ← mul_assoc, mul_assoc (L τ), neg_add_cancel]
    have h1 : ∀ τ ∈ Icc (0:ℝ) 1,
        HasDerivWithinAt (fun _ => (1:A)) ((fun _ => (0:A)) τ * 1) (Icc 0 1) τ := by
      intro τ _
      simpa using hasDerivWithinAt_const τ (Icc (0:ℝ) 1) (1:A)
    have := linear_eqOn_of_hasDerivWithinAt (X := fun _ => (0:A)) continuousOn_const hP h1
      (by simp [hL0, hU.1]) ht
    simpa using this
  · -- `Z = U L` solves `Z' = X Z - Z X`
    let B : ℝ → A →L[ℝ] A := fun τ =>
      ContinuousLinearMap.mul ℝ A (X τ) - (ContinuousLinearMap.mul ℝ A).flip (X τ)
    have hB : ContinuousOn B (Icc 0 1) := (continuousOn_mulLeft hX).sub (continuousOn_mulRight hX)
    have hBapp : ∀ τ (z : A), B τ z = X τ * z - z * X τ := by
      intro τ z
      simp [B]
    have hZ : ∀ τ ∈ Icc (0:ℝ) 1,
        HasDerivWithinAt (fun τ => U τ * L τ) (B τ (U τ * L τ)) (Icc 0 1) τ := by
      intro τ hτ
      refine ((hU.2 τ hτ).mul (hL τ hτ)).congr_deriv ?_
      rw [hBapp, mul_neg, mul_assoc, ← mul_assoc (U τ) (L τ) (X τ)]
      abel
    have h1 : ∀ τ ∈ Icc (0:ℝ) 1,
        HasDerivWithinAt (fun _ => (1:A)) (B τ 1) (Icc 0 1) τ := by
      intro τ _
      rw [hBapp, mul_one, one_mul, sub_self]
      exact hasDerivWithinAt_const τ (Icc (0:ℝ) 1) (1:A)
    have := clm_eqOn_of_hasDerivWithinAt hB hZ h1 (by simp [hL0, hU.1]) ht
    simpa using this


end KZHolonomy
