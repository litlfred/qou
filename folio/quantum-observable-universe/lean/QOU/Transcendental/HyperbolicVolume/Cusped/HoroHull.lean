import QOU.Transcendental.HyperbolicVolume.Cusped.CoshDist
import MathlibExt.OrderedConeCocycle

/-!
# The hull of points of a horoball and its ideal point

Let `u` be a null vector, the ideal point of a horoball. If each vertex of a simplex is a point of the horoball or
the ideal point `u`, then the simplex lies in the horoball.

**Why.** Let `x = ∑ λᵢ yᵢ + m u` be a unit vector, with `yᵢ` unit vectors of the horoball. The product of `x` with
itself is `1`, and each `⟨x, yᵢ⟩ = cosh d(x, yᵢ)` is at least `1`, so `∑ λᵢ ≤ 1`. As `⟨u, u⟩ = 0`, the number
`⟨u, x⟩ = ∑ λᵢ ⟨u, yᵢ⟩` is less than the bound for the `yᵢ`.

Archimedean step: T3 horo_lt_of_mem_cone
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics MathlibExt.OrderedConeCocycle

/-- **The hull of points of a horoball and its ideal point lies in the horoball.** -/
theorem horo_lt_of_mem_cone {ι : Type*} [Fintype ι] {u : ℝ × ℂ × ℝ} (hu : Causal u) (h0 : u ≠ 0)
    (hn : Q u = 0) {r : ℝ} {w : ι → ℝ × ℂ × ℝ}
    (hw : ∀ i, (∃ y, horo u y < r ∧ w i = liftH y) ∨ ∃ m : ℝ, 0 ≤ m ∧ w i = m • u) {x : H3}
    (hx : liftH x ∈ cone (K := ℝ) w) : horo u x < r := by
  obtain ⟨t, ht, c, hc, h⟩ := hx
  have hxt := x.pos
  have hp : ∀ y : H3, 0 < Bf u (hypVec y) := fun y =>
    Bf_pos hu h0 (causal_hyp y) (by rw [Q_hyp]; exact one_pos)
  -- the unit vector of `x` in terms of the unit vectors of the vertices
  have hl : ∀ y : H3, liftH y = y.t • hypVec y := fun y => by
    rw [hypVec, smul_smul, mul_inv_cancel₀ y.pos.ne', one_smul]
  have hv : ∀ i, ∃ a : ℝ, 0 ≤ a ∧ a ≤ Bf (hypVec x) (w i) ∧
      2 * Bf u (w i) ≤ a * Real.exp r ∧ (0 < a → 2 * Bf u (w i) < a * Real.exp r) := fun i => by
    rcases hw i with ⟨y, hy, e⟩ | ⟨m, hm, e⟩
    · have h1 : 2 * Bf u (hypVec y) < Real.exp r :=
        (Real.log_lt_iff_lt_exp (by have := hp y; positivity)).1 hy
      have h2 : 2 * Bf u (w i) < y.t * Real.exp r := by
        rw [e, hl, Bf_smul_right]; nlinarith [y.pos]
      refine ⟨y.t, y.pos.le, ?_, h2.le, fun _ => h2⟩
      rw [e, hl, Bf_smul_right, Bf_hypVec]
      exact le_mul_of_one_le_right y.pos.le (Real.one_le_cosh _)
    · refine ⟨0, le_rfl, ?_, ?_, fun h => absurd h (lt_irrefl _)⟩
      · rw [e, Bf_smul_right, Bf_comm]; exact mul_nonneg hm (hp x).le
      · rw [e, Bf_smul_right, Bf_self, hn]; simp
  choose a ha h1 h2 h3 using hv
  have e : ∀ Z, t * x.t * Bf Z (hypVec x) = ∑ i, c i * Bf Z (w i) := fun Z => by
    rw [← Bf_sum, ← h, Bf_smul_right, hl, Bf_smul_right, mul_assoc]
  have hs : ∑ i, c i * a i ≤ t * x.t := by
    have := e (hypVec x)
    rw [Bf_self, Q_hyp, mul_one] at this
    rw [this]
    exact Finset.sum_le_sum fun i _ => mul_le_mul_of_nonneg_left (h1 i) (hc i)
  have hT : 0 < t * x.t := mul_pos ht hxt
  have hU : t * x.t * (2 * Bf u (hypVec x)) = ∑ i, c i * (2 * Bf u (w i)) := by
    rw [mul_left_comm, e, Finset.mul_sum]
    exact Finset.sum_congr rfl fun i _ => by ring
  have hpos : 0 < t * x.t * (2 * Bf u (hypVec x)) := by have := hp x; positivity
  refine (Real.log_lt_iff_lt_exp (by have := hp x; positivity)).2 ?_
  refine lt_of_mul_lt_mul_left (lt_of_lt_of_le ?_ (mul_le_mul_of_nonneg_right hs (Real.exp_pos r).le)) hT.le
  rw [hU, Finset.sum_mul]
  -- some vertex in the horoball has a positive coefficient
  obtain ⟨k, -, hk⟩ : ∃ k ∈ Finset.univ, 0 < c k * a k := by
    by_contra hn
    push_neg at hn
    have : ∑ i, c i * (2 * Bf u (w i)) ≤ 0 := Finset.sum_nonpos fun i hi => by
      calc c i * (2 * Bf u (w i)) ≤ c i * (a i * Real.exp r) := mul_le_mul_of_nonneg_left (h2 i) (hc i)
        _ = c i * a i * Real.exp r := by ring
        _ ≤ 0 := mul_nonpos_of_nonpos_of_nonneg (hn i hi) (Real.exp_pos r).le
    rw [← hU] at this
    exact absurd hpos (not_lt.2 this)
  have hck : 0 < c k := (hc k).lt_of_ne fun h => by rw [← h, zero_mul] at hk; exact lt_irrefl _ hk
  have hak : 0 < a k := (ha k).lt_of_ne fun h => by rw [← h, mul_zero] at hk; exact lt_irrefl _ hk
  refine Finset.sum_lt_sum (fun i _ => ?_) ⟨k, Finset.mem_univ k, ?_⟩
  · rw [mul_assoc]; exact mul_le_mul_of_nonneg_left (h2 i) (hc i)
  · rw [mul_assoc]; exact mul_lt_mul_of_pos_left (h3 k hak) hck

end QOU.HyperbolicVolume
