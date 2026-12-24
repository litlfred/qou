import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

set_option autoImplicit false

/-!
# QOU.Core.Cech.SquaredLength — squared length and the midpoint estimate

The squared Euclidean length `e2 v = ∑ vᵢ²` over an ordered commutative ring, the parallelogram
identity for a midpoint (`apollonius`: `m` is given by `2m = a + b`, so no division is needed), and
the coordinate bound `|vᵢ| ≤ r` from `e2 v ≤ r²`. Used by
`QOU.Transcendental.BraidKnotOctonion.CechSubdivMesh` with `K = ℝ`. No `sorry`, no axiom, no
empirical input.

Archimedean step: none.
-/

namespace CentralExtension.Cech.PL

variable {n : ℕ}

section Ring

variable {K : Type*} [CommRing K]

/-- Squared Euclidean length. -/
def e2 (v : Fin n → K) : K := ∑ i, v i ^ 2

theorem e2_sub_comm (u v : Fin n → K) : e2 (u - v) = e2 (v - u) := by
  unfold e2; congr 1; funext i; simp only [Pi.sub_apply]; ring

theorem e2_self (u : Fin n → K) : e2 (u - u) = 0 := by simp [e2]

/-- **Apollonius**, for a midpoint `m` given by `2m = a + b`. -/
theorem apollonius (a b c m : Fin n → K) (hm : ∀ i, 2 * m i = a i + b i) :
    4 * e2 (m - c) = 2 * e2 (a - c) + 2 * e2 (b - c) - e2 (a - b) := by
  unfold e2
  simp only [Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  simp only [Pi.sub_apply]
  linear_combination (2 * m i + a i + b i - 4 * c i) * hm i

theorem e2_half (a b m : Fin n → K) (hm : ∀ i, 2 * m i = a i + b i) :
    4 * e2 (m - a) = e2 (a - b) := by
  rw [apollonius a b a m hm, e2_self, e2_sub_comm b a]; ring

end Ring

section Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

theorem e2_nonneg (v : Fin n → K) : 0 ≤ e2 v := Finset.sum_nonneg fun _ _ => sq_nonneg _

theorem sq_le_e2 (v : Fin n → K) (i : Fin n) : v i ^ 2 ≤ e2 v :=
  Finset.single_le_sum (f := fun j => v j ^ 2) (fun _ _ => sq_nonneg _) (Finset.mem_univ i)

/-- Coordinate bound from squared Euclidean length without square roots. -/
theorem abs_le_of_e2_le {r : K} (hr : 0 ≤ r) (v : Fin n → K) (hv : e2 v ≤ r ^ 2) (i : Fin n) :
    |v i| ≤ r :=
  abs_le_of_sq_le_sq ((sq_le_e2 v i).trans hv) hr

/-- The midpoint of a long edge is close: if `|a-c|², |b-c|² ≤ M` and `9M < 10|a-b|²`, then
`10|m-c|² ≤ 9M`. -/
theorem e2_mid_le {M : K} (a b c m : Fin n → K) (hm : ∀ i, 2 * m i = a i + b i)
    (hM : 0 ≤ M) (ha : e2 (a - c) ≤ M) (hb : e2 (b - c) ≤ M) (hl : 9 * M < 10 * e2 (a - b)) :
    10 * e2 (m - c) ≤ 9 * M := by
  have h := apollonius a b c m hm
  linarith

end Ordered

end CentralExtension.Cech.PL
