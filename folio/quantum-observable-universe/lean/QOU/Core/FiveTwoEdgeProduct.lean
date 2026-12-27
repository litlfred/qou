import QOU.Core.AngledGluingCount
import QOU.Core.AngledGluingProduct
import QOU.Core.FiveTwoAngleStructure

/-!
# The products around the edges for three tetrahedra of the same shape

The triangulation `ftGluing` of the `5₂` complement has three edges. If the three tetrahedra have the same shape `y`, a root of
`y³ − 2y² + 3y − 1` in a commutative ring, the product of the shape parameters is `1` around every edge.
-/

set_option autoImplicit false

namespace QOU.Core.FiveTwoAngleStructure

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.RileyIdealTriangulations

/-- One flag on each of the three edges. -/
def ftEdges : Fin 3 → Flag 3 := ![(0, 0, 1), (0, 0, 2), (0, 1, 3)]

theorem onDifferentEdges_ftEdges : OnDifferentEdges ftGluing ftEdges := by
  have hp : ∀ a, ftGluing.next^[![7, 6, 5] a] (ftEdges a) = ftEdges a := by decide
  have h7 : ∀ a, 0 < (![7, 6, 5] : Fin 3 → ℕ) a ∧ (![7, 6, 5] : Fin 3 → ℕ) a ≤ 7 := by decide
  have key : ∀ a b, a ≠ b → ∀ m : Fin 7, ftGluing.next^[m] (ftEdges a) ≠ ftEdges b ∧
      ftGluing.next^[m] (ftEdges a) ≠ flip (ftEdges b) := by decide
  have red : ∀ a m, ∃ k : Fin 7, ftGluing.next^[m] (ftEdges a) = ftGluing.next^[k] (ftEdges a) := fun a m =>
    ⟨⟨m % (![7, 6, 5] : Fin 3 → ℕ) a, (Nat.mod_lt _ (h7 a).1).trans_le (h7 a).2⟩,
      ((show Function.IsPeriodicPt ftGluing.next _ (ftEdges a) from hp a).iterate_mod_apply m).symm⟩
  intro a b hab
  constructor <;> intro hm <;> obtain ⟨m, hm⟩ := (mem_cycleFlags ftGluing_wellFormed).1 hm <;>
    obtain ⟨k, hk⟩ := red a m
  · exact (key a b hab k).1 (hk.symm.trans hm)
  · exact (key a b hab k).2 (hk.symm.trans hm)

/-- **The products around the edges** are `1` at every root `y` of the cubic. The units `u (i, c)` are the shape parameters
`y`, `1/(1 − y)` and `(y − 1)/y`. -/
theorem edgeProd_fiveTwo {R : Type*} [CommRing R] {y : R} {u : Fin 3 × Fin 3 → Rˣ} (h0 : ∀ i, (u (i, 0) : R) = y)
    (h1 : ∀ i, (u (i, 1) : R) * (1 - y) = 1) (h2 : ∀ i, (u (i, 2) : R) * y = y - 1)
    (hy : y ^ 3 - 2 * y ^ 2 + 3 * y - 1 = 0) (φ : Flag 3) (hφ : φ.2.1 ≠ φ.2.2) : edgeProd ftGluing u φ = 1 := by
  have ht : ∀ i, ∑ c, Additive.ofMul (u (i, c)) = Additive.ofMul (-1) := fun i => by
    rw [Fin.sum_univ_three]
    apply Additive.toMul.injective
    ext
    change (u (i, 0) : R) * u (i, 1) * u (i, 2) = -1
    rw [h0]
    linear_combination (u (i, 1) : R) * h2 i - h1 i
  have hs := (edge_equations_iff (x := fun x => Additive.ofMul (u x)) ht).2 ⟨by
    apply Additive.toMul.injective
    ext
    change (u (1, 0) : R) * u (1, 0) = u (0, 0) * u (2, 0)
    rw [h0, h0, h0], by
    apply Additive.toMul.injective
    ext
    change (u (1, 1) : R) = u (0, 2) * u (2, 2)
    -- both sides are `y² (1 − y)`-multiples of the same element
    refine ((u (1, 0)).isUnit.pow 2).mul_left_cancel (((h0 1 ▸ rfl : (u (1, 0) : R) ^ 2 = y ^ 2)) ▸ ?_)
    have a := h1 1; have b := h2 0; have c := h2 2
    have e : (1 - y) * (y ^ 2 * (u (1, 1) : R) - y ^ 2 * (u (0, 2) * u (2, 2))) = 0 := by
      linear_combination y ^ 2 * a - (1 - y) * (u (2, 2) : R) * y * b - (1 - y) * (y - 1) * c + hy
    have e2 := congrArg ((u (1, 1) : R) * ·) e
    simp only [mul_zero] at e2
    linear_combination e2 - (y ^ 2 * (u (1, 1) : R) - y ^ 2 * (u (0, 2) * u (2, 2))) * a⟩ φ hφ
  rw [edgeSum, cycleSum_eq_sum_range] at hs
  have h3 := congrArg Additive.toMul hs
  simp only [toMul_sum, toMul_add, toMul_ofMul, mul_neg, mul_one, neg_neg] at h3
  exact h3

end QOU.Core.FiveTwoAngleStructure
