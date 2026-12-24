/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/

/-!
# Exhaustive character table of `Λ(V ⊕ W*)` and the central `ℤ/6` window completeness

Companion of `docs/audits/2026-12-05-character-completeness-table.md`. Core Lean only (no Mathlib).

States are the 32 subsets `S ⊆ {V₁,V₂,W₁,W₂,W₃}`, encoded as bitmasks `m < 32`. For a state let
`nv` = number of `V` lines, `j` = number of `W*` lines. Everything is scaled by 6 so it stays in `ℤ`:
`6Y = 3 nv − 2 j` (from `yV = 1/2`, `yW = −1/3`, which satisfy `2 yV + 3 yW = 0`).

The generator of the central `ℤ/6 ⊂ SU(3)×SU(2)×U(1)` acts by `exp 2πi (j/3 + nv/2 + Y)`; it is trivial iff
`2 j + 3 nv + 6 Y ≡ 0 (mod 6)`. An irrep of `SU(3)×SU(2)×U(1)` (fundamental type: `SU(2)` parity `s`,
colour triality `t`, hypercharge `6Y = w`) descends to the quotient iff `2 t + 3 s + w ≡ 0 (mod 6)`.

## Results (all by `decide`)

* `z6_trivial_on_all_states`: the central generator acts trivially on all 32 states.
* `classes_all_occupied`: all six classes `(s,t) ∈ ℤ/2 × ℤ/3` occur.
* `window_complete`: for `|Q| ≤ 1` (`|6Q| ≤ 6`), the `ℤ/6`-allowed fundamental-type irreps are exactly the
  realised ones: `allowedIn s t w ↔ realised s t w` for every `s < 2`, `t < 3`, `-24 ≤ w ≤ 24`.
* `window_not_complete_wider`: the statement is false at `|Q| ≤ 4/3`, the first absent allowed irrep is
  `(s,t,w) = (0,1,-8)`, a colour-triplet with `Q = −4/3`.

Scope (named inputs, not derived here): the hypercharge assignment (`yV`, `yW`), the window `|Q| ≤ 1`, and
"fundamental type" (`SU(2)` dim ≤ 2, `SU(3)` in `{1, 3, 3̄}`). No measured values enter.
-/

namespace QOU.StandardModel.CharacterCompleteness

def nv (m : Nat) : Nat := (m % 2) + ((m / 2) % 2)
def nw (m : Nat) : Nat := ((m / 4) % 2) + ((m / 8) % 2) + ((m / 16) % 2)
/-- `6 Y` of the state. -/
def w6 (m : Nat) : Int := 3 * (nv m : Int) - 2 * (nw m : Int)
/-- `6 Q` for the state with `V₁` (`T₃ = +1/2`) occupied or not; `3 T₃ · 2 = ±3` on a single `V` line. -/
def q6 (m : Nat) : Int :=
  w6 m + (if nv m = 1 then (if m % 2 = 1 then 3 else -3) else 0)

/-- Central `ℤ/6` phase numerator (mod 6) of a state: `2 j + 3 nv + 6Y`. -/
def z6num (m : Nat) : Int := 2 * (nw m : Int) + 3 * (nv m : Int) + w6 m

theorem z6_trivial_on_all_states : ∀ m : Fin 32, (z6num m.val) % 6 = 0 := by decide

/-- Class `(s, t) = (nv mod 2, nw mod 3)`. -/
def cls (m : Nat) : Nat × Nat := (nv m % 2, nw m % 3)

theorem classes_all_occupied :
    ∀ s : Fin 2, ∀ t : Fin 3, ∃ m : Fin 32, cls m.val = (s.val, t.val) := by decide

/-- Irrep `(s,t,w)` is realised by a state. -/
def realised (s t : Nat) (w : Int) : Bool :=
  (List.range 32).any fun m => nv m % 2 == s && nw m % 3 == t && w6 m == w

/-- `ℤ/6`-allowed and every electric charge has `|6Q| ≤ B`. -/
def allowedIn (B : Int) (s t : Nat) (w : Int) : Bool :=
  (2 * (t : Int) + 3 * (s : Int) + w) % 6 == 0 &&
  (if s == 0 then w.natAbs ≤ B.toNat else (w + 3).natAbs ≤ B.toNat && (w - 3).natAbs ≤ B.toNat)

def wRange : List Int := (List.range 49).map fun (n : Nat) => (n : Int) - 24

theorem window_complete :
    ∀ s ∈ List.range 2, ∀ t ∈ List.range 3, ∀ w ∈ wRange,
      (allowedIn 6 s t w = realised s t w) := by decide

/-- First failure of completeness once the window is widened to `|Q| ≤ 4/3`. -/
theorem window_not_complete_wider : allowedIn 8 0 1 (-8) = true ∧ realised 0 1 (-8) = false := by decide

end QOU.StandardModel.CharacterCompleteness
