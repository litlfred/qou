import Mathlib.Logic.Function.Iterate

set_option autoImplicit false

/-!
# Box-ball system: a two-soliton phase shift, checked by computation

The Takahashi–Satsuma box-ball system (Takahashi–Satsuma 1990,
`10.1143/JPSJ.59.3514`) is a deterministic cellular automaton on `{0, 1}`
sequences. One time step is the carrier rule (Hatayama–Kuniba–Okado–Takagi–
Yamada, `arXiv:math/0007175`): scan left to right with a carrier holding `c`
balls; a ball is picked up (`c + 1`, cell emptied), and an empty cell receives a
ball when `c > 0` (`c - 1`). A block of `ℓ` consecutive balls moves `ℓ` cells
per step, and after two blocks collide they reappear with their shapes intact
and positions shifted by `±2 min(ℓ₁, ℓ₂)`.

This file checks one instance of that statement, `ℓ₁ = 3`, `ℓ₂ = 1`, on a
40-cell segment over 8 steps, by evaluation; proves free motion of a single
soliton for every length (`one_soliton_step`); and proves the two-soliton
phase shift `± 2 min(ℓ₁, ℓ₂)` for all lengths and all starting gaps
(`two_soliton_phase_shift_general`) by following the carrier through the
collision, which takes one step when the gap entering it equals the short
length and two steps otherwise.
-/

namespace QOU.Core.BoxBallTwoSoliton

/-- Carrier pass with `c` balls in the carrier. -/
def carrier : Nat → List Bool → List Bool
  | _, [] => []
  | c, true :: s => false :: carrier (c + 1) s
  | 0, false :: s => false :: carrier 0 s
  | c + 1, false :: s => true :: carrier c s

/-- One time step of the box-ball system. -/
def step (s : List Bool) : List Bool := carrier 0 s

/-- A segment of `n` cells with balls exactly at the listed positions. -/
def config (n : Nat) (balls : List Nat) : List Bool :=
  (List.range n).map (fun i => balls.contains i)

/-- The step conserves the number of balls on this initial segment
(no ball leaves the 40 cells within 8 steps). -/
theorem ball_count_conserved :
    ((step^[8]) (config 40 [0, 1, 2, 8])).count true = 4 := by
  decide

/-- Two-soliton scattering, `ℓ₁ = 3`, `ℓ₂ = 1`. Free motion from cells
`0, 1, 2` (speed 3) and cell `8` (speed 1) would put them at `24, 25, 26` and
`16` after 8 steps. The actual positions are `26, 27, 28` and `14`: the long
soliton is advanced by `2` and the short one delayed by `2`,
i.e. `2 * min 3 1`. -/
theorem two_soliton_phase_shift :
    (step^[8]) (config 40 [0, 1, 2, 8]) = config 40 [14, 26, 27, 28] := by
  decide

/-- Before the collision the two blocks move freely: after one step the long
block occupies `3, 4, 5` and the short one `9`. -/
theorem free_motion_one_step :
    step (config 40 [0, 1, 2, 8]) = config 40 [3, 4, 5, 9] := by
  decide

/-! ## Free motion, for all lengths

The three carrier lemmas below hold for every length, and together they say
that a soliton of length `ℓ` moves `ℓ` cells per step as long as the gap after
it is at least `ℓ`. -/

/-- A run of balls is picked up. -/
theorem carrier_balls (c ℓ : Nat) (t : List Bool) :
    carrier c (List.replicate ℓ true ++ t) = List.replicate ℓ false ++ carrier (c + ℓ) t := by
  induction ℓ generalizing c with
  | zero => rfl
  | succ ℓ ih =>
    rw [List.replicate_succ, List.cons_append, carrier, ih, show c + 1 + ℓ = c + (ℓ + 1) by omega,
      List.replicate_succ, List.cons_append]

/-- Empty boxes pass through an empty carrier. -/
theorem carrier_zero_empty (k : Nat) (t : List Bool) :
    carrier 0 (List.replicate k false ++ t) = List.replicate k false ++ carrier 0 t := by
  induction k with
  | zero => rfl
  | succ k ih => rw [List.replicate_succ, List.cons_append, carrier, ih, List.cons_append]

/-- A run of `k ≥ c` empty boxes empties the carrier. -/
theorem carrier_empty (c k : Nat) (hck : c ≤ k) (t : List Bool) :
    carrier c (List.replicate k false ++ t) =
      List.replicate c true ++ (List.replicate (k - c) false ++ carrier 0 t) := by
  induction k generalizing c with
  | zero =>
    obtain rfl : c = 0 := by omega
    rfl
  | succ k ih =>
    cases c with
    | zero =>
      rw [carrier_zero_empty]; rfl
    | succ c =>
      rw [List.replicate_succ, List.cons_append, carrier, ih c (by omega),
        show k + 1 - (c + 1) = k - c by omega, List.replicate_succ, List.cons_append]

/-- One soliton of length `ℓ`, after `a` empty boxes and before `ℓ + b` empty
boxes, moves exactly `ℓ` cells in one step, for every `a`, `ℓ`, `b`. -/
theorem one_soliton_step (a ℓ b : Nat) :
    step (List.replicate a false ++ List.replicate ℓ true ++ List.replicate (ℓ + b) false) =
      List.replicate (a + ℓ) false ++ List.replicate ℓ true ++ List.replicate b false := by
  unfold step
  have e : List.replicate (ℓ + b) false = List.replicate (ℓ + b) false ++ [] := by simp
  rw [List.append_assoc, e, carrier_zero_empty, carrier_balls, Nat.zero_add,
    carrier_empty ℓ (ℓ + b) (by omega), show ℓ + b - ℓ = b by omega,
    ← List.replicate_append_replicate (n := a) (m := ℓ)]
  simp only [carrier, List.append_nil, List.append_assoc]

/-! ## Two solitons, for all lengths

A configuration of two blocks stays a configuration of two blocks under one step. If the gap
is at least the first block's length both move freely (`step_free`); otherwise the carrier
fills the gap and carries the rest past the second block (`step_collide`). A long soliton
behind a short one approaches at relative speed `L - s` (`approach`), then exchanges order in
one or two collision steps (`collide_one`, `collide_two`); the resulting phase shift is
`± 2 min(L, s)` (`two_soliton_phase_shift_general`). -/

section TwoBlocks
open List

/-- A carrier holding at least `k` balls fills a run of `k` empty boxes. -/
theorem carrier_fill (c k : Nat) (hkc : k ≤ c) (t : List Bool) :
    carrier c (replicate k false ++ t) = replicate k true ++ carrier (c - k) t := by
  induction k generalizing c with
  | zero => rfl
  | succ k ih =>
    obtain ⟨c, rfl⟩ : ∃ c', c = c' + 1 := ⟨c - 1, by omega⟩
    rw [replicate_succ, cons_append, carrier, ih c (by omega),
      show c + 1 - (k + 1) = c - k by omega, replicate_succ, cons_append]

/-- Two blocks of balls: `a` empty boxes, `x` balls, `d` empty boxes, `y` balls,
`p` empty boxes. -/
def blocks (a x d y p : Nat) : List Bool :=
  replicate a false ++ (replicate x true ++ (replicate d false ++
    (replicate y true ++ replicate p false)))

theorem carrier_tail (c p : Nat) (hcp : c ≤ p) :
    carrier c (replicate p false) = replicate c true ++ replicate (p - c) false := by
  have h := carrier_empty c p hcp []
  rw [append_nil] at h
  rw [h]; simp [carrier]

/-- **Free step.** When the gap is at least the length of the first block, both blocks move
freely: the first by `x`, the second by `y`. -/
theorem step_free (a x d y p : Nat) (hxd : x ≤ d) :
    step (blocks a x d y (y + p)) = blocks (a + x) x (d - x + y) y p := by
  unfold step blocks
  rw [carrier_zero_empty, carrier_balls, Nat.zero_add, carrier_empty x d hxd, carrier_balls,
    Nat.zero_add, carrier_tail y (y + p) (by omega), show y + p - y = p by omega]
  simp only [← replicate_append_replicate, append_assoc]

/-- **Collision step.** When the gap `d` is shorter than the first block, the carrier fills the
gap and drops the rest of the first block, with the second block, after the second block. -/
theorem step_collide (a x d y p : Nat) (hdx : d < x) :
    step (blocks a x d y (x - d + y + p)) = blocks (a + x) d y (x - d + y) p := by
  unfold step blocks
  rw [carrier_zero_empty, carrier_balls, Nat.zero_add, carrier_fill x d (by omega),
    carrier_balls, carrier_tail (x - d + y) (x - d + y + p) (by omega),
    show x - d + y + p - (x - d + y) = p by omega]
  simp only [← replicate_append_replicate, append_assoc]

/-- **Approach.** A long block of length `L` behind a short one of length `s ≤ L`, with gap
`e + n (L - s)` where `e ≥ s`, closes the gap by `L - s` per step for `n` steps. -/
theorem approach (a L s e p : Nat) (hsL : s ≤ L) (hse : s ≤ e) :
    ∀ n : Nat, step^[n] (blocks a L (e + n * (L - s)) s (n * s + p)) =
      blocks (a + n * L) L e s p
  | 0 => by simp
  | n + 1 => by
    rw [Function.iterate_succ_apply,
      show (n + 1) * s + p = s + (n * s + p) by rw [Nat.succ_mul]; omega,
      step_free a L (e + (n + 1) * (L - s)) s (n * s + p) (by rw [Nat.succ_mul]; omega),
      show e + (n + 1) * (L - s) - L + s = e + n * (L - s) by rw [Nat.succ_mul]; omega,
      approach (a + L) L s e p hsL hse n,
      show a + L + n * L = a + (n + 1) * L by rw [Nat.succ_mul]; omega]

/-- **Collision, `s < e`.** Entering with gap `e`, `s < e < L`, the blocks exchange order in two
steps. -/
theorem collide_two (a L s e p : Nat) (hse : s < e) (heL : e < L) :
    step^[2] (blocks a L e s (2 * L - e + s + p)) = blocks (a + L + e) s (L - e + s) L p := by
  rw [Function.iterate_succ_apply, Function.iterate_one,
    show 2 * L - e + s + p = L - e + s + (L + p) by omega, step_collide a L e s (L + p) heL,
    show L + p = e - s + (L - e + s) + p by omega,
    step_collide (a + L) e s (L - e + s) p hse,
    show e - s + (L - e + s) = L by omega]

/-- **Collision, `e = s`.** Entering with gap `s < L`, the blocks exchange order in one step. -/
theorem collide_one (a L s p : Nat) (hsL : s < L) :
    step (blocks a L s s (L + p)) = blocks (a + L) s s L p := by
  have := step_collide a L s s p hsL
  rwa [show L - s + s = L by omega] at this

/-- The whole scattering, `s < e`: `n` free steps, then the two-step collision. -/
theorem scatter_two (a L s e n p : Nat) (hse : s < e) (heL : e < L) :
    step^[n + 2] (blocks a L (e + n * (L - s)) s (n * s + (2 * L - e + s + p))) =
      blocks (a + n * L + L + e) s (L - e + s) L p := by
  rw [Nat.add_comm n 2, Function.iterate_add_apply, approach a L s e _ (by omega) (Nat.le_of_lt hse) n,
    collide_two _ L s e p hse heL]

/-- The whole scattering, `e = s`: `n` free steps, then the one-step collision. -/
theorem scatter_one (a L s n p : Nat) (hsL : s < L) :
    step^[n + 1] (blocks a L (s + n * (L - s)) s (n * s + (L + p))) =
      blocks (a + n * L + L) s s L p := by
  rw [Nat.add_comm n 1, Function.iterate_add_apply, approach a L s s _ (Nat.le_of_lt hsL) (Nat.le_refl s) n,
    Function.iterate_one, collide_one _ L s p hsL]

/-- **Two-soliton phase shift, for all lengths.** A soliton of length `L` at cell `a`, behind a
soliton of length `s < L` with gap `d = e + n (L - s)` (`s ≤ e < L`, so the two are well
separated at the start when `n ≥ 1`), scatters in `T` steps (`T = n + 1` if `e = s`, else
`n + 2`). Afterwards the short soliton leads, starting at cell `P`, and the long one starts at
`P + s + g`, both lengths intact. Against free motion (short from `a + L + d` at speed `s`, long
from `a` at speed `L`) the short one is delayed by `2 s` and the long one advanced by `2 s`:
the shift is `± 2 min(L, s)`. -/
theorem two_soliton_phase_shift_general (a L s e n p : Nat) (hsL : s < L) (hse : s ≤ e)
    (heL : e < L) :
    let T := if e = s then n + 1 else n + 2
    ∃ P g q, step^[T] (blocks a L (e + n * (L - s)) s (n * s + (2 * L - e + s + p))) =
        blocks P s g L q ∧ s ≤ g ∧
        P + 2 * s = (a + L + (e + n * (L - s))) + T * s ∧
        P + s + g = a + T * L + 2 * s := by
  intro T
  have hn : n * (L - s) + n * s = n * L := by rw [← Nat.mul_add, Nat.sub_add_cancel (Nat.le_of_lt hsL)]
  by_cases h : e = s
  · subst h
    refine ⟨a + n * L + L, e, L + p, ?_, Nat.le_refl e, ?_, ?_⟩
    · simp only [T, if_pos rfl]
      rw [show 2 * L - e + e + p = L + (L + p) by omega]
      exact scatter_one a L e n (L + p) hsL
    · simp only [T, if_pos rfl, Nat.succ_mul]; omega
    · simp only [T, if_pos rfl, Nat.succ_mul]; omega
  · have hse' : s < e := Nat.lt_of_le_of_ne hse (Ne.symm h)
    refine ⟨a + n * L + L + e, L - e + s, p, ?_, by omega, ?_, ?_⟩
    · simp only [T, if_neg h]; exact scatter_two a L s e n p hse' heL
    · simp only [T, if_neg h, Nat.add_mul]; omega
    · simp only [T, if_neg h, Nat.add_mul]; omega

end TwoBlocks

end QOU.Core.BoxBallTwoSoliton
