/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/

/-!
# Two-coupling SU(4) class: `κ C + μ (S(S+2) - T(T+2))` in doubled units

Core Lean only, no Mathlib. Companion of `NucleonSU4Characters` and
`docs/audits/2026-12-05-nucleon-su4-two-coupling.md`. Preregistered in
`computations/probes/nucleon_su4_two_coupling/PREREGISTRATION.md`.

## Proved (mean-field reading, uniform pair scale)

For `V = w10 Π(S=1,T=0) + w01 Π(S=0,T=1)` summed over pairs, with the pair spin and isospin
Pauli products `a = σσ`, `b = ττ`, the sum over pairs is
`32 ΣV = (w10+w01)(3n²+12n − 4C) + 2 (w10−w01)(ss − tt)`,
`ss = s(s+2)`, `tt = t(t+2)` (`s = 2S`, `t = 2T`). The `4C` is `casimir4x` of the shape.
So the SU(4) Casimir is the `w10 = w01` part, and the difference of the two weights adds a
determined `S(S+1) − T(T+1)` term. Nothing here is a measured value.

## Class (no instance)

`SU4PlusSpinIsospinSplit` asserts that the model's energy is `κ·4C + μ·(ss − tt)`. Its
restriction to `S = 0` is `(κ−μ)t² + (8κ−2μ)t`; a charge-diagonal pair-class energy
(no linear term) needs `μ = 4κ`.
-/

namespace QOU.Nuclear.NucleonSU4TwoCoupling

/-- Projector eigenvalue (times 16) of `Π(S=1,T=0)` on a pair with `a = σσ`, `b = ττ`. -/
def pi10x16 (a b : Int) : Int := (3 + a) * (1 - b)
/-- Projector eigenvalue (times 16) of `Π(S=0,T=1)`. -/
def pi01x16 (a b : Int) : Int := (1 - a) * (3 + b)

/-- The four pair irreps: (S,T) = (1,0): a=1,b=-3; (0,1): a=-3,b=1; (0,0): -3,-3; (1,1): 1,1. -/
theorem pair_irreps :
    pi10x16 1 (-3) = 16 ∧ pi01x16 1 (-3) = 0 ∧
    pi10x16 (-3) 1 = 0 ∧ pi01x16 (-3) 1 = 16 ∧
    pi10x16 (-3) (-3) = 0 ∧ pi01x16 (-3) (-3) = 0 ∧
    pi10x16 1 1 = 0 ∧ pi01x16 1 1 = 0 := by decide

/-- Sum over pairs. `N2` is the pair count (`2·N2 = n(n−1)`), `A = Σa`, `B = Σb`, `Q = Σ PσPτ`;
`ss, tt` are the doubled-unit totals `s(s+2)`, `t(t+2)`, `c4x` the Casimir `4C`. Hypotheses are the
standard sum rules `(Σσ)² = ss`, `(Στ)² = tt` and `4C = 16n − n² + 8Q` (Racah). Left side is
`32 ΣV` with `16 Σ Π10 = 4N2 + 2(A−B) − 4Q` and `16 Σ Π01 = 4N2 − 2(A−B) − 4Q`. -/
theorem pairSum32
    (n N2 A B Q ss tt c4x w10 w01 : Int)
    (hN : 2 * N2 = n * (n - 1))
    (hA : 2 * A = ss - 3 * n) (hB : 2 * B = tt - 3 * n)
    (hQ : 8 * Q = c4x - 16 * n + n * n) :
    2 * (w10 * (4 * N2 + 2 * (A - B) - 4 * Q) + w01 * (4 * N2 - 2 * (A - B) - 4 * Q)) =
    (w10 + w01) * (3 * n * n + 12 * n - c4x) + 2 * (w10 - w01) * (ss - tt) := by
  grind

/-- With equal weights the spin-isospin term drops: the pure SU(4) Casimir. -/
theorem su4_limit (n c4x ss tt w : Int) :
    (w + w) * (3 * n * n + 12 * n - c4x) + 2 * (w - w) * (ss - tt)
      = 2 * w * (3 * n * n + 12 * n - c4x) := by grind

/-- The class (no instance): energy is `κ·4C + μ·(ss − tt)`. -/
def SU4PlusSpinIsospinSplit (casimir4 : Nat → Nat → Int) (E : Nat → Nat → Int) : Prop :=
  ∃ κ μ : Int, ∀ s t : Nat, E s t = κ * casimir4 s t + μ * ((s * (s + 2) : Nat) - (t * (t + 2) : Nat))

/-- Restriction to `S = 0` (with `4C(0,t) = t² + 8t`): `(κ−μ)t² + (8κ−2μ)t`. -/
theorem spinZero_form (κ μ : Int) (t : Nat) :
    κ * ((t * t + 8 * t : Nat) : Int) + μ * (((0 * (0 + 2) : Nat) : Int) - ((t * (t + 2) : Nat) : Int))
      = (κ - μ) * (t * t) + (8 * κ - 2 * μ) * t := by
  push_cast; grind

/-- A pair-class (charge-diagonal, even in `t`) energy needs `μ = 4κ`: the linear coefficient
`8κ − 2μ` must vanish. -/
theorem pairClass_forces_mu (κ μ : Int)
    (heven : ∀ t : Int, (κ - μ) * (t * t) + (8 * κ - 2 * μ) * t
                      = (κ - μ) * (t * t) + (8 * κ - 2 * μ) * (-t)) : μ = 4 * κ := by
  have := heven 1
  grind

end QOU.Nuclear.NucleonSU4TwoCoupling
