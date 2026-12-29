import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Tactic.FieldSimp
import Mathlib.Topology.Algebra.Polynomial
import Mathlib.Topology.Order.IntermediateValue
import QOU.RealAlgebraic.Definable

/-!
# The real line satisfies the elimination hypotheses

`QOU.RealAlgebraic.Definable` proves the Tarski–Seidenberg theorem over an ordered commutative ring
with the properties `OrderedLine`. This file supplies them for `ℝ`: the intermediate value theorem,
the monotonicity criterion, and the piecewise linear moves (`bend`). The consequence is that a
definable subset of the real line is open and closed up to finitely many points.

Source: Bochnak, Coste, Roy, *Real Algebraic Geometry*, Proposition 2.1.7.

Archimedean step: T3 `exists_finite_isOpen_diff`
-/

open Polynomial

namespace QOU.RealAlgebraic

/-- The piecewise linear map that fixes everything outside `(c, d)` and sends `u` to `v`. -/
noncomputable def bend (c d u v x : ℝ) : ℝ :=
  if x ≤ c then x else if x ≤ u then c + (x - c) * ((v - c) / (u - c))
  else if x < d then d - (d - x) * ((d - v) / (d - u)) else x

/-- `ℝ` has the four properties used in the elimination. -/
instance realLine : Fact (OrderedLine ℝ) := by
  have bend_bend : ∀ {c d u v : ℝ}, c < u → u < d → c < v → v < d → ∀ x,
      bend c d v u (bend c d u v x) = x := by
    intro c d u v hu hu' hv hv' x
    have a1 : 0 < u - c := sub_pos.2 hu
    have a2 : 0 < d - u := sub_pos.2 hu'
    have a3 : 0 < v - c := sub_pos.2 hv
    have a4 : 0 < d - v := sub_pos.2 hv'
    by_cases h1 : x ≤ c
    · simp [bend, h1]
    have h1' : 0 < x - c := by linarith [not_le.1 h1]
    by_cases h2 : x ≤ u
    · have e : bend c d u v x = c + (x - c) * ((v - c) / (u - c)) := by simp [bend, h1, h2]
      have p1 : 0 < (x - c) * ((v - c) / (u - c)) := by positivity
      have p2 : (x - c) * ((v - c) / (u - c)) ≤ v - c := by
        rw [← mul_div_assoc, div_le_iff₀ a1, mul_comm]
        exact mul_le_mul_of_nonneg_left (by linarith) a3.le
      rw [e, bend, if_neg (by linarith), if_pos (by linarith)]
      field_simp
      ring
    by_cases h3 : x < d
    · have e : bend c d u v x = d - (d - x) * ((d - v) / (d - u)) := by simp [bend, h1, h2, h3]
      have h4 : 0 < d - x := by linarith
      have p1 : 0 < (d - x) * ((d - v) / (d - u)) := by positivity
      have p2 : (d - x) * ((d - v) / (d - u)) < d - v := by
        rw [← mul_div_assoc, div_lt_iff₀ a2, mul_comm]
        exact mul_lt_mul_of_pos_left (by linarith [not_le.1 h2]) a4
      rw [e, bend, if_neg (by linarith), if_neg (by linarith), if_pos (by linarith)]
      field_simp
      ring
    · have e : bend c d u v x = x := by simp [bend, h1, h2, h3]
      rw [e, bend, if_neg h1, if_neg (by linarith [not_lt.1 h3]), if_neg h3]
  have bend_strictMono : ∀ {c d u v : ℝ}, c < u → u < d → c < v → v < d →
      StrictMono (bend c d u v) := by
    intro c d u v hu hu' hv hv'
    have a1 : 0 < u - c := sub_pos.2 hu
    have a2 : 0 < d - u := sub_pos.2 hu'
    have a3 : 0 < v - c := sub_pos.2 hv
    have a4 : 0 < d - v := sub_pos.2 hv'
    obtain ⟨α, hα⟩ : ∃ α, α = (v - c) / (u - c) := ⟨_, rfl⟩
    obtain ⟨β, hβ⟩ : ∃ β, β = (d - v) / (d - u) := ⟨_, rfl⟩
    have pα : 0 < α := by rw [hα]; positivity
    have pβ : 0 < β := by rw [hβ]; positivity
    have eα : (u - c) * α = v - c := by rw [hα]; field_simp
    have eβ : (d - u) * β = d - v := by rw [hβ]; field_simp
    intro x y hxy
    simp only [bend, ← hα, ← hβ]
    have m1 : ∀ t, t ≤ u → (t - c) * α ≤ v - c := fun t ht => by
      rw [← eα]; exact mul_le_mul_of_nonneg_right (by linarith) pα.le
    have m2 : ∀ t, u < t → (d - t) * β < d - v := fun t ht => by
      rw [← eβ]; exact mul_lt_mul_of_pos_right (by linarith) pβ
    have m3 : ∀ t, c < t → 0 < (t - c) * α := fun t ht => mul_pos (by linarith) pα
    have m4 : ∀ t, t < d → 0 < (d - t) * β := fun t ht => mul_pos (by linarith) pβ
    have m5 : (x - c) * α < (y - c) * α := mul_lt_mul_of_pos_right (by linarith) pα
    have m6 : (d - y) * β < (d - x) * β := mul_lt_mul_of_pos_right (by linarith) pβ
    split_ifs with h1 h2 h3 h4 h5 h6 h7 h8 h9 <;>
      (try simp only [not_le, not_lt] at *) <;>
      first
        | linarith
        | linarith [m1 x (by assumption), m2 y (by assumption)]
        | linarith [m3 y (by assumption)]
        | linarith [m2 y (by assumption)]
        | linarith [m1 x (by assumption)]
        | linarith [m4 x (by assumption)]
  refine ⟨⟨fun p a b hab ha hb => ?_, fun p a b hab h => ?_, fun c d u v hu hu' hv hv' => ?_,
    fun ε M hε => ⟨M / ε, by field_simp; exact le_rfl⟩⟩⟩
  · obtain ⟨c, hc, h0⟩ := intermediate_value_Ioo hab.le p.continuous.continuousOn ⟨ha, hb⟩
    exact ⟨c, hc.1, hc.2, h0⟩
  · refine strictMonoOn_of_deriv_pos (convex_Icc a b) p.continuous.continuousOn (fun x hx => ?_)
      (Set.left_mem_Icc.2 hab.le) (Set.right_mem_Icc.2 hab.le) hab
    rw [interior_Icc] at hx
    rw [Polynomial.deriv]
    exact h x hx.1 hx.2
  · refine ⟨(bend_strictMono hu hu' hv hv').orderIsoOfRightInverse _ (bend c d v u)
      (bend_bend hv hv' hu hu'), ?_, fun x hx => by simp [bend, hx], fun x hx => ?_⟩
    · have h1 : ¬ u ≤ c := not_le.2 hu
      have h : u - c ≠ 0 := (sub_pos.2 hu).ne'
      simp [bend, h1, mul_div_cancel₀ _ h]
    · simp [bend, not_le.2 (hu.trans hu' |>.trans_le hx), not_le.2 (hu'.trans_le hx),
        not_lt.2 hx]

/-- **A definable subset of the real line is open and closed up to finitely many points.** -/
theorem exists_finite_isOpen_diff {S : (ℝ[X] →+* ℝ) → (Empty → ℝ) → Prop} (hS : IsDefinable Empty S) :
    ∃ B : Set ℝ, B.Finite ∧ IsOpen ({q : ℝ | S (evalRingHom q) Empty.elim} \ B) ∧
      IsOpen ({q : ℝ | ¬ S (evalRingHom q) Empty.elim} \ B) := by
  obtain ⟨B, hB, h⟩ := exists_finite_boundary realLine.out hS
  have key : ∀ q ∉ B, ∃ ε > 0, ∀ x ∈ Metric.ball q ε, x ∉ B ∧
      (S (evalRingHom x) Empty.elim ↔ S (evalRingHom q) Empty.elim) := by
    intro q hqB
    obtain ⟨ε, hε, hb⟩ := Metric.isOpen_iff.1 hB.isClosed.isOpen_compl q hqB
    refine ⟨ε, hε, fun x hx => ⟨hb hx, h x q fun t ht h1 => hb ?_ ht⟩⟩
    rw [Metric.mem_ball, Real.dist_eq, abs_lt] at hx ⊢
    rcases le_total x q with h2 | h2
    · rw [min_eq_left h2, max_eq_right h2] at h1; constructor <;> linarith [h1.1, h1.2]
    · rw [min_eq_right h2, max_eq_left h2] at h1; constructor <;> linarith [h1.1, h1.2]
  refine ⟨B, hB, Metric.isOpen_iff.2 ?_, Metric.isOpen_iff.2 ?_⟩ <;>
  · rintro q ⟨hq, hqB⟩
    obtain ⟨ε, hε, hk⟩ := key q hqB
    refine ⟨ε, hε, fun x hx => ⟨?_, (hk x hx).1⟩⟩
    have := (hk x hx).2
    simp only [Set.mem_setOf_eq] at hq ⊢
    tauto

end QOU.RealAlgebraic
