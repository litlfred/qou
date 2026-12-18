/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Analysis.Convex.Basic
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Algebra.BigOperators.Fin

/-!
# Hyperbolic neighbourhoods in the upper half-space

In the upper half-space `x₂ > 0`, put

  `hypNbhd c x = {y | |x − y|² < c · x₂ · y₂}`.

This is the hyperbolic ball about `x`, because `cosh d(x, y) = 1 + |x − y|² / (2 x₂ y₂)`.
It is written without `cosh` as a polynomial inequality, with the size `c > 0`. These are
the neighbourhoods `N` of the covering theorem
`QOU.Archimedean.IdealPoincareGlobalStep.bijective_of_uniform_sections` on `ℍ³`:

* each is open and contains its centre;
* `y ∈ hypNbhd c x ↔ x ∈ hypNbhd c y`, since the defining inequality is symmetric;
* each is convex: `|x − y|² − c x₂ y₂` is a convex quadratic in `y`. So any two of them
  meet in a convex set, which is preconnected;
* every point of `hypNbhd c x` has positive height `y₂ > 0`;
* larger `c` gives larger sets.

Archimedean step: T3 hypNbhd_props

-- Ref: [ratcliffe] §4.6 (the upper half-space model and its metric)
-/

namespace QOU.Archimedean.IdealPoincareGlobalStep

/-- The hyperbolic neighbourhood of size `c` about `x` in the upper half-space. -/
def hypNbhd (c : ℝ) (x : Fin 3 → ℝ) : Set (Fin 3 → ℝ) :=
  {y | ∑ i, (x i - y i) ^ 2 < c * x 2 * y 2}

/-- **Properties of the hyperbolic neighbourhoods.** For `c > 0` and `x₂ > 0`: `hypNbhd c x`
is open, contains `x`, is convex and lies in the upper half-space; membership is
symmetric; and the sets grow with `c`. -/
theorem hypNbhd_props (c : ℝ) (x : Fin 3 → ℝ) (hc : 0 < c) (hx : 0 < x 2) :
    IsOpen (hypNbhd c x) ∧ x ∈ hypNbhd c x ∧ Convex ℝ (hypNbhd c x) ∧
      (∀ y ∈ hypNbhd c x, 0 < y 2) ∧ (∀ y, y ∈ hypNbhd c x ↔ x ∈ hypNbhd c y) ∧
      (∀ c', c ≤ c' → hypNbhd c x ⊆ hypNbhd c' x) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact isOpen_lt (by fun_prop) (by fun_prop)
  · simp only [hypNbhd, Set.mem_setOf_eq, sub_self, Fin.sum_univ_three]
    norm_num
    positivity
  · intro a ha b hb t u ht hu htu
    simp only [hypNbhd, Set.mem_setOf_eq, Fin.sum_univ_three, Pi.add_apply,
      Pi.smul_apply, smul_eq_mul] at ha hb ⊢
    have hu' : u = 1 - t := by linarith
    subst hu'
    nlinarith [mul_nonneg ht hu, sq_nonneg (a 0 - b 0), sq_nonneg (a 1 - b 1),
      sq_nonneg (a 2 - b 2), mul_nonneg (mul_nonneg ht hu) (sq_nonneg (a 0 - b 0)),
      mul_nonneg (mul_nonneg ht hu) (sq_nonneg (a 1 - b 1)),
      mul_nonneg (mul_nonneg ht hu) (sq_nonneg (a 2 - b 2)), mul_le_mul_of_nonneg_left ha.le ht,
      mul_le_mul_of_nonneg_left hb.le hu]
  · intro y hy
    simp only [hypNbhd, Set.mem_setOf_eq] at hy
    have h0 : 0 ≤ ∑ i, (x i - y i) ^ 2 := Finset.sum_nonneg fun i _ => sq_nonneg _
    have h1 : 0 < c * x 2 * y 2 := lt_of_le_of_lt h0 hy
    exact pos_of_mul_pos_right h1 (mul_pos hc hx).le
  · intro y
    simp only [hypNbhd, Set.mem_setOf_eq, Fin.sum_univ_three]
    constructor <;> intro h <;> nlinarith [h]
  · intro c' hcc' y hy
    simp only [hypNbhd, Set.mem_setOf_eq] at hy ⊢
    have h0 : 0 ≤ ∑ i, (x i - y i) ^ 2 := Finset.sum_nonneg fun i _ => sq_nonneg _
    have hy2 : 0 < y 2 := pos_of_mul_pos_right (lt_of_le_of_lt h0 hy) (mul_pos hc hx).le
    calc ∑ i, (x i - y i) ^ 2 < c * x 2 * y 2 := hy
      _ ≤ c' * x 2 * y 2 := by gcongr

end QOU.Archimedean.IdealPoincareGlobalStep
