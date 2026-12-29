import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
# The exchange of a field with a quadratic action, and the weights of the trace

`b` is the norm of a charge in the action (one over the squared coupling), `c` its inverse,
`K` the kinetic kernel and `G` its inverse. Finite sums over a commutative ring.
The weights `y` (isospin strands) and `x` (colour strands) are `μ` and `ν` in the text.
-/

namespace QOU.StandardModel.ExchangeFromTraceAction

open Finset

section exchange
variable {R : Type*} [CommRing R] {n : ℕ}

/-- The pairing of two sources through a kernel. -/
def pair (K : Fin n → Fin n → R) (u v : Fin n → R) : R := ∑ i, ∑ j, u i * K i j * v j

/-- The action `b ⟨A, K A⟩ - 2 ⟨A, J⟩`. -/
def action (b : R) (K : Fin n → Fin n → R) (J A : Fin n → R) : R :=
  b * pair K A A - 2 * ∑ i, A i * J i

/-- The field made by the source `J`. -/
def field (c : R) (G : Fin n → Fin n → R) (J : Fin n → R) : Fin n → R :=
  fun i => c * ∑ j, G i j * J j

theorem pair_add_left (K : Fin n → Fin n → R) (u u' v : Fin n → R) :
    pair K (u + u') v = pair K u v + pair K u' v := by
  simp only [pair, Pi.add_apply, add_mul, sum_add_distrib]

theorem pair_add_right (K : Fin n → Fin n → R) (u v v' : Fin n → R) :
    pair K u (v + v') = pair K u v + pair K u v' := by
  simp only [pair, Pi.add_apply, mul_add, sum_add_distrib]

theorem pair_comm {K : Fin n → Fin n → R} (hK : ∀ i j, K i j = K j i) (u v : Fin n → R) :
    pair K u v = pair K v u := by
  unfold pair
  rw [sum_comm]
  refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
  rw [hK j i]; ring

/-- `K` undoes `G`. -/
theorem pair_field {b c : R} (hbc : b * c = 1) {K G : Fin n → Fin n → R}
    (hKG : ∀ i j, ∑ k, K i k * G k j = if i = j then 1 else 0) (J u : Fin n → R) :
    b * pair K u (field c G J) = ∑ i, u i * J i := by
  have h : ∀ i, ∑ k, K i k * ∑ j, G k j * J j = J i := by
    intro i
    calc ∑ k, K i k * ∑ j, G k j * J j
        = ∑ j, (∑ k, K i k * G k j) * J j := by
          simp only [mul_sum, sum_mul]
          rw [sum_comm]
          exact sum_congr rfl fun j _ => sum_congr rfl fun k _ => by ring
      _ = J i := by simp [hKG]
  have h2 : pair K u (field c G J) = c * ∑ i, u i * J i := by
    unfold pair field
    rw [mul_sum]
    refine sum_congr rfl fun i _ => ?_
    calc ∑ k, u i * K i k * (c * ∑ j, G k j * J j)
        = c * (u i * ∑ k, K i k * ∑ j, G k j * J j) := by
          simp only [mul_sum]
          exact sum_congr rfl fun k _ => sum_congr rfl fun j _ => by ring
      _ = c * (u i * J i) := by rw [h i]
  rw [h2, ← mul_assoc, hbc, one_mul]

/-- Completing the square: the field of `J` is stationary, and the action there is
`-c ⟨J, G J⟩`. -/
theorem action_complete_square {b c : R} (hbc : b * c = 1) {K G : Fin n → Fin n → R}
    (hK : ∀ i j, K i j = K j i)
    (hKG : ∀ i j, ∑ k, K i k * G k j = if i = j then 1 else 0) (J B : Fin n → R) :
    action b K J (field c G J + B) = -(c * pair G J J) + b * pair K B B := by
  have h1 := pair_field hbc hKG J (field c G J)
  have h2 := pair_field hbc hKG J B
  have h3 := pair_comm hK B (field c G J)
  have h4 : ∑ i, field c G J i * J i = c * pair G J J := by
    unfold field pair
    rw [mul_sum]
    refine sum_congr rfl fun i _ => ?_
    simp only [mul_sum, sum_mul]
    exact sum_congr rfl fun j _ => by ring
  unfold action
  simp only [pair_add_left, pair_add_right, Pi.add_apply, add_mul, sum_add_distrib]
  linear_combination h1 + 2 * h2 - b * h3 - h4

/-- The exchange between a source of charge `t` and one of charge `t'`: the part of
`c ⟨J, G J⟩` that contains both is `2 c t t' ⟨j, G j'⟩`. -/
theorem exchange_cross_term {G : Fin n → Fin n → R} (hG : ∀ i j, G i j = G j i)
    (c t t' : R) (j j' : Fin n → R) :
    c * pair G ((fun i => t * j i) + fun i => t' * j' i) ((fun i => t * j i) + fun i => t' * j' i)
      - c * pair G (fun i => t * j i) (fun i => t * j i)
      - c * pair G (fun i => t' * j' i) (fun i => t' * j' i)
      = 2 * (c * t * t') * pair G j j' := by
  have h : pair G (fun i => t * j i) (fun i => t' * j' i) = t * t' * pair G j j' := by
    unfold pair
    simp only [mul_sum]
    exact sum_congr rfl fun i _ => sum_congr rfl fun k _ => by ring
  have h' := pair_comm hG (fun i => t' * j' i) (fun i => t * j i)
  simp only [pair_add_left, pair_add_right]
  linear_combination 2 * c * h + c * h'

end exchange

section weights
variable {R : Type*} [CommRing R]

/-- The trace over the five strands with weight `y` on isospin strands, `x` on colour ones. -/
def wform (x y : R) (u v : Fin 5 → R) : R :=
  y * (u 0 * v 0 + u 1 * v 1) + x * (u 2 * v 2 + u 3 * v 3 + u 4 * v 4)

/-- Twice `T₃`, six times `Y`, and twice a colour charge. -/
def twoT : Fin 5 → R := ![1, -1, 0, 0, 0]
def sixY : Fin 5 → R := ![3, 3, -2, -2, -2]
def twoC : Fin 5 → R := ![0, 0, 1, -1, 0]

theorem wform_norms (x y : R) :
    wform x y twoT twoT = 2 * y ∧ wform x y twoC twoC = 2 * x ∧
      wform x y sixY sixY = 6 * (2 * x + 3 * y) ∧ wform x y twoT sixY = 0 ∧
      wform x y twoT twoC = 0 ∧ wform x y sixY twoC = 0 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [wform, twoT, sixY, twoC] <;> ring

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- `r` and `s` are the exchange strengths of hypercharge and colour over that of isospin.
Like pairs have one antisymmetric factor exactly for equal weights. -/
theorem antisymm_agree_iff {x y r s : R} (hx : 0 < x) (hy : 0 < y)
    (hr : r * (2 * x + 3 * y) = 3 * y) (hs : s * x = y) :
    9 * (r - 3) = 4 * r - 24 * s ↔ x = y := by
  constructor
  · intro h
    have e : (18 * (3 * x + 4 * y)) * (x - y) = 0 := by
      linear_combination (-(x * (2 * x + 3 * y))) * h + 5 * x * hr + 24 * (2 * x + 3 * y) * hs
    rcases mul_eq_zero.mp e with h0 | h0
    · have : 0 < 18 * (3 * x + 4 * y) := by positivity
      exact absurd h0 this.ne'
    · exact sub_eq_zero.mp h0
  · rintro rfl
    have s1 : s = 1 := mul_right_cancel₀ hx.ne' (by rw [hs, one_mul])
    have r1 : 5 * r = 3 := mul_right_cancel₀ hx.ne' (by linear_combination hr)
    subst s1
    linear_combination r1

theorem symm_agree_iff {x y r s : R} (hx : 0 < x) (hy : 0 < y)
    (hr : r * (2 * x + 3 * y) = 3 * y) (hs : s * x = y) :
    9 * (1 + r) = 12 * s + 4 * r ↔ x = y := by
  constructor
  · intro h
    have e : (18 * (x + 2 * y)) * (x - y) = 0 := by
      linear_combination (x * (2 * x + 3 * y)) * h - 5 * x * hr + 12 * (2 * x + 3 * y) * hs
    rcases mul_eq_zero.mp e with h0 | h0
    · have : 0 < 18 * (x + 2 * y) := by positivity
      exact absurd h0 this.ne'
    · exact sub_eq_zero.mp h0
  · rintro rfl
    have s1 : s = 1 := mul_right_cancel₀ hx.ne' (by rw [hs, one_mul])
    have r1 : 5 * r = 3 := mul_right_cancel₀ hx.ne' (by linear_combination hr)
    subst s1
    linear_combination r1

/-- The ratio is `3/5` exactly for equal weights. -/
theorem ratio_iff {x y r : R} (hx : 0 < x) (hy : 0 < y)
    (hr : r * (2 * x + 3 * y) = 3 * y) : 5 * r = 3 ↔ x = y := by
  have hp : 0 < 2 * x + 3 * y := by positivity
  constructor
  · intro h
    linarith [show 6 * x = 6 * y by linear_combination (2 * x + 3 * y) * (-h) + 5 * hr]
  · rintro rfl
    exact mul_right_cancel₀ hx.ne' (by linear_combination hr)

/-- With the quantum trace the averaged weights are `[3]/3` and `[2]/2`; six times them are
`2 (d² - 1)` and `3 d` with `d = [2]`. For `d > 2` they differ. -/
theorem quantum_weights_differ {d : R} (hd : 2 < d) : 2 * (d ^ 2 - 1) ≠ 3 * d := by
  intro h
  have h1 : (2 * d + 1) * (d - 2) = 0 := by linear_combination h
  have : 0 < (2 * d + 1) * (d - 2) := mul_pos (by linarith) (by linarith)
  exact this.ne' h1

/-- The strengths are the inverse norms of the generators: `2 T₃`, `6 Y` and twice the colour
charge have the norms of `wform_norms`, so `T₃`, `Y` and the colour charge have these over `4`,
`36` and `4`. Relative to isospin, hypercharge has strength `r` and colour `s`. -/
theorem strengths {x y c r s : R} (hT : c * wform x y twoT twoT = 4)
    (hY : r * c * wform x y sixY sixY = 36) (hC : s * c * wform x y twoC twoC = 4) :
    r * (2 * x + 3 * y) = 3 * y ∧ s * x = y := by
  obtain ⟨n1, n2, n3, -⟩ := wform_norms x y
  rw [n1] at hT
  rw [n3] at hY
  rw [n2] at hC
  have hc : c ≠ 0 := by
    rintro rfl
    simp at hT
  constructor
  · exact mul_left_cancel₀ (mul_ne_zero (by norm_num : (6 : R) ≠ 0) hc)
      (by linear_combination hY - 9 * hT)
  · exact mul_left_cancel₀ (mul_ne_zero (by norm_num : (2 : R) ≠ 0) hc)
      (by linear_combination hC - hT)

end weights

/-- All items of the proposition. -/
theorem exchange_from_trace_action :
    (∀ (R : Type) [CommRing R] (n : ℕ) (b c : R) (K G : Fin n → Fin n → R), b * c = 1 →
      (∀ i j, K i j = K j i) → (∀ i j, ∑ k, K i k * G k j = if i = j then 1 else 0) →
      ∀ J B, action b K J (field c G J + B) = -(c * pair G J J) + b * pair K B B) ∧
    (∀ (R : Type) [CommRing R] (n : ℕ) (G : Fin n → Fin n → R), (∀ i j, G i j = G j i) →
      ∀ (c t t' : R) (j j' : Fin n → R),
      c * pair G ((fun i => t * j i) + fun i => t' * j' i)
          ((fun i => t * j i) + fun i => t' * j' i)
        - c * pair G (fun i => t * j i) (fun i => t * j i)
        - c * pair G (fun i => t' * j' i) (fun i => t' * j' i)
        = 2 * (c * t * t') * pair G j j') ∧
    (∀ (R : Type) [CommRing R] (x y : R),
      wform x y twoT twoT = 2 * y ∧ wform x y twoC twoC = 2 * x ∧
      wform x y sixY sixY = 6 * (2 * x + 3 * y) ∧ wform x y twoT sixY = 0 ∧
      wform x y twoT twoC = 0 ∧ wform x y sixY twoC = 0) ∧
    (∀ (R : Type) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (x y c r s : R),
      0 < x → 0 < y → c * wform x y twoT twoT = 4 → r * c * wform x y sixY sixY = 36 →
      s * c * wform x y twoC twoC = 4 →
      r * (2 * x + 3 * y) = 3 * y ∧ s * x = y ∧
      (9 * (r - 3) = 4 * r - 24 * s ↔ x = y) ∧ (9 * (1 + r) = 12 * s + 4 * r ↔ x = y) ∧
      (5 * r = 3 ↔ x = y)) ∧
    (∀ (R : Type) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (d : R), 2 < d →
      2 * (d ^ 2 - 1) ≠ 3 * d) :=
  ⟨fun _ _ _ _ _ _ _ hbc hK hKG J B => action_complete_square hbc hK hKG J B,
    fun _ _ _ _ hG c t t' j j' => exchange_cross_term hG c t t' j j',
    fun _ _ x y => wform_norms x y,
    fun _ _ _ _ _ _ _ _ _ hx hy hT hY hC =>
      have h := strengths hT hY hC
      ⟨h.1, h.2, antisymm_agree_iff hx hy h.1 h.2, symm_agree_iff hx hy h.1 h.2,
        ratio_iff hx hy h.1⟩,
    fun _ _ _ _ _ hd => quantum_weights_differ hd⟩

end QOU.StandardModel.ExchangeFromTraceAction
