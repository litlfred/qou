import ToricConicOpt.RelaxedVertexRounding
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# The relaxed optimum of a one-constraint selection problem lies on a vertex or an edge

Candidates `i` have costs `c i` and values `x i` in a strictly ordered commutative ring. A point of
the linear relaxation is a family of weights `w i ≥ 0` with positive total `W` and
`∑ w i * x i ≥ 0`; its cost is `(∑ w i * c i) / W`.

`exists_vertex_or_edge` says that some feasible candidate, or the value-zero mixture on some edge
`[a, b]` with `x a < 0 < x b`, costs no more. All inequalities are cleared of the positive
denominators `W` and `x b - x a`.
-/

set_option autoImplicit false

open Finset

namespace QOU.Optimization.RelaxedVertexRounding

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
variable {ι : Type*}

/-- The case where the cost of the given point is zero. -/
theorem vertex_or_edge_of_zero (s : Finset ι) (c x w : ι → K) (hw : ∀ i ∈ s, 0 ≤ w i)
    (hW : 0 < ∑ i ∈ s, w i) (hx : 0 ≤ ∑ i ∈ s, w i * x i) (hc : ∑ i ∈ s, w i * c i = 0) :
    (∃ j ∈ s, 0 ≤ x j ∧ c j ≤ 0) ∨
      ∃ a ∈ s, ∃ b ∈ s, x a < 0 ∧ 0 < x b ∧ c a * x b - c b * x a ≤ 0 := by
  by_contra hcon
  push_neg at hcon
  obtain ⟨h1, h2⟩ := hcon
  have split : ∀ f : ι → K, ∑ i ∈ s, f i
      = ∑ i ∈ s with x i < 0, f i + ∑ i ∈ s with ¬ x i < 0, f i :=
    fun f => (sum_filter_add_sum_filter_not s (fun i => x i < 0) f).symm
  have hB : ∀ j ∈ s.filter (fun i => ¬ x i < 0), 0 ≤ w j * c j := fun j hj => by
    rw [mem_filter, not_lt] at hj
    exact mul_nonneg (hw j hj.1) (h1 j hj.1 hj.2).le
  -- the sum over all pairs
  have key : ∑ a ∈ s with x a < 0, ∑ b ∈ s with ¬ x b < 0, w a * w b * (c a * x b - c b * x a)
      = (∑ b ∈ s with ¬ x b < 0, w b * x b) * (∑ a ∈ s with x a < 0, w a * c a)
        - (∑ a ∈ s with x a < 0, w a * x a) * (∑ b ∈ s with ¬ x b < 0, w b * c b) := by
    rw [mul_comm (∑ b ∈ s with ¬ x b < 0, w b * x b), sum_mul_sum, sum_mul_sum, ← sum_sub_distrib]
    refine sum_congr rfl fun a _ => ?_
    rw [← sum_sub_distrib]
    exact sum_congr rfl fun b _ => by ring
  have hterm : ∀ a ∈ s.filter (fun i => x i < 0), ∀ b ∈ s.filter (fun i => ¬ x i < 0),
      0 ≤ c a * x b - c b * x a := fun a ha b hb => by
    rw [mem_filter] at ha hb
    rcases (not_lt.mp hb.2).eq_or_lt with h0 | h0
    · have := mul_nonneg (h1 b hb.1 h0.le).le (neg_nonneg.mpr ha.2.le)
      rw [← h0]; linarith
    · exact (h2 a ha.1 b hb.1 ha.2 h0).le
  rw [split] at hx hc hW
  have hBn : 0 ≤ ∑ b ∈ s with ¬ x b < 0, w b * c b := sum_nonneg hB
  have hle : ∑ a ∈ s with x a < 0, ∑ b ∈ s with ¬ x b < 0,
      w a * w b * (c a * x b - c b * x a) ≤ 0 := by
    rw [key]
    have := mul_nonneg hx hBn
    have e : ∑ a ∈ s with x a < 0, w a * c a = - ∑ b ∈ s with ¬ x b < 0, w b * c b := by linarith
    rw [e]; linarith
  have hnn : ∀ a ∈ s.filter (fun i => x i < 0), ∀ b ∈ s.filter (fun i => ¬ x i < 0),
      0 ≤ w a * w b * (c a * x b - c b * x a) := fun a ha b hb =>
    mul_nonneg (mul_nonneg (hw a (mem_filter.mp ha).1) (hw b (mem_filter.mp hb).1))
      (hterm a ha b hb)
  have hzero := (sum_eq_zero_iff_of_nonneg fun a ha => sum_nonneg (hnn a ha)).mp
    (le_antisymm hle (sum_nonneg fun a ha => sum_nonneg (hnn a ha)))
  by_cases hN : ∀ a ∈ s.filter (fun i => x i < 0), w a = 0
  · -- no weight on infeasible candidates
    have e0 : ∑ a ∈ s with x a < 0, w a * c a = 0 :=
      sum_eq_zero fun a ha => by rw [hN a ha, zero_mul]
    rw [e0, zero_add] at hc
    rw [sum_eq_zero hN, zero_add] at hW
    have hz := (sum_eq_zero_iff_of_nonneg hB).mp hc
    refine hW.ne' (sum_eq_zero fun b hb => ?_)
    have hb' := mem_filter.mp hb
    exact (mul_eq_zero.mp (hz b hb)).resolve_right (h1 b hb'.1 (not_lt.mp hb'.2)).ne'
  · push_neg at hN
    obtain ⟨a, ha, hwa⟩ := hN
    have ha' := mem_filter.mp ha
    have hneg : ∑ a ∈ s with x a < 0, w a * x a < 0 := by
      refine sum_neg' (fun i hi => ?_) ⟨a, ha, ?_⟩
      · have hi' := mem_filter.mp hi
        exact mul_nonpos_of_nonneg_of_nonpos (hw i hi'.1) hi'.2.le
      · exact mul_neg_of_pos_of_neg (lt_of_le_of_ne (hw a ha'.1) hwa.symm) ha'.2
    have hpos : 0 < ∑ b ∈ s with ¬ x b < 0, w b * x b := by linarith
    obtain ⟨b, hb, hbx⟩ := exists_ne_zero_of_sum_ne_zero hpos.ne'
    have hb' := mem_filter.mp hb
    have hxb : 0 < x b := lt_of_le_of_ne (not_lt.mp hb'.2) fun h => hbx (by rw [← h, mul_zero])
    have hwb : w b ≠ 0 := fun h => hbx (by rw [h, zero_mul])
    have h3 := (sum_eq_zero_iff_of_nonneg (hnn a ha)).mp (hzero a ha) b hb
    exact (h2 a ha'.1 b hb'.1 ha'.2 hxb).ne'
      ((mul_eq_zero.mp h3).resolve_left (mul_ne_zero hwa hwb))

/-- **The relaxed optimum lies on a vertex or an edge.** For every feasible point `w` of the
relaxation there is a feasible candidate `j` that costs no more, or an edge `[a, b]` with
`x a < 0 < x b` whose value-zero mixture costs no more. -/
theorem exists_vertex_or_edge (s : Finset ι) (c x w : ι → K) (hw : ∀ i ∈ s, 0 ≤ w i)
    (hW : 0 < ∑ i ∈ s, w i) (hx : 0 ≤ ∑ i ∈ s, w i * x i) :
    (∃ j ∈ s, 0 ≤ x j ∧ c j * ∑ i ∈ s, w i ≤ ∑ i ∈ s, w i * c i) ∨
      ∃ a ∈ s, ∃ b ∈ s, x a < 0 ∧ 0 < x b ∧
        (c a * x b - c b * x a) * ∑ i ∈ s, w i ≤ (x b - x a) * ∑ i ∈ s, w i * c i := by
  have h0 : ∑ i ∈ s, w i * (c i * (∑ i ∈ s, w i) - ∑ i ∈ s, w i * c i) = 0 := by
    simp only [mul_sub, sum_sub_distrib, ← mul_assoc, ← sum_mul]
    ring
  rcases vertex_or_edge_of_zero s (fun i => c i * (∑ i ∈ s, w i) - ∑ i ∈ s, w i * c i) x w hw hW
    hx h0 with ⟨j, hj, h1, h2⟩ | ⟨a, ha, b, hb, h1, h2, h3⟩
  · exact Or.inl ⟨j, hj, h1, by linarith⟩
  · exact Or.inr ⟨a, ha, b, hb, h1, h2, by linarith⟩

omit [IsStrictOrderedRing K] in
/-- **Rounding a relaxed vertex**, every item of `prop:relaxed-vertex-rounding`: (1) the identity between the two
numerators, (2) the mixture with value zero, (3) slopes decide, (4) and (5) the margin criterion, (6) the relaxed optimum
lies on a candidate or an edge. -/
theorem relaxed_vertex_rounding [IsStrictOrderedRing K] :
    (∀ ca xa cb xb : K, crossValNum ca xa cb xb = ca * (xb - xa) - xa * slopeNum ca cb) ∧
    (∀ ca xa cb xb : K, xa < 0 → 0 < xb → 0 < xb ∧ xb < xb - xa ∧ xb * xa + (xb - xa - xb) * xb = 0 ∧
      xb * ca + (xb - xa - xb) * cb = crossValNum ca xa cb xb) ∧
    (∀ ca xa cb xb cj xj : K, xa < 0 → 0 < xb → 0 < xj →
      (crossValNum ca xa cb xb * (xj - xa) ≤ crossValNum ca xa cj xj * (xb - xa) ↔
        slopeNum ca cb * (xj - xa) ≤ slopeNum ca cj * (xb - xa))) ∧
    (∀ ca xa cb xb cj xj X δ : K, xa < 0 → 0 < xb → 0 < xj → xj ≤ X → ca < cb → cb + δ ≤ cj →
      (cb - ca) * (X - xb) ≤ δ * (xb - xa) →
      slopeNum ca cb * (xj - xa) ≤ slopeNum ca cj * (xb - xa) ∧
        crossValNum ca xa cb xb * (xj - xa) ≤ crossValNum ca xa cj xj * (xb - xa)) ∧
    ∀ (s : Finset ι) (c x w : ι → K), (∀ i ∈ s, 0 ≤ w i) → 0 < ∑ i ∈ s, w i → 0 ≤ ∑ i ∈ s, w i * x i →
      (∃ j ∈ s, 0 ≤ x j ∧ c j * ∑ i ∈ s, w i ≤ ∑ i ∈ s, w i * c i) ∨
        ∃ a ∈ s, ∃ b ∈ s, x a < 0 ∧ 0 < x b ∧
          crossValNum (c a) (x a) (c b) (x b) * ∑ i ∈ s, w i ≤ (x b - x a) * ∑ i ∈ s, w i * c i :=
  ⟨crossVal_eq, mixture, fun _ _ _ _ _ _ => crossVal_le_iff_slope_le,
    fun _ _ _ _ _ _ _ _ h1 h2 h3 h4 h5 h6 h7 =>
      ⟨slope_le_of_margin h1 h2 h3 h4 h5 h6 h7, crossVal_le_of_margin h1 h2 h3 h4 h5 h6 h7⟩,
    exists_vertex_or_edge⟩

end QOU.Optimization.RelaxedVertexRounding
