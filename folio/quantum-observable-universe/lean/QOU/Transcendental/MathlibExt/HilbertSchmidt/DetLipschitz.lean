/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.HilbertSchmidt.HadamardDet
import Mathlib.Analysis.Normed.Module.Alternating.Basic
import Mathlib.Analysis.SpecialFunctions.Exp

/-!
# `det (1 + X)` is Lipschitz in the columns of `X`

For an orthonormal basis `e` of a finite-dimensional inner product space and endomorphisms `X`, `Y`,

`‖det (1 + X) - det (1 + Y)‖ ≤ (∑ₖ ‖X eₖ - Y eₖ‖) · exp (∑ₖ (‖X eₖ‖ + ‖Y eₖ‖))`
(`norm_det_one_add_sub_le`).

Both determinants are `det_e` of the columns `eₖ + X eₖ` and `eₖ + Y eₖ`. Hadamard's inequality
(`norm_det_le_prod_norm`) bounds `det_e` by the product of the column norms with constant `1`, so
the telescoping bound for multilinear maps (`AlternatingMap.norm_image_sub_le_of_bound'`) applies.
A column `eⱼ + X eⱼ` has norm at most `1 + ‖X eⱼ‖ ≤ exp ‖X eⱼ‖`. The bound does not depend on the
dimension, which is what the passage from finite sections to the Fredholm determinant needs.

Archimedean step: T3 norm_det_one_add_sub_le

No `sorry`, no axiom, no empirical input.
-/

open scoped InnerProductSpace

namespace MathlibExt

variable {𝕜 V κ : Type*} [RCLike 𝕜] [NormedAddCommGroup V] [InnerProductSpace 𝕜 V]
  [Fintype κ] [DecidableEq κ]

theorem norm_det_one_add_sub_le (e : OrthonormalBasis κ 𝕜 V) (X Y : V →ₗ[𝕜] V) :
    ‖LinearMap.det (1 + X) - LinearMap.det (1 + Y)‖ ≤
      (∑ k, ‖X (e k) - Y (e k)‖) * Real.exp (∑ k, (‖X (e k)‖ + ‖Y (e k)‖)) := by
  have hdet : ∀ Z : V →ₗ[𝕜] V, LinearMap.det (1 + Z) = e.toBasis.det fun k => e k + Z (e k) :=
    fun Z => by
      have := e.toBasis.det_comp (1 + Z) e.toBasis
      rw [e.toBasis.det_self, mul_one] at this
      rw [← this]; congr 1
  rw [hdet, hdet]
  have hb := e.toBasis.det.norm_image_sub_le_of_bound' zero_le_one
    (fun m => by rw [one_mul]; exact norm_det_le_prod_norm e m)
    (fun k => e k + X (e k)) (fun k => e k + Y (e k))
  refine hb.trans ?_
  rw [one_mul, Finset.sum_mul]
  refine Finset.sum_le_sum fun i _ => ?_
  set a : κ → ℝ := fun k => ‖X (e k)‖ + ‖Y (e k)‖
  have hg : ∀ j, (if j = i then ‖(e i + X (e i)) - (e i + Y (e i))‖
        else max ‖e j + X (e j)‖ ‖e j + Y (e j)‖) ≤
      (if j = i then ‖X (e i) - Y (e i)‖ else 1) * Real.exp (a j) := by
    intro j
    by_cases hj : j = i
    · subst hj
      simp only [if_true, add_sub_add_left_eq_sub]
      exact le_mul_of_one_le_right (norm_nonneg _) (Real.one_le_exp (by positivity))
    · simp only [hj, if_false, one_mul]
      have h1 : ‖e j + X (e j)‖ ≤ 1 + ‖X (e j)‖ := by
        calc _ ≤ ‖e j‖ + ‖X (e j)‖ := norm_add_le _ _
          _ = _ := by rw [e.orthonormal.1 j]
      have h2 : ‖e j + Y (e j)‖ ≤ 1 + ‖Y (e j)‖ := by
        calc _ ≤ ‖e j‖ + ‖Y (e j)‖ := norm_add_le _ _
          _ = _ := by rw [e.orthonormal.1 j]
      have h3 := Real.add_one_le_exp (a j)
      refine max_le ?_ ?_
      · nlinarith [norm_nonneg (Y (e j)), norm_nonneg (X (e j))]
      · nlinarith [norm_nonneg (Y (e j)), norm_nonneg (X (e j))]
  calc ∏ j, (if j = i then ‖(e i + X (e i)) - (e i + Y (e i))‖
        else max ‖e j + X (e j)‖ ‖e j + Y (e j)‖)
      ≤ ∏ j, ((if j = i then ‖X (e i) - Y (e i)‖ else 1) * Real.exp (a j)) :=
        Finset.prod_le_prod₀ (fun j _ => by split_ifs <;> positivity) fun j _ => hg j
    _ = ‖X (e i) - Y (e i)‖ * Real.exp (∑ k, a k) := by
        rw [Finset.prod_mul_distrib, Finset.prod_ite_eq' Finset.univ i, if_pos (Finset.mem_univ _),
          Real.exp_sum]

end MathlibExt
