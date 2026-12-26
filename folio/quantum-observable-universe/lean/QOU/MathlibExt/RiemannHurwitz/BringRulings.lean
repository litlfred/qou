import QOU.MathlibExt.RiemannHurwitz.PointDivisors
import QOU.MathlibExt.RiemannHurwitz.BringQuotients
import MathlibExt.BringQuarterTurn

/-!
# The two rulings of the quadric of Bring's curve

The function field of Bring's curve is `k(x, t)` with `t⁵ x² (x - 1) = -(x + 1)`, and the canonical
functions are `1, t, w, tw` with `w = x t²`. So the canonical curve lies on a quadric, and `t` and
`w` are the projections to its two rulings.

* `IsPoleDivisor.mobius`: the poles of a function and of its Möbius transforms are linearly
  equivalent divisors.
* `action_rot`, `action_flip`, `action_turn`: the action of three automorphisms that generate `S₅`
  on `t` and `w`. The two even ones act by Möbius transformations, and the 4-cycle exchanges `t`
  and `w` up to a Möbius transformation.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, §2.3, §5.3.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain MulAction

namespace RiemannRoch

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E]

/-! ## The poles of a function and of its Möbius transforms -/

/-- `D` is the divisor of the poles of `f`. -/
def IsPoleDivisor (f : E) (D : curvePoints k E →₀ ℤ) : Prop :=
  ∀ ν : curvePoints k E, D ν = -min 0 (ν.1 f)

theorem IsPoleDivisor.move {f : E} {D : curvePoints k E →₀ ℤ} (h : IsPoleDivisor f D)
    (σ : E ≃ₐ[k] E) : IsPoleDivisor (σ f) (move σ D) := fun ν => by
  rw [move_apply, h]; rfl

/-- **The poles of `f` and of a Möbius transform of `f` are linearly equivalent.** -/
theorem IsPoleDivisor.mobius {f f' : E} {D D' : curvePoints k E →₀ ℤ} (h : IsPoleDivisor f D)
    (h' : IsPoleDivisor f' D') (hf : ∀ c : k, f ≠ algebraMap k E c) {p q r s : k}
    (hd : p * s - q * r ≠ 0) (e : f' * (algebraMap k E r * f + algebraMap k E s) =
      algebraMap k E p * f + algebraMap k E q) : D' - D ∈ principal k E := by
  have hd' : algebraMap k E (p * s - q * r) ≠ 0 := (_root_.map_ne_zero _).2 hd
  have hne : ∀ r s : k, (r ≠ 0 ∨ s ≠ 0) → algebraMap k E r * f + algebraMap k E s ≠ 0 := by
    intro r s hrs h0
    by_cases hr : r = 0
    · rw [hr, map_zero, zero_mul, zero_add] at h0
      exact (hrs.resolve_left (not_not.2 hr)) ((_root_.map_eq_zero _).1 h0)
    · refine hf (-s / r) ?_
      have hr' : algebraMap k E r ≠ 0 := (_root_.map_ne_zero _).2 hr
      rw [map_div₀, map_neg, eq_div_iff hr']
      linear_combination h0
  have hv := hne r s (by
    by_contra h0; push_neg at h0
    exact hd (by rw [h0.1, h0.2]; ring))
  have hu := hne p q (by
    by_contra h0; push_neg at h0
    exact hd (by rw [h0.1, h0.2]; ring))
  have hf0 : f ≠ 0 := fun h0 => hf 0 (by rw [h0, map_zero])
  have hf'0 : f' ≠ 0 := fun h0 => hu (by rw [← e, h0, zero_mul])
  refine ⟨_, hv, fun ν => ?_⟩
  rw [Finsupp.sub_apply, h, h']
  have e1 : ν.1 f' + ν.1 (algebraMap k E r * f + algebraMap k E s) =
      ν.1 (algebraMap k E p * f + algebraMap k E q) := by
    rw [← ν.2.1.mul _ _ hf'0 hv, e]
  have hc : ∀ c : k, Near ν.1 0 (algebraMap k E c) := Near.const ν.2.1 ν.2.2.2
  have low : ∀ r s : k, Near ν.1 (min 0 (ν.1 f)) (algebraMap k E r * f + algebraMap k E s) :=
    fun r s => Near.add ν.2.1
      (Near.mul_left ν.2.1 (hc r) (.inr (min_le_right _ _))) ((hc s).mono (min_le_left _ _))
  have l1 := (low r s).resolve_left hv
  have l2 := (low p q).resolve_left hu
  set m := min (ν.1 (algebraMap k E p * f + algebraMap k E q))
    (ν.1 (algebraMap k E r * f + algebraMap k E s)) with hm
  have n1 : Near ν.1 m (algebraMap k E p * f + algebraMap k E q) := .inr (min_le_left _ _)
  have n2 : Near ν.1 m (algebraMap k E r * f + algebraMap k E s) := .inr (min_le_right _ _)
  have d0 : ν.1 (algebraMap k E (p * s - q * r)) = 0 := ν.2.2.2 _ hd
  have u1 : m ≤ 0 := by
    have := Near.sub ν.2.1 (Near.mul_left ν.2.1 (hc p) n2) (Near.mul_left ν.2.1 (hc r) n1)
    have e2 : algebraMap k E p * (algebraMap k E r * f + algebraMap k E s) -
        algebraMap k E r * (algebraMap k E p * f + algebraMap k E q) =
          algebraMap k E (p * s - q * r) := by
      rw [map_sub, map_mul, map_mul]; ring
    rw [e2] at this
    have := this.resolve_left hd'
    omega
  have u2 : m ≤ ν.1 f := by
    have := Near.sub ν.2.1 (Near.mul_left ν.2.1 (hc s) n1) (Near.mul_left ν.2.1 (hc q) n2)
    have e2 : algebraMap k E s * (algebraMap k E p * f + algebraMap k E q) -
        algebraMap k E q * (algebraMap k E r * f + algebraMap k E s) =
          algebraMap k E (p * s - q * r) * f := by
      rw [map_sub, map_mul, map_mul]; ring
    rw [e2] at this
    have := this.resolve_left (mul_ne_zero hd' hf0)
    rw [ν.2.1.mul _ _ hd' hf0, d0] at this
    omega
  omega

/-- The five linear forms, with reduced exponents. -/
theorem bringLin_table {s x t : E} (hs5 : s ^ 5 = 1) :
    bringLin s x t 0 = t * (x * t ^ 2) + x * t ^ 2 - t + 1 ∧
    bringLin s x t 1 = s ^ 4 * (t * (x * t ^ 2)) + s ^ 3 * (x * t ^ 2) - s ^ 2 * t + s ∧
    bringLin s x t 2 = s ^ 3 * (t * (x * t ^ 2)) + s * (x * t ^ 2) - s ^ 4 * t + s ^ 2 ∧
    bringLin s x t 3 = s ^ 2 * (t * (x * t ^ 2)) + s ^ 4 * (x * t ^ 2) - s * t + s ^ 3 ∧
    bringLin s x t 4 = s * (t * (x * t ^ 2)) + s ^ 2 * (x * t ^ 2) - s ^ 3 * t + s ^ 4 := by
  refine ⟨by simp [bringLin], by simp [bringLin], ?_, ?_, ?_⟩ <;> simp [bringLin]
  · linear_combination (s ^ 3 * (t * (x * t ^ 2)) + s * (x * t ^ 2)) * hs5
  · linear_combination (s ^ 2 * (s ^ 5 + 1) * (t * (x * t ^ 2)) + s ^ 4 * (x * t ^ 2) - s * t) * hs5
  · linear_combination (s * (s ^ 10 + s ^ 5 + 1) * (t * (x * t ^ 2)) +
      s ^ 2 * (s ^ 5 + 1) * (x * t ^ 2) - s ^ 3 * t) * hs5

/-! ## The action on the two rulings -/

section action

variable {z : Fin 5 → E} (hz : IsBring k z) {ζ : k} (hζ : IsPrimitiveRoot ζ 5) {x t : E}
  (hr : ∀ i j, z i / z j =
    bringLin (algebraMap k E ζ) x t i / bringLin (algebraMap k E ζ) x t j)
  (h2 : (2 : k) ≠ 0) (h5 : (5 : k) ≠ 0)
include hz hζ hr h2 h5

/-- The images of `t` and `w = x t²` under an automorphism that permutes the coordinates by `π`. -/
theorem aut_action {σ : E ≃ₐ[k] E} {π : Equiv.Perm (Fin 5)}
    (hσ : ∀ i j, σ (z i / z j) = z (π i) / z (π j)) {s : E} (hs : s = algebraMap k E ζ)
    {y : Fin 5 → E} (hy : y = fun i => bringLin s x t (π i)) :
    y 0 + s ^ 4 * y 1 + s ^ 3 * y 2 + s ^ 2 * y 3 + s * y 4 ≠ 0 ∧
    σ t * (y 0 + s ^ 4 * y 1 + s ^ 3 * y 2 + s ^ 2 * y 3 + s * y 4) =
      -(y 0 + s ^ 3 * y 1 + s * y 2 + s ^ 4 * y 3 + s ^ 2 * y 4) ∧
    σ (x * t ^ 2) * (y 0 + s ^ 4 * y 1 + s ^ 3 * y 2 + s ^ 2 * y 3 + s * y 4) =
      y 0 + s ^ 2 * y 1 + s ^ 4 * y 2 + s * y 3 + s ^ 3 * y 4 := by
  rw [← hs] at hr
  have hb : ∀ i, bringLin s x t i ≠ 0 := fun i h0 => by
    obtain ⟨j, hj⟩ : ∃ j : Fin 5, i ≠ j := by
      by_cases h1 : i = 0
      · exact ⟨1, by rw [h1]; decide⟩
      · exact ⟨0, h1⟩
    have h1 := Hyperelliptic.IsBring.transcendental hz h2 h5 hj
    rw [hr, h0, zero_div] at h1
    exact h1 isAlgebraic_zero
  have hσs : σ s = s := by rw [hs]; exact σ.commutes ζ
  have hs5 : s ^ 5 = 1 := by rw [hs, ← map_pow, hζ.pow_eq_one, map_one]
  have hc : 1 + s + s ^ 2 + s ^ 3 + s ^ 4 = 0 := by
    have := congrArg (algebraMap k E) (cyclo_five hζ)
    rw [hs]
    simpa only [map_add, map_pow, map_one, map_zero] using this
  obtain ⟨μ, hμ, h⟩ : ∃ μ : E, μ ≠ 0 ∧ ∀ i, σ (bringLin s x t i) = μ * y i := by
    have h0 : σ (bringLin s x t 0) ≠ 0 := (_root_.map_ne_zero σ).2 (hb 0)
    refine ⟨σ (bringLin s x t 0) / bringLin s x t (π 0), div_ne_zero h0 (hb _), fun i => ?_⟩
    have h1 := hσ i 0
    rw [hr, hr, map_div₀, div_eq_div_iff h0 (hb _)] at h1
    rw [hy, div_mul_eq_mul_div, eq_div_iff (hb _)]
    linear_combination h1
  have h50 : (5 : E) ≠ 0 := by
    have := (_root_.map_ne_zero (algebraMap k E)).2 h5
    rwa [map_ofNat] at this
  have a0 := h 0
  have a1 := h 1
  have a2 := h 2
  have a3 := h 3
  have a4 := h 4
  simp only [bringLin, map_add, map_sub, map_mul, map_pow, hσs] at a0 a1 a2 a3 a4 ⊢
  generalize σ t = T at a0 a1 a2 a3 a4 ⊢
  generalize σ x = X' at a0 a1 a2 a3 a4 ⊢
  obtain ⟨W, hW⟩ : ∃ W, W = X' * T ^ 2 := ⟨_, rfl⟩
  rw [← hW] at a0 a1 a2 a3 a4 ⊢
  have b0 : T * W + W - T + 1 = μ * y 0 := by simpa using a0
  have b1 : s ^ 4 * (T * W) + s ^ 3 * W - s ^ 2 * T + s = μ * y 1 := by simpa using a1
  have b2 : s ^ 3 * (T * W) + s * W - s ^ 4 * T + s ^ 2 = μ * y 2 := by
    rw [← a2]; simp; linear_combination (-(s ^ 3 * (T * W)) - s * W) * hs5
  have b3 : s ^ 2 * (T * W) + s ^ 4 * W - s * T + s ^ 3 = μ * y 3 := by
    rw [← a3]; simp
    linear_combination (-(s ^ 2 * (s ^ 5 + 1) * (T * W)) - s ^ 4 * W + s * T) * hs5
  have b4 : s * (T * W) + s ^ 2 * W - s ^ 3 * T + s ^ 4 = μ * y 4 := by
    rw [← a4]; simp
    linear_combination (-(s * (s ^ 10 + s ^ 5 + 1) * (T * W)) - s ^ 2 * (s ^ 5 + 1) * W +
      s ^ 3 * T) * hs5
  clear a0 a1 a2 a3 a4 h hσ hr hz
  have c0 : μ * (y 0 + s ^ 4 * y 1 + s ^ 3 * y 2 + s ^ 2 * y 3 + s * y 4) = 5 := by
    linear_combination -(b0 + s ^ 4 * b1 + s ^ 3 * b2 + s ^ 2 * b3 + s * b4) + (T * W * s ^ 4 - T
      * W * s ^ 3 + T * W * s ^ 2 - T * W * s + T * W - T * s ^ 3 + T * s - T + W * s ^ 3 - W * s
      + W + 4 * s - 4) * hc
  have c1 : μ * (y 0 + s ^ 3 * y 1 + s * y 2 + s ^ 4 * y 3 + s ^ 2 * y 4) = -5 * T := by
    linear_combination -(b0 + s ^ 3 * b1 + s * b2 + s ^ 4 * b3 + s ^ 2 * b4) + (T * W * s ^ 3 - T
      * W * s + T * W - 4 * T * s + 4 * T + W * s ^ 4 - W * s ^ 3 + W * s ^ 2 - W * s + W + s ^ 3
      - s + 1) * hc
  have c2 : μ * (y 0 + s ^ 2 * y 1 + s ^ 4 * y 2 + s * y 3 + s ^ 3 * y 4) = 5 * W := by
    linear_combination -(b0 + s ^ 2 * b1 + s ^ 4 * b2 + s * b3 + s ^ 3 * b4) + (T * W * s ^ 3 - T
      * W * s + T * W - T * s ^ 4 + T * s ^ 3 - T * s ^ 2 + T * s - T + 4 * W * s - 4 * W + s ^ 3
      - s + 1) * hc
  refine ⟨fun h0 => h50 (by rw [← c0, h0, mul_zero]), mul_left_cancel₀ hμ ?_,
    mul_left_cancel₀ hμ ?_⟩
  · linear_combination T * c0 + c1
  · linear_combination W * c0 - c2

/-- The rotation multiplies `t` by `ζ` and `w` by `ζ²`. -/
theorem action_rot {σ : E ≃ₐ[k] E}
    (hσ : ∀ i j, σ (z i / z j) = z (finRotate 5 i) / z (finRotate 5 j)) :
    σ t = algebraMap k E ζ * t ∧ σ (x * t ^ 2) = algebraMap k E ζ ^ 2 * (x * t ^ 2) := by
  obtain ⟨s, hs⟩ : ∃ s, s = algebraMap k E ζ := ⟨_, rfl⟩
  obtain ⟨h0, h1, h3⟩ := aut_action hz hζ hr h2 h5 hσ hs rfl
  have hs5 : s ^ 5 = 1 := by rw [hs, ← map_pow, hζ.pow_eq_one, map_one]
  have hc : 1 + s + s ^ 2 + s ^ 3 + s ^ 4 = 0 := by
    have := congrArg (algebraMap k E) (cyclo_five hζ)
    rw [hs]
    simpa only [map_add, map_pow, map_one, map_zero] using this
  have h50 : (5 : E) ≠ 0 := by
    have := (_root_.map_ne_zero (algebraMap k E)).2 h5
    rwa [map_ofNat] at this
  obtain ⟨b0, b1, b2, b3, b4⟩ := bringLin_table (x := x) (t := t) hs5
  have p : finRotate 5 0 = 1 ∧ finRotate 5 1 = 2 ∧ finRotate 5 2 = 3 ∧ finRotate 5 3 = 4 ∧
    finRotate 5 4 = 0 := by
    decide
  obtain ⟨p0, p1, p2, p3, p4⟩ := p
  simp only [p0, p1, p2, p3, p4, b0, b1, b2, b3, b4] at h0 h1 h3
  generalize σ t = T at h1 ⊢
  generalize σ (x * t ^ 2) = W at h3 ⊢
  generalize x * t ^ 2 = w at h0 h1 h3 ⊢
  have hs0 : s ≠ 0 := fun h => by rw [h] at hs5; simp at hs5
  have e : (s ^ 4 * (t * w) + s ^ 3 * w - s ^ 2 * t + s) + s ^ 4 * (s ^ 3 * (t * w) + s * w - s ^
    4 * t + s ^ 2) + s ^ 3 * (s ^ 2 * (t * w) + s ^ 4 * w - s * t + s ^ 3) + s ^ 2 * (s * (t * w)
    + s ^ 2 * w - s ^ 3 * t + s ^ 4) + s * (t * w + w - t + 1) = 5 * s := by
    linear_combination (-s ^ 4 * t + s ^ 3 * t * w + s ^ 3 * t + s ^ 3 * w - s ^ 2 * t * w - s ^
      2 * w + 3 * s ^ 2 + s * t * w - s * t + s * w - 3 * s) * hc
  rw [e] at h1 h3
  rw [← hs]
  refine ⟨mul_right_cancel₀ (mul_ne_zero h50 hs0) ?_, mul_right_cancel₀ (mul_ne_zero h50 hs0) ?_⟩
  · rw [h1]
    linear_combination (-s ^ 4 + 2 * s ^ 3 * t + s ^ 3 - s ^ 2 * t * w - 2 * s ^ 2 * t - s ^ 2 *
      w - s) * hc
  · rw [h3]
    linear_combination (s ^ 4 * w - s ^ 3 * w + s ^ 3 + s ^ 2 * t * w - s ^ 2 * t - s ^ 2 + s) *
      hc

/-- The 4-cycle exchanges the two rulings: `t ↦ -1 / w` and `w ↦ t`. -/
theorem action_turn {σ : E ≃ₐ[k] E} (hσ : ∀ i j, σ (z i / z j) =
      z (BringPlaneSextic.turnPerm i) / z (BringPlaneSextic.turnPerm j)) :
    σ t * (x * t ^ 2) = -1 ∧ σ (x * t ^ 2) = t := by
  obtain ⟨s, hs⟩ : ∃ s, s = algebraMap k E ζ := ⟨_, rfl⟩
  obtain ⟨h0, h1, h3⟩ := aut_action hz hζ hr h2 h5 hσ hs rfl
  have hs5 : s ^ 5 = 1 := by rw [hs, ← map_pow, hζ.pow_eq_one, map_one]
  have hc : 1 + s + s ^ 2 + s ^ 3 + s ^ 4 = 0 := by
    have := congrArg (algebraMap k E) (cyclo_five hζ)
    rw [hs]
    simpa only [map_add, map_pow, map_one, map_zero] using this
  have h50 : (5 : E) ≠ 0 := by
    have := (_root_.map_ne_zero (algebraMap k E)).2 h5
    rwa [map_ofNat] at this
  obtain ⟨b0, b1, b2, b3, b4⟩ := bringLin_table (x := x) (t := t) hs5
  have p : BringPlaneSextic.turnPerm 0 = 0 ∧ BringPlaneSextic.turnPerm 1 = 2 ∧
    BringPlaneSextic.turnPerm 2 = 4 ∧ BringPlaneSextic.turnPerm 3 = 1 ∧ BringPlaneSextic.turnPerm
    4 = 3 := by
    decide
  obtain ⟨p0, p1, p2, p3, p4⟩ := p
  simp only [p0, p1, p2, p3, p4, b0, b1, b2, b3, b4] at h0 h1 h3
  generalize σ t = T at h1 ⊢
  generalize σ (x * t ^ 2) = W at h3 ⊢
  generalize x * t ^ 2 = w at h0 h1 h3 ⊢
  have e : (t * w + w - t + 1) + s ^ 4 * (s ^ 3 * (t * w) + s * w - s ^ 4 * t + s ^ 2) + s ^ 3 *
    (s * (t * w) + s ^ 2 * w - s ^ 3 * t + s ^ 4) + s ^ 2 * (s ^ 4 * (t * w) + s ^ 3 * w - s ^ 2
    * t + s) + s * (s ^ 2 * (t * w) + s ^ 4 * w - s * t + s ^ 3) = 5 * w := by
    linear_combination (-s ^ 4 * t + s ^ 3 * t * w + s ^ 3 * t + s ^ 3 - s ^ 2 * t - s * t * w +
      s * t + 4 * s * w - s + t * w - t - 4 * w + 1) * hc
  rw [e] at h0 h1 h3
  refine ⟨mul_left_cancel₀ h50 ?_, mul_right_cancel₀ h0 ?_⟩
  · rw [show 5 * (T * w) = T * (5 * w) by ring, h1]
    linear_combination (-s ^ 4 * t * w + s ^ 3 * t * w + s ^ 3 * t - s ^ 3 * w - s ^ 2 * t * w +
      s * t * w - s * t + s * w - 4 * s - t * w + t - w + 4) * hc
  · rw [h3]
    linear_combination (s ^ 4 - s ^ 3 * t + s ^ 3 * w - s ^ 3 + s ^ 2 + 4 * s * t * w + s * t - s
      * w - s - 4 * t * w - t + w + 1) * hc

/-- The involution acts on `t` and on `w` by Möbius transformations. -/
theorem action_flip {σ : E ≃ₐ[k] E} (hσ : ∀ i j, σ (z i / z j) =
      z (BringPlaneSextic.flipPerm i) / z (BringPlaneSextic.flipPerm j)) {s : E}
    (hs : s = algebraMap k E ζ) :
    σ t * (-(s ^ 2 + s ^ 3 + 3) * t + -(2 * (s ^ 2 + s ^ 3) + 1)) =
      (2 * (s ^ 2 + s ^ 3) + 1) * t + -(s ^ 2 + s ^ 3 + 3) ∧
    σ (x * t ^ 2) * ((2 - (s ^ 2 + s ^ 3)) * (x * t ^ 2) + -(2 * (s ^ 2 + s ^ 3) + 1)) =
      (2 * (s ^ 2 + s ^ 3) + 1) * (x * t ^ 2) + (2 - (s ^ 2 + s ^ 3)) := by
  obtain ⟨h0, h1, h3⟩ := aut_action hz hζ hr h2 h5 hσ hs rfl
  have hs5 : s ^ 5 = 1 := by rw [hs, ← map_pow, hζ.pow_eq_one, map_one]
  have hc : 1 + s + s ^ 2 + s ^ 3 + s ^ 4 = 0 := by
    have := congrArg (algebraMap k E) (cyclo_five hζ)
    rw [hs]
    simpa only [map_add, map_pow, map_one, map_zero] using this
  have h50 : (5 : E) ≠ 0 := by
    have := (_root_.map_ne_zero (algebraMap k E)).2 h5
    rwa [map_ofNat] at this
  obtain ⟨b0, b1, b2, b3, b4⟩ := bringLin_table (x := x) (t := t) hs5
  have p : BringPlaneSextic.flipPerm 0 = 0 ∧ BringPlaneSextic.flipPerm 1 = 2 ∧
    BringPlaneSextic.flipPerm 2 = 1 ∧ BringPlaneSextic.flipPerm 3 = 4 ∧ BringPlaneSextic.flipPerm
    4 = 3 := by
    decide
  obtain ⟨p0, p1, p2, p3, p4⟩ := p
  simp only [p0, p1, p2, p3, p4, b0, b1, b2, b3, b4] at h0 h1 h3
  generalize σ t = T at h1 ⊢
  generalize σ (x * t ^ 2) = W at h3 ⊢
  generalize x * t ^ 2 = w at h0 h1 h3 ⊢
  refine ⟨mul_right_cancel₀ h0 ?_, mul_right_cancel₀ h0 ?_⟩
  · linear_combination (-(s ^ 2 + s ^ 3 + 3) * t + -(2 * (s ^ 2 + s ^ 3) + 1)) * h1 + (2 * s ^ 7
    * t ^ 2 + 2 * s ^ 7 - 4 * s ^ 6 * t ^ 2 * w - 2 * s ^ 6 * t ^ 2 + 2 * s ^ 6 * t * w - 4 * s ^
    6 * t + s ^ 5 * t ^ 2 * w - 2 * s ^ 5 * t ^ 2 + 2 * s ^ 5 * t * w - 4 * s ^ 5 * t + 5 * s ^ 5
    * w + 6 * s ^ 4 * t ^ 2 * w + 7 * s ^ 4 * t ^ 2 - 2 * s ^ 4 * t * w + 4 * s ^ 4 * t + 2 * s ^
    4 * w + 5 * s ^ 4 - 2 * s ^ 3 * t ^ 2 * w - 7 * s ^ 3 * t ^ 2 + 6 * s ^ 3 * t * w - 2 * s ^ 3
    * t - s ^ 3 - s ^ 2 * t ^ 2 * w + 2 * s ^ 2 * t ^ 2 + 2 * s ^ 2 * t * w - 4 * s ^ 2 * t + 3 *
    s ^ 2 * w + 4 * s ^ 2 - 2 * s * t ^ 2 * w + 2 * s * t ^ 2 - 6 * s * t * w + 2 * s * t - 4 * s
    * w - 4 * s + 2 * t ^ 2 * w - 2 * t ^ 2 + 6 * t * w - 2 * t + 4 * w + 4) * hc
  · linear_combination ((2 - (s ^ 2 + s ^ 3)) * w + -(2 * (s ^ 2 + s ^ 3) + 1)) * h3 + (-s ^ 7 *
    t * w ^ 2 - s ^ 7 * t - 4 * s ^ 6 * t * w ^ 2 + 2 * s ^ 6 * t * w - 2 * s ^ 6 * w ^ 2 - 4 * s
    ^ 6 * w + s ^ 5 * t * w ^ 2 + 2 * s ^ 5 * t * w + 5 * s ^ 5 * t - 2 * s ^ 5 * w ^ 2 - 4 * s ^
    5 * w + 4 * s ^ 4 * t * w ^ 2 - 2 * s ^ 4 * t * w - 2 * s ^ 4 * w ^ 2 + 4 * s ^ 4 * w - 4 * s
    ^ 4 - 4 * s ^ 3 * t * w ^ 2 - 4 * s ^ 3 * t * w - 2 * s ^ 3 * t + 4 * s ^ 3 * w ^ 2 - 2 * s ^
    3 * w - s ^ 2 * t * w ^ 2 + 2 * s ^ 2 * t * w + 3 * s ^ 2 * t - 3 * s ^ 2 * w ^ 2 - 4 * s ^ 2
    * w - s ^ 2 - s * t * w ^ 2 + 4 * s * t * w - 3 * s * t - s * w ^ 2 + 2 * s * w + 3 * s + t *
    w ^ 2 - 4 * t * w + 3 * t + w ^ 2 - 2 * w - 3) * hc

end action

end RiemannRoch
