/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Honeycomb Bloch operator: zero modes at the Dirac point, over any commutative ring (`qou-zf1g`)

The nearest-neighbour adjacency operator of the honeycomb lattice (graphene, one graphite layer)
splits under translations into `2 × 2` Bloch blocks. On the two sublattices `A`, `B`, at the
translation characters `z₁, z₂` (units of a commutative ring `R`), it acts by

  `H (a, b) = (f · b, f̄ · a)`,  `f = 1 + z₁ + z₂`,  `f̄ = 1 + z₁⁻¹ + z₂⁻¹`.

This file proves, stated without `Matrix`, `Real`, `Field` or division:

1. `blochOp_sq`: `H (H v) = (f f̄) • v`, so the two Bloch bands are the square roots of `f f̄`:
   the spectrum has a gap at zero exactly when `f f̄` never vanishes.
2. `dirac_symbol_zero`, `dirac_conj_symbol_zero`: if `ω` is a unit with `ω² + ω + 1 = 0`
   (a primitive cube root of unity, an algebraic number), then at the Dirac point
   `(z₁, z₂) = (ω, ω²)` both `f` and `f̄` vanish.
3. `dirac_blochOp_eq_zero`: there the Bloch operator is the zero map, so every vector of the block
   is a zero mode (a doubly degenerate zero eigenvalue). Hence the honeycomb has no spectral gap.
4. `dirac_point_zmod7`: a non-vacuity witness over `ZMod 7` with `ω = 2`.

The physical reading (graphite is black, graphene absorbs a fixed fraction of light) is the
benchmark `qou-zf1g`; it is not part of any statement here. No measured value enters this file.
-/

namespace QOU.Molecular.HoneycombBloch

variable {R : Type*} [CommRing R]

/-- The honeycomb Bloch symbol `f = 1 + z₁ + z₂` at the translation characters `(z₁, z₂)`. -/
def symbol (z₁ z₂ : Rˣ) : R := 1 + (z₁ : R) + (z₂ : R)

/-- The conjugate symbol `f̄ = 1 + z₁⁻¹ + z₂⁻¹` (the `B → A` hopping block). -/
def conjSymbol (z₁ z₂ : Rˣ) : R := 1 + ((z₁⁻¹ : Rˣ) : R) + ((z₂⁻¹ : Rˣ) : R)

/-- The honeycomb Bloch operator on one `2`-dimensional block `R × R` (sublattices `A`, `B`). -/
def blochOp (z₁ z₂ : Rˣ) (v : R × R) : R × R :=
  (symbol z₁ z₂ * v.2, conjSymbol z₁ z₂ * v.1)

/-- Squaring the Bloch operator multiplies by `f f̄`: the bands are `± √(f f̄)`. -/
theorem blochOp_sq (z₁ z₂ : Rˣ) (v : R × R) :
    blochOp z₁ z₂ (blochOp z₁ z₂ v) =
      (symbol z₁ z₂ * conjSymbol z₁ z₂ * v.1, symbol z₁ z₂ * conjSymbol z₁ z₂ * v.2) := by
  simp only [blochOp, Prod.mk.injEq]
  constructor <;> ring

/-- At the Dirac point `(ω, ω²)`, with `ω² + ω + 1 = 0`, the symbol vanishes. -/
theorem dirac_symbol_zero (ω : Rˣ) (h : (ω : R) ^ 2 + ω + 1 = 0) :
    symbol ω (ω ^ 2) = 0 := by
  simp only [symbol, Units.val_pow_eq_pow_val]
  linear_combination h

/-- At the Dirac point the conjugate symbol vanishes too: `1 + ω⁻¹ + ω⁻² = ω⁻² (ω² + ω + 1)`. -/
theorem dirac_conj_symbol_zero (ω : Rˣ) (h : (ω : R) ^ 2 + ω + 1 = 0) :
    conjSymbol ω (ω ^ 2) = 0 := by
  have hu : ((ω⁻¹ : Rˣ) : R) * (ω : R) = 1 := by
    rw [← Units.val_mul, inv_mul_cancel, Units.val_one]
  rw [conjSymbol, ← inv_pow, Units.val_pow_eq_pow_val]
  linear_combination ((ω⁻¹ : Rˣ) : R) ^ 2 * h - (1 + ((ω⁻¹ : Rˣ) : R) * (ω : R)) * hu
    - ((ω⁻¹ : Rˣ) : R) * hu

/-- At the Dirac point the Bloch operator is zero: every vector of the block is a zero mode. -/
theorem dirac_blochOp_eq_zero (ω : Rˣ) (h : (ω : R) ^ 2 + ω + 1 = 0) (v : R × R) :
    blochOp ω (ω ^ 2) v = 0 := by
  simp [blochOp, dirac_symbol_zero ω h, dirac_conj_symbol_zero ω h]

/-- Non-vacuity: over `ZMod 7`, `ω = 2` satisfies `ω² + ω + 1 = 0`, so the hypothesis is met. -/
theorem dirac_point_zmod7 :
    ∃ ω : (ZMod 7)ˣ, (ω : ZMod 7) ^ 2 + ω + 1 = 0 ∧ ∀ v, blochOp ω (ω ^ 2) v = 0 := by
  refine ⟨⟨2, 4, by decide, by decide⟩, by decide, fun v => ?_⟩
  exact dirac_blochOp_eq_zero _ (by decide) v

end QOU.Molecular.HoneycombBloch
