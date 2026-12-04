import QOU.Transcendental.MassTheory.ComplexDilogReflectionExt
import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon
import QOU.Core.FiveTwoReflectionDischarged

/-!
# FiveTwoReflectionDischarged: the archimedean step

The algebraic part of this module lives in `QOU.Core.FiveTwoReflectionDischarged` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `sum_reflection_of_branch_at` (kept with it, because their statements or proofs are analytic or use it: `sum_reflection_of_branch_eq_at`, `sum_reflection_cLiTwoExt`, `roots_branch`, `sum_reflection`, `fiveTwo_sum_reflection`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 sum_reflection_of_branch_at
-/
namespace QOU.QBeta.FiveTwo

open Complex QOU.MathlibExt QOU.Archimedean

/-- **The reflection reduction, with the reflection identity needed only at the
roots.** Same conclusion as `sum_reflection_of_branch`, weaker hypothesis. -/
theorem sum_reflection_of_branch_at
    (Li : ℂ → ℂ) (y ε : Fin 3 → ℂ)
    (hrefl : ∀ j, Li (y j) + Li (1 - y j)
      = (Real.pi : ℂ) ^ 2 / 6 - Complex.log (y j) * Complex.log (1 - y j))
    (hbranch : ∀ j, 2 * Complex.log (y j) - 3 * Complex.log (1 - y j)
      = 2 * (Real.pi : ℂ) * I * ε j) :
    (∑ j, Li (y j)) + (∑ j, Li (1 - y j))
      = (Real.pi : ℂ) ^ 2 / 2 - (2 / 3) * ∑ j, Complex.log (y j) ^ 2
        + (2 * (Real.pi : ℂ) * I / 3) * ∑ j, ε j * Complex.log (y j) := by
  have per : ∀ j, Li (y j) + Li (1 - y j)
      = (Real.pi : ℂ) ^ 2 / 6 - (2 / 3) * Complex.log (y j) ^ 2
        + (2 * (Real.pi : ℂ) * I / 3) * (ε j * Complex.log (y j)) := by
    intro j
    have hk : Complex.log (1 - y j)
        = (2 * Complex.log (y j) - 2 * (Real.pi : ℂ) * I * ε j) / 3 := by
      linear_combination (-1 / 3 : ℂ) * hbranch j
    rw [hrefl j, hk]; ring
  simp only [Fin.sum_univ_three]
  linear_combination per 0 + per 1 + per 2

/-- The original (global-hypothesis) reduction is a special case of the local one. -/
theorem sum_reflection_of_branch_eq_at
    (Li : ℂ → ℂ) (y ε : Fin 3 → ℂ)
    (hrefl : ∀ z : ℂ, Li z + Li (1 - z)
      = (Real.pi : ℂ) ^ 2 / 6 - Complex.log z * Complex.log (1 - z))
    (hbranch : ∀ j, 2 * Complex.log (y j) - 3 * Complex.log (1 - y j)
      = 2 * (Real.pi : ℂ) * I * ε j) :
    (∑ j, Li (y j)) + (∑ j, Li (1 - y j))
      = (Real.pi : ℂ) ^ 2 / 2 - (2 / 3) * ∑ j, Complex.log (y j) ^ 2
        + (2 * (Real.pi : ℂ) * I / 3) * ∑ j, ε j * Complex.log (y j) :=
  sum_reflection_of_branch_at Li y ε (fun j => hrefl (y j)) hbranch

/-- **The reduction at `Li := cLiTwoExt`, `hrefl` discharged.** The reflection
hypothesis is replaced by the domain condition `yⱼ ∈ reflDomain`, which
`cLiTwoExt_reflection` turns into the identity. -/
theorem sum_reflection_cLiTwoExt (y ε : Fin 3 → ℂ)
    (hy : ∀ j, y j ∈ reflDomain)
    (hbranch : ∀ j, 2 * Complex.log (y j) - 3 * Complex.log (1 - y j)
      = 2 * (Real.pi : ℂ) * I * ε j) :
    (∑ j, cLiTwoExt (y j)) + (∑ j, cLiTwoExt (1 - y j))
      = (Real.pi : ℂ) ^ 2 / 2 - (2 / 3) * ∑ j, Complex.log (y j) ^ 2
        + (2 * (Real.pi : ℂ) * I / 3) * ∑ j, ε j * Complex.log (y j) :=
  sum_reflection_of_branch_at cLiTwoExt y ε (fun j => cLiTwoExt_reflection (hy j)) hbranch

end QOU.QBeta.FiveTwo

namespace QOU.QBeta.FiveTwoComplexPentagon

open Complex QOU.MathlibExt QOU.Archimedean QOU.QBeta.FiveTwo

namespace SaddleRoots

variable (S : SaddleRoots)

theorem roots_branch : ∀ j, 2 * Complex.log (S.roots j) - 3 * Complex.log (1 - S.roots j)
    = 2 * (Real.pi : ℂ) * I * eps j := by
  intro j
  fin_cases j
  · simp only [roots, eps]
    simp only [Fin.zero_eta, Matrix.cons_val_zero]
    linear_combination S.branch_upper
  · simp only [roots, eps]
    simp only [Fin.mk_one, Matrix.cons_val_one, Matrix.cons_val_zero]
    linear_combination S.branch_lower
  · simp only [roots, eps]
    simp only [Fin.reduceFinMk, Matrix.cons_val]
    linear_combination S.branch_real

/-- **The reflection reduction at the 5₂ saddle roots, unconditional.**

    Σⱼ Li₂(yⱼ) + Σⱼ Li₂(1−yⱼ)
      = π²/2 − (2/3)·Σⱼ log²yⱼ + (2πi/3)·(log a − log ā)

with `Li₂ = cLiTwoExt`, `(y₁,y₂,y₃) = (a, ā, t)`. Both former hypotheses of
`sum_reflection_of_branch` are now theorems: the reflection identity at each
root (`cLiTwoExt_reflection` + `roots_mem_reflDomain`) and the branch data
(`roots_branch`). -/
theorem sum_reflection :
    (cLiTwoExt S.a + cLiTwoExt ((starRingEnd ℂ) S.a) + cLiTwoExt (S.t : ℂ))
      + (cLiTwoExt (1 - S.a) + cLiTwoExt (1 - (starRingEnd ℂ) S.a)
          + cLiTwoExt (1 - (S.t : ℂ)))
      = (Real.pi : ℂ) ^ 2 / 2
        - (2 / 3) * (Complex.log S.a ^ 2 + Complex.log ((starRingEnd ℂ) S.a) ^ 2
            + Complex.log (S.t : ℂ) ^ 2)
        + (2 * (Real.pi : ℂ) * I / 3)
            * (Complex.log S.a - Complex.log ((starRingEnd ℂ) S.a)) := by
  have h := sum_reflection_cLiTwoExt S.roots eps S.roots_mem_reflDomain S.roots_branch
  simp only [Fin.sum_univ_three, roots, eps, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons] at h
  linear_combination h

end SaddleRoots

/-- **For the actual roots of `X³ − 2X² + 3X − 1`.** `SaddleRoots` is inhabited by
the real root from the intermediate value theorem and its conjugate pair, so the
reduction is a statement about the cubic itself. -/
theorem fiveTwo_sum_reflection :
    ∃ (t : ℝ) (a : ℂ), 0 < t ∧ t < 1 ∧ 0 < a.im
      ∧ (t : ℂ) ^ 3 - 2 * (t : ℂ) ^ 2 + 3 * (t : ℂ) - 1 = 0
      ∧ a ^ 3 - 2 * a ^ 2 + 3 * a - 1 = 0
      ∧ ((starRingEnd ℂ) a) ^ 3 - 2 * ((starRingEnd ℂ) a) ^ 2
          + 3 * ((starRingEnd ℂ) a) - 1 = 0
      ∧ (cLiTwoExt a + cLiTwoExt ((starRingEnd ℂ) a) + cLiTwoExt (t : ℂ))
        + (cLiTwoExt (1 - a) + cLiTwoExt (1 - (starRingEnd ℂ) a)
            + cLiTwoExt (1 - (t : ℂ)))
        = (Real.pi : ℂ) ^ 2 / 2
          - (2 / 3) * (Complex.log a ^ 2 + Complex.log ((starRingEnd ℂ) a) ^ 2
              + Complex.log (t : ℂ) ^ 2)
          + (2 * (Real.pi : ℂ) * I / 3)
              * (Complex.log a - Complex.log ((starRingEnd ℂ) a)) := by
  obtain ⟨t, h0, h1, hc⟩ := SaddleRoots.exists_real_root
  set S := SaddleRoots.ofRealRoot h0 h1 hc with hS
  have hst : S.t = t := rfl
  refine ⟨t, S.a, h0, h1, S.him, ?_, S.cubic_a, S.cubic_conj_a, ?_⟩
  · exact S.cubic_t
  · have h := S.sum_reflection
    rw [hst] at h
    exact h

end QOU.QBeta.FiveTwoComplexPentagon
