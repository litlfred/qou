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
40-cell segment over 8 steps, by evaluation. It is an instance, not the general
theorem: the general phase-shift formula is the open part of bean `qou-zb3v`.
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

end QOU.Core.BoxBallTwoSoliton
