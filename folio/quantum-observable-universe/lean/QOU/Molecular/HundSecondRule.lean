/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Hund's second rule for the `d²`, `d³`, `d⁷`, `d⁸` shells (bean `qou-zf2b`)

For a `d` shell with two, three, seven or eight electrons, the largest-spin terms are an
`F` term and a `P` term. At first order in the electron repulsion, for one configuration,
their energies are written in the radial Slater integrals `F⁰`, `F²`, `F⁴`. Multiplied by
`441` to clear denominators (no fractions, ring-first):

* `441·E(F) = 441·F⁰ − 72·F² − 9·F⁴`,
* `441·E(P) = 441·F⁰ + 63·F² − 84·F⁴`,

so `441·(E(P) − E(F)) = 135·F² − 75·F⁴ = 15·(9·F² − 5·F⁴)`. The `F` term is lower exactly when
`5·F⁴ < 9·F²`.

The radial integral `Fᵏ` integrates the non-negative weight `P(r₁)² P(r₂)²` against the kernel
`r_<ᵏ / r_>^(k+1)`. Since `0 ≤ r_< ≤ r_>`, the kernel is pointwise non-increasing in `k`
(`kernel_step_le`, stated fraction-free), so `F⁴ ≤ F²` for every radial function. That
inequality alone puts the `F` term below the `P` term (`hund_second_rule_d`): Hund's second
rule (largest `L` lowest) follows from the Coulomb kernel with no condition on the radial
function.

The term-energy expressions are the classical Slater–Condon values (Condon and Shortley 1935,
Slater 1960); the exact computation from Gaunt coefficients is in
`computations/probes/hund2_zeta_sign/`. No measured value enters this file.

Everything is stated over an ordered commutative ring `R`; nothing here is archimedean.
-/

namespace QOU.Molecular.HundSecondRule

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- `441·E(F)` for the largest-spin `F` term of `d²`, `d³`, `d⁷`, `d⁸`, in Slater integrals. -/
def energyF441 (F0 F2 F4 : R) : R := 441 * F0 - 72 * F2 - 9 * F4

/-- `441·E(P)` for the largest-spin `P` term of `d²`, `d³`, `d⁷`, `d⁸`, in Slater integrals. -/
def energyP441 (F0 F2 F4 : R) : R := 441 * F0 + 63 * F2 - 84 * F4

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- The scaled `P − F` splitting is `15·(9·F² − 5·F⁴)`. -/
theorem energyP441_sub_energyF441 (F0 F2 F4 : R) :
    energyP441 F0 F2 F4 - energyF441 F0 F2 F4 = 15 * (9 * F2 - 5 * F4) := by
  unfold energyP441 energyF441; ring

/-- The `F` term lies below the `P` term exactly when `5·F⁴ < 9·F²`. -/
theorem energyF441_lt_energyP441_iff (F0 F2 F4 : R) :
    energyF441 F0 F2 F4 < energyP441 F0 F2 F4 ↔ 5 * F4 < 9 * F2 := by
  unfold energyP441 energyF441
  constructor <;> intro h <;> linarith

/-- **Hund's second rule for `d` shells.** If `0 < F²` and `F⁴ ≤ F²`, the `F` term
(larger `L`) lies strictly below the `P` term. -/
theorem hund_second_rule_d (F0 F2 F4 : R) (hF2 : 0 < F2) (hF42 : F4 ≤ F2) :
    energyF441 F0 F2 F4 < energyP441 F0 F2 F4 := by
  rw [energyF441_lt_energyP441_iff]; linarith

/-- The kernel `r_<ᵏ / r_>^(k+1)` is non-increasing in `k`, stated fraction-free: for
`0 ≤ a ≤ b` (with `a = r_<`, `b = r_>`), `a^(k+1) · b^(k+1) ≤ aᵏ · b^(k+2)`, which is
`a^(k+1)/b^(k+2) ≤ aᵏ/b^(k+1)` after dividing by `b^(k+1) b^(k+2)` when `b > 0`. -/
theorem kernel_step_le (a b : R) (k : ℕ) (ha : 0 ≤ a) (hab : a ≤ b) :
    a ^ (k + 1) * b ^ (k + 1) ≤ a ^ k * b ^ (k + 2) := by
  have hb : 0 ≤ b := le_trans ha hab
  have hc : 0 ≤ a ^ k * b ^ (k + 1) := mul_nonneg (pow_nonneg ha k) (pow_nonneg hb (k + 1))
  calc a ^ (k + 1) * b ^ (k + 1) = (a ^ k * b ^ (k + 1)) * a := by ring
    _ ≤ (a ^ k * b ^ (k + 1)) * b := mul_le_mul_of_nonneg_left hab hc
    _ = a ^ k * b ^ (k + 2) := by ring

end QOU.Molecular.HundSecondRule
