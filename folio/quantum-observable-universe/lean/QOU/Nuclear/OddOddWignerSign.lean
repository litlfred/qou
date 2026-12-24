/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Nuclear.NucleonSU4Characters

/-!
# The sign of the odd-odd `N = Z` staggering: an isospin term in `T` against the SU(4) Casimir

Companion of `docs/audits/2026-12-07-odd-odd-nz-sign.md` (PR 12725) and
`docs/audits/2026-12-07-odd-odd-nz-wire-score.md`. Core Lean, no `sorry`, no measured value, `Int` only
(no division: every statement is the four-point stencil multiplied through by `4`).

## Setting

At an odd-odd `N = Z` nuclide with `A = 4k + 2` (`Z = N = 2k + 1`), the diagonal four-point stencil
compares the centre with `(Z ∓ 1, N ∓ 1)` (mass `A ∓ 2`, even-even `N = Z`) and with the two side
neighbours `(Z ± 1, N ∓ 1)` (mass `A`, even-even `|N − Z| = 2`). The ground spin-isospin shapes, as
Wigner's ordering selects them (a Reading for the dynamics, recorded in the audit; checked there on
every nuclide used), are:

* centre and both side neighbours: rows `(k+1, k+1, k, k)`, the supermultiplet `(1,0,0)`, the `6`;
* the two corners: the rectangles `(k,k,k,k)` and `(k+1,k+1,k+1,k+1)`, the scalar.

## What is proved

1. `casimir4x` of the rectangles is `0` and of `(k+1, k+1, k, k)` is `20` (= `4 · 5`), for every `k`.
2. **SU(4) stencil.** `4·X(centre) − Σ X(neighbours) = 40` for `X = casimir4x`.
3. **`T` stencil.** For `X = 4 T (T + 4)` with `T = |N − Z|/2` (the centre has `T = 0`, the sides `T = 1`,
   the corners `T = 0`), the same stencil is `−40`: the opposite sign.
4. **Binding form.** For a term `B = −κ X / A` the corners drop out (their `X` is `0`), so
   `4 A Δ = −κ (4 X_c − X_s₁ − X_s₂)`: `−40 κ` for SU(4) and `+40 κ` for `T`, i.e. `Δ = ∓ 5κ/(2A)`.
   Stated over `Int` with `A Δ` as the unknown.

So for every coupling `κ > 0`, a term in `T` alone puts the odd-odd `N = Z` centre above its
neighbours (the wrong sign of the staggering) and the SU(4) Casimir puts it below.

## Not proved
* That ground states realise the least-Casimir shape (dynamics; corpus `WignerContentOrdering` proves the
  ordering, not its realisation).
* Any value of `κ`.
-/

namespace QOU.Nuclear.OddOddWignerSign

open QOU.Nuclear.NucleonSU4

/-- The rectangle `(k,k,k,k)` (full columns) is an SU(4) scalar. -/
theorem casimir_rect (k : Int) : casimir4xI k k k k = 0 := by
  simp only [casimir4xI]; grind

/-- The shape `(k+1, k+1, k, k)` carries `4 C₂ = 20`, the `6 = (1,0,0)`, for every `k`. -/
theorem casimir_six (k : Int) : casimir4xI (k + 1) (k + 1) k k = 20 := by
  simp only [casimir4xI]; grind

/-- SU(4) four-point stencil at an odd-odd `N = Z` centre, times `4`. -/
def su4Stencil (k : Int) : Int :=
  4 * casimir4xI (k + 1) (k + 1) k k
    - (casimir4xI k k k k + casimir4xI (k + 1) (k + 1) (k + 1) (k + 1)
       + casimir4xI (k + 1) (k + 1) k k + casimir4xI (k + 1) (k + 1) k k)

theorem su4Stencil_eq (k : Int) : su4Stencil k = 40 := by
  simp only [su4Stencil, casimir_six, casimir_rect]; grind

/-- `4 T (T + 4)`, the isospin part of `4 C₂` on the most symmetric shape with `S = 0`. -/
def isoX (T : Int) : Int := 4 * (T * (T + 4))

/-- The same stencil with `T`: centre `T = 0`, corners `T = 0`, sides `T = 1`. -/
def tStencil : Int := 4 * isoX 0 - (isoX 0 + isoX 0 + isoX 1 + isoX 1)

theorem tStencil_eq : tStencil = -40 := by decide

/-- The two stencils have opposite signs. -/
theorem stencils_opposite (k : Int) : su4Stencil k = -tStencil := by
  rw [su4Stencil_eq, tStencil_eq]; decide

/-- **Binding form.** If `B = −κ X / A` on the centre and the sides (same `A`) and the corners have
`X = 0`, the four-point difference `Δ` satisfies `4 A Δ = −κ (4 X_c − X_s₁ − X_s₂)`. Here `AΔ` is the
unknown, so no division appears. With the SU(4) values this is `4 (AΔ) = −40 κ`. -/
theorem su4_binding_stencil (k κ AΔ : Int)
    (h : 4 * AΔ = -κ * (4 * casimir4xI (k + 1) (k + 1) k k
      - casimir4xI (k + 1) (k + 1) k k - casimir4xI (k + 1) (k + 1) k k)) :
    4 * AΔ = -40 * κ := by
  rw [casimir_six] at h; grind

/-- With the `T` values the same stencil gives `4 (AΔ) = +40 κ`: the wrong sign for `κ > 0`. -/
theorem t_binding_stencil (κ AΔ : Int)
    (h : 4 * AΔ = -κ * (4 * isoX 0 - isoX 1 - isoX 1)) :
    4 * AΔ = 40 * κ := by
  simp only [isoX] at h; grind

/-- Sign statement: for `κ > 0`, SU(4) gives `Δ < 0` and `T` gives `Δ > 0`. -/
theorem signs (k κ a b : Int) (hκ : 0 < κ)
    (ha : 4 * a = -κ * (4 * casimir4xI (k + 1) (k + 1) k k
      - casimir4xI (k + 1) (k + 1) k k - casimir4xI (k + 1) (k + 1) k k))
    (hb : 4 * b = -κ * (4 * isoX 0 - isoX 1 - isoX 1)) :
    a < 0 ∧ 0 < b := by
  have h1 := su4_binding_stencil k κ a ha
  have h2 := t_binding_stencil κ b hb
  constructor <;> omega

end QOU.Nuclear.OddOddWignerSign
