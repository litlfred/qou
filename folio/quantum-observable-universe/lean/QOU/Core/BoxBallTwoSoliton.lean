import Mathlib.Logic.Function.Iterate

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
40-cell segment over 8 steps, by evaluation, and proves free motion of a
single soliton for every length (`one_soliton_step`) from three carrier
lemmas. The general collision phase-shift formula is the open part of bean
`qou-zb3v`.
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

end QOU.Core.BoxBallTwoSoliton
