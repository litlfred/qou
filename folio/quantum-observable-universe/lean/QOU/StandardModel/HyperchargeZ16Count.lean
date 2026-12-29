/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Tactic

/-!
# The mod-16 count of Weyl fermions, and why one generation needs the neutral singlet

Epic `qou-n24q`, bean `qou-h0zz`; companion of `HyperchargeWittClass` (the pointed `ℤ/6` glue).
This is the torsion (global) side of the anomaly that the four polynomial conditions of
`AnomalyFreeHypercharge` do not see.

## Background (cited, not formalised here)

For left-handed Weyl fermions carrying a `ℤ/4` charge whose square is fermion parity
(`Spin-ℤ/4` structure), the anomaly is the class in `Ω₅^{Spin-ℤ/4} ≅ ℤ/16`, and a fermion of
`ℤ/4` charge `1` contributes `+1`, one of charge `3` contributes `-1`
(García-Etxebarria–Montero, *Dai–Freed anomalies in particle physics*, JHEP 08 (2019) 003,
arXiv 1808.00009; see also Tachikawa–Yonekura, arXiv 1805.02772, and Hsieh, arXiv 1808.02881). The `ℤ/16`
here is the same `ℤ/16` as Kitaev's sixteen-fold way of minimal modular extensions of `sVec`
(the super-Witt side of the Witt group of `HyperchargeWittClass`). We take the count
`ν = #(charge 1) - #(charge 3) mod 16` as the definition (`nu`); the bordism identification
is the cited theorem.

## Charges

Write a left-handed state by its `B - L` and `Y`, and put `X = 5 (B - L) - 4 Y`. On the content
`1 ⊕ 10 ⊕ 5̄` (the matter convention), with `Y_Q = 1/6` from `charges_at_one_sixth`:

| state | mult. | `B - L` | `Y` | `X` |
|---|---|---|---|---|
| `Q`   | 6 | `1/3`  | `1/6`  | `1`  |
| `u^c` | 3 | `-1/3` | `-2/3` | `1`  |
| `d^c` | 3 | `-1/3` | `1/3`  | `-3` |
| `L`   | 2 | `-1`   | `-1/2` | `-3` |
| `e^c` | 1 | `1`    | `1`    | `1`  |
| `ν^c` | 1 | `1`    | `0`    | `5`  |

## Results

1. `xint_mod_four` — every state has integral `X ≡ 1 (mod 4)`; so `ℤ/4 = ⟨i^X⟩` squares to fermion
   parity and every state has `ℤ/4` charge `1`.
2. `nu_with_singlet` — one generation with the neutral singlet: `ν = 16 ≡ 0`.
3. `nu_without_singlet` — without it: `ν = 15 ≢ 0`; `generations_without_singlet` — `N`
   generations without it cancel iff `16 ∣ N`, so never for `N = 3`.
4. `nu_sign_blind` — the count only sees how many states there are, so it is unchanged when
   `Y ↦ -Y` (with `X' = 5(B - L) + 4Y`): the sign of `Y` is again invisible.

## Honest scope

Named choices: the `B - L` assignment, the content `1 ⊕ 10 ⊕ 5̄`, and the cited bordism
theorem. Result 2 is the categorical reason the neutral singlet (the `1`) is needed; the
perturbative conditions are satisfied with or without it. No empirical value enters.
-/

namespace QOU.StandardModel.HyperchargeZ16

/-- The six left-handed multiplets of one generation with the neutral singlet. -/
inductive Mult | Q | uc | dc | L | ec | nuc
  deriving DecidableEq

instance : Fintype Mult :=
  ⟨{.Q, .uc, .dc, .L, .ec, .nuc}, fun x => by cases x <;> decide⟩

open Mult

/-- Number of states (colour × isospin). -/
def mult : Mult → ℕ
  | Q => 6 | uc => 3 | dc => 3 | L => 2 | ec => 1 | nuc => 1

/-- `B - L`. -/
def bl : Mult → ℚ
  | Q => 1/3 | uc => -1/3 | dc => -1/3 | L => -1 | ec => 1 | nuc => 1

/-- Hypercharge at `Y_Q = 1/6` (`charges_at_one_sixth`). -/
def hyp : Mult → ℚ
  | Q => 1/6 | uc => -2/3 | dc => 1/3 | L => -1/2 | ec => 1 | nuc => 0

/-- `X = 5 (B - L) - 4 Y`. -/
def X (m : Mult) : ℚ := 5 * bl m - 4 * hyp m

/-- Integral `X`, read off the table. -/
def Xint : Mult → ℤ
  | Q => 1 | uc => 1 | dc => -3 | L => -3 | ec => 1 | nuc => 5

theorem x_eq_xint (m : Mult) : X m = Xint m := by
  cases m <;> norm_num [X, bl, hyp, Xint]

/-- Every state has `X ≡ 1 (mod 4)`: `ℤ/4` charge `1`. -/
theorem xint_mod_four (m : Mult) : Xint m % 4 = 1 := by
  cases m <;> decide

/-- The count `ν = #(ℤ/4 charge 1) - #(ℤ/4 charge 3)` in `ℤ/16`, over a set of multiplets. -/
def nu (S : Finset Mult) : ZMod 16 :=
  ∑ m ∈ S, (mult m : ZMod 16) * (if Xint m % 4 = 1 then 1 else if Xint m % 4 = 3 then -1 else 0)

theorem nu_with_singlet : nu Finset.univ = 0 := by decide

theorem nu_without_singlet : nu (Finset.univ.erase nuc) = 15 := by decide

/-- `N` generations without the singlet cancel iff `16 ∣ N`. -/
theorem generations_without_singlet (N : ℕ) :
    (N : ZMod 16) * nu (Finset.univ.erase nuc) = 0 ↔ 16 ∣ N := by
  rw [nu_without_singlet, ← ZMod.natCast_eq_zero_iff]
  generalize (N : ZMod 16) = n
  revert n; decide

theorem three_generations_without_singlet : (3 : ZMod 16) * nu (Finset.univ.erase nuc) ≠ 0 := by
  rw [nu_without_singlet]; decide

/-- With `Y ↦ -Y` and `X' = 5 (B - L) + 4 Y` every state again has `X' ≡ 1 (mod 4)`, so the count
is the same: the sign of `Y` is invisible to it. -/
theorem nu_sign_blind (m : Mult) :
    ∃ k : ℤ, 5 * bl m + 4 * (-hyp m) = 4 * k + 1 := by
  refine ⟨(Xint m - 1) / 4, ?_⟩
  have h := x_eq_xint m
  simp only [X] at h
  cases m <;> norm_num [bl, hyp, Xint] at h ⊢

/-- **Every item of the page.** `X = 5 (B - L) - 4 Y` is integral and `≡ 1 (mod 4)` on every state,
so `i^X` has `(i^X)² = -1` (fermion parity) and `ℤ/4` charge `1`; `ν = 0` in `ℤ/16` with the neutral
singlet (`16` states) and `15` without it; `N` generations without it cancel iff `16 ∣ N`, never for
`N = 3`; and `Y ↦ -Y` with `X' = 5 (B - L) + 4 Y` gives the same `X`, so the same charges and `ν`. -/
theorem weyl_count_every_item :
    (∀ m, X m = Xint m ∧ Xint m % 4 = 1 ∧ (2 * Xint m) % 4 = 2) ∧
    (∀ {R : Type*} [CommRing R] (i : Rˣ), ((i : R) ^ 2 = -1) →
      ∀ m, ((i ^ Xint m : Rˣ) : R) = i ∧ ((i ^ Xint m : Rˣ) : R) ^ 2 = -1) ∧
    (∑ m, mult m = 16 ∧ nu Finset.univ = 0) ∧
    (∑ m ∈ Finset.univ.erase nuc, mult m = 15 ∧ nu (Finset.univ.erase nuc) = 15) ∧
    (∀ N : ℕ, (N : ZMod 16) * nu (Finset.univ.erase nuc) = 0 ↔ 16 ∣ N) ∧
    (3 : ZMod 16) * nu (Finset.univ.erase nuc) ≠ 0 ∧
    ∀ m, 5 * bl m + 4 * (-hyp m) = X m := by
  refine ⟨fun m => ⟨x_eq_xint m, xint_mod_four m, by cases m <;> decide⟩, fun {R} _ i hi m => ?_,
    ⟨by decide, nu_with_singlet⟩, ⟨by decide, nu_without_singlet⟩, generations_without_singlet,
    three_generations_without_singlet, fun m => by unfold X; ring⟩
  have h4 : i ^ (4 : ℤ) = 1 := by
    ext
    rw [show (4 : ℤ) = ((4 : ℕ) : ℤ) from rfl, zpow_natCast, Units.val_pow_eq_pow_val, Units.val_one]
    linear_combination ((i : R) ^ 2 - 1) * hi
  have h : i ^ Xint m = i := by
    have e : Xint m = 4 * (Xint m / 4) + 1 := by have := xint_mod_four m; omega
    rw [e, zpow_add, zpow_mul, h4, one_zpow, one_mul, zpow_one]
  rw [h]; exact ⟨rfl, hi⟩

end QOU.StandardModel.HyperchargeZ16
