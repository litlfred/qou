/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Chapoton's q-Ehrhart polynomials: the key identity, segments and boxes (cited-result ladder)

Owner (2026-12-04): "make sure all q-tetrahedra … lean of results associated to each paper using proper
skills". Sources (owner upload, library entries from PR #11376):
* F. Chapoton, *q-analogues of Ehrhart polynomials*, library `arxiv-1301.1844v2`.
* M. Beck, T. Kunze, *A closer look at Chapoton's q-Ehrhart polynomials*, library `arxiv-2505.22900v2`.
* J. S. Kim, U-K. Song, *On the Newton polygons of q-Ehrhart polynomials* (proof of Chapoton's
  conjecture), library `arxiv-1704.05621v2`.

Unbalanced `q`-integer `[n]_q = 1 + q + ⋯ + q^(n-1)` throughout. Everything is over a `CommRing`.

Ladder status (cited-result escalation):
* Chapoton eq. (10), `(1 + (q − 1) x)|_{x=[n]_q} = q^n`: **proved** (`one_add_mul_qint`).
* Chapoton Thm 2.1 for a lattice segment `[a, b]` with `λ = id` (positivity `0 ≤ a`, genericity `a < b`):
  **proved** (`chapoton_segment`), with an explicit `L ∈ ℤ[q][x]` of degree `b`; and for boxes, by
  product (`chapoton_box`). This is the case the q-ILP uses (`computations/probes/q_ilp/`).
* Beck–Kunze Thm 2 (Brion vertex form) for a segment, denominator cleared: **proved**
  (`beckKunze_segment_cleared`); its leading term comes from the `λ`-maximal vertex `b` (their Cor. 5).
* Kim–Song Prop. 2.2 for the one-element poset (order polytope `[0, 1]`): **proved** as an instance
  (`kimSong_one_element`).
* The general statements are **proved** elsewhere: Chapoton Thm 2.1 and Beck–Kunze Thm 2 for every
  lattice polytope in `MathlibExt/QEhrhartPolynomial.lean` (`chapoton`, `beckKunze`), and Kim–Song
  Prop. 2.2 for every poset in `MathlibExt/OrderPolytopeQEhrhart.lean` (`kimSong`).
* Chapoton Thm 2.5 (reciprocity), Beck–Kunze Thm 3 (poles, by primitive edge vectors) and Kim–Song
  Thm 2.5 (Newton polygon) are not stated in Lean and stay claim nodes.

No `sorry`, no axiom.
-/

namespace QOU.MassTheory.QEhrhart

open Finset

variable {R : Type*} [CommRing R]

/-- Unbalanced `q`-integer `[n]_q = ∑_{i<n} q^i`. -/
def qint (q : R) (n : ℕ) : R := ∑ i ∈ range n, q ^ i

/-- **Chapoton eq. (10).** `1 + (q − 1)[n]_q = q^n`.

Cited result: arxiv-1301.1844v2#equation:10 -/
theorem one_add_mul_qint (q : R) (n : ℕ) : 1 + (q - 1) * qint q n = q ^ n := by
  unfold qint
  rw [mul_comm, geom_sum_mul]
  ring

/-- `[n c]_q = [n]_q · ∑_{i<c} (q^n)^i`. -/
theorem qint_mul (q : R) (n c : ℕ) : qint q (n * c) = qint q n * ∑ i ∈ range c, (q ^ n) ^ i := by
  induction c with
  | zero => simp [qint]
  | succ c ih =>
    rw [show n * (c + 1) = n * c + n by ring, Finset.sum_range_succ, mul_add, ← ih]
    unfold qint
    rw [Finset.sum_range_add]
    congr 1
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [pow_add, ← pow_mul]; ring

/-- The weighted lattice-point count of the dilated segment `n · [a, b]` with weight `q^j`:
`W(n[a,b], q) = ∑_{j = na}^{nb} q^j`. -/
def segmentWeight (q : R) (a b n : ℕ) : R := ∑ j ∈ Ico (n * a) (n * b + 1), q ^ j

/-- Chapoton's polynomial for the segment `[a, a + c]`, in the variable `x`:
`L(x) = (1 + (q−1)x)^a · (1 + q x ∑_{i<c} (1 + (q−1)x)^i)`. Integer coefficients in `q`, degree `a + c`. -/
def segmentL (q : R) (a c : ℕ) (x : R) : R :=
  (1 + (q - 1) * x) ^ a * (1 + q * x * ∑ i ∈ range c, (1 + (q - 1) * x) ^ i)

/-- **Chapoton Thm 2.1, segment case.** For every dilation `n`, `L([n]_q) = W(n[a, a+c], q)`.

Cited result: arxiv-1301.1844v2#theorem:2.1 (part; missing:
lattice polytopes other than a segment) -/
theorem chapoton_segment (q : R) (a c n : ℕ) :
    segmentL q a c (qint q n) = segmentWeight q a (a + c) n := by
  unfold segmentL segmentWeight
  simp_rw [one_add_mul_qint, ← pow_mul]
  -- ∑_{j=na}^{n(a+c)} q^j = q^{na} · (1 + q [n c]_q)
  have hshift : ∑ j ∈ Ico (n * a) (n * (a + c) + 1), q ^ j
      = q ^ (n * a) * ∑ j ∈ range (n * c + 1), q ^ j := by
    rw [show n * (a + c) + 1 = n * a + (n * c + 1) by ring, Finset.sum_Ico_eq_sum_range,
      show n * a + (n * c + 1) - n * a = n * c + 1 by omega, Finset.mul_sum]
    refine Finset.sum_congr rfl fun j _ => by rw [pow_add]
  rw [hshift]
  congr 1
  have hm := qint_mul q n c
  simp_rw [← pow_mul] at hm
  rw [Finset.sum_range_succ', pow_zero, add_comm, mul_assoc, ← hm]
  congr 1
  unfold qint
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun j _ => by ring

/-- **Box case (product).** The weight of a product of segments is the product of segment weights, so
the q-Ehrhart polynomial of a box is the product of segment polynomials. Stated for two factors;
iterate for more. -/
theorem chapoton_box (q₁ q₂ : R) (a₁ c₁ a₂ c₂ n : ℕ) :
    segmentL q₁ a₁ c₁ (qint q₁ n) * segmentL q₂ a₂ c₂ (qint q₂ n)
      = ∑ p ∈ Ico (n * a₁) (n * (a₁ + c₁) + 1) ×ˢ Ico (n * a₂) (n * (a₂ + c₂) + 1),
          q₁ ^ p.1 * q₂ ^ p.2 := by
  rw [chapoton_segment, chapoton_segment, segmentWeight, segmentWeight, Finset.sum_mul_sum,
    Finset.sum_product]

/-- **Beck–Kunze Thm 2, segment case, denominators cleared.** With `y = 1 + (q − 1)x`,
`(1 − q) L(x) = y^a − q · y^(a+c)`: the Brion vertex form `ρ_a y^a + ρ_b y^b` with
`ρ_a = 1/(1−q)`, `ρ_b = −q/(1−q)`. The leading term in `x` comes from the `λ`-maximal vertex
`b = a + c` (Beck–Kunze Cor. 5).

Cited result: arxiv-2505.22900v2#theorem:2 (part; missing: polytopes other than a segment) -/
theorem beckKunze_segment_cleared (q x : R) (a c : ℕ) :
    (1 - q) * segmentL q a c x = (1 + (q - 1) * x) ^ a - q * (1 + (q - 1) * x) ^ (a + c) := by
  unfold segmentL
  have hg : (1 - q) * (x * ∑ i ∈ range c, (1 + (q - 1) * x) ^ i) = 1 - (1 + (q - 1) * x) ^ c := by
    have := geom_sum_mul (1 + (q - 1) * x) c
    linear_combination (-1 : R) * this
  rw [pow_add]
  linear_combination (1 + (q - 1) * x) ^ a * q * hg

/-- **Kim–Song Prop. 2.2 for the one-element poset.** The order polytope is `[0, 1]`, and the
formula gives `E(x) = 1 + q x`; this equals Chapoton's segment polynomial for `a = 0, c = 1`.

Cited result: arxiv-1704.05621v2#proposition:2.2 (part; missing:
posets with more than one element) -/
theorem kimSong_one_element (q x : R) : segmentL q 0 1 x = 1 + q * x := by
  simp [segmentL]

end QOU.MassTheory.QEhrhart
