/-
Copyright (c) 2026 Quantum Observable Universe. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization
-/
import QOU.StandardModel.LatticeGreensPoleAndCorrelationLengthN65
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# One lattice operator does not fix the spacing of its sources

`LatticeGreensPoleAndCorrelationLengthN65` solves the lattice Helmholtz equation `-Δ G + m² G = 0` with `m² = q + q⁻¹ - 2`: the
solution falls by `q⁻¹` per step, so range and step are tied by `q`. This file asks what that says about the spacing of two
sources, measured in the same steps.

* `mass_fixes_decay`: the mass per step fixes the decay per step up to inversion, `(x - x')(x x' - 1) = 0`.
* `sublattice_mode`: sources `k` steps apart see the decay `q⁻ᵏ`, which solves the same equation on the lattice of `k`-steps, with
  mass `qᵏ + q⁻ᵏ - 2`. Every `k` occurs, so the operator does not single one out.
* `attraction_increases`: an attraction `-g q⁻ⁿ` with `1 < q` and `0 < g` rises strictly with the separation `n`.
* `least_at_smallest`, `no_interior_minimum`: among separations `n ≥ k` the least energy is at `k`, and no separation `n ≥ 1` is a
  minimum among its neighbours. The spacing is therefore the smallest separation that exclusion allows, and not a property of
  the operator.

What stays open is that smallest separation: how many steps apart two nucleons must be. No statement here decides it.
-/

namespace QOU.Nuclear.SpacingFromOneOperator

open QOU.StandardModel.LatticeGreensPoleAndCorrelationLengthN65

section Ring

variable {R : Type*} [CommRing R]

/-- Equal mass per step means equal decay per step, up to inversion. -/
theorem mass_fixes_decay {x y x' y' : R} (h : x * y = 1) (h' : x' * y' = 1)
    (hm : row34LatticeMassSq x y = row34LatticeMassSq x' y') : (x - x') * (x * x' - 1) = 0 := by
  simp only [row34LatticeMassSq] at hm
  linear_combination x * x' * hm - (x * x' * (x - 2) + x') * h + (x * x' * (x' - 2) + x) * h'

/-- Sources `k` steps apart: `n ↦ q⁻ᵏⁿ` solves the equation on the lattice of `k`-steps, away from the origin. -/
theorem sublattice_mode {q qi : R} (hq : q * qi = 1) (G0 : R) (k : ℕ) (n : ℤ) (hn : n ≠ 0) :
    latticeHelmholtz1D (q ^ k) (qi ^ k) (latticeGreenMode G0 (qi ^ k)) n = 0 :=
  (lattice_greens_function_homogeneous_and_wronskian_origin
    (by rw [← mul_pow, hq, one_pow] : q ^ k * qi ^ k = 1) G0).1 n hn

/-- The decay over `k` steps is the `k`-step value of the one-step solution. -/
theorem sublattice_value (G0 qi : R) (k n : ℕ) :
    latticeGreenMode G0 (qi ^ k) n = latticeGreenMode G0 qi (k * n : ℕ) := by
  simp only [latticeGreenMode, Int.natAbs_natCast, pow_mul]

end Ring

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {q qi g : R}

/-- The energy of an attractive pair at separation `n` steps. -/
def pairEnergy (g qi : R) (n : ℕ) : R := -(g * qi ^ n)

/-- The attraction gets weaker at every step. -/
theorem attraction_increases (hq : q * qi = 1) (h1 : 1 < q) (hg : 0 < g) (n : ℕ) :
    pairEnergy g qi n < pairEnergy g qi (n + 1) := by
  have hqi : 0 < qi := by
    by_contra h
    nlinarith [not_lt.mp h]
  have hp : 0 < g * qi ^ (n + 1) := mul_pos hg (pow_pos hqi _)
  have he : g * qi ^ n = q * (g * qi ^ (n + 1)) := by rw [pow_succ]; linear_combination -(g * qi ^ n) * hq
  simp only [pairEnergy, he]
  nlinarith

/-- Among separations of at least `k` steps, the least energy is at `k`. -/
theorem least_at_smallest (hq : q * qi = 1) (h1 : 1 < q) (hg : 0 < g) {k n : ℕ} (h : k ≤ n) :
    pairEnergy g qi k ≤ pairEnergy g qi n :=
  monotone_nat_of_le_succ (fun m => (attraction_increases hq h1 hg m).le) h

/-- No separation of one step or more is a minimum among its neighbours. -/
theorem no_interior_minimum (hq : q * qi = 1) (h1 : 1 < q) (hg : 0 < g) (n : ℕ) :
    ¬ pairEnergy g qi (n + 1) ≤ pairEnergy g qi n :=
  not_le.mpr (attraction_increases hq h1 hg n)

end Ordered

end QOU.Nuclear.SpacingFromOneOperator
