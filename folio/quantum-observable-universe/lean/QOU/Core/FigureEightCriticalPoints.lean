/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Critical points of the `4₁` potential, over any commutative ring

Owner, 2026-12-07: "derivve t3", then "Keep going lean proof what you can". This is the
algebraic part of `docs/audits/2026-12-07-41-borel-singularity-derivation.md` §1.

The Kashaev summand of `4₁` at `x = qᵏ` has potential `V(z) = Li₂(e^{−z}) − Li₂(e^{z})`, and
`V′(z) = log(1 − x⁻¹) + log(1 − x)`. So the critical points are the solutions of
`(1 − x)(1 − x⁻¹) = 1`. Here `x⁻¹` is carried as a witness `xi`, `x · xi = 1`, so that the
statements hold over any commutative ring.

* `critical_iff`: `(1 − x)(1 − xi) = 1 ↔ x² − x + 1 = 0`.
* `vieta`: two distinct critical points `x₊ ≠ x₋` satisfy `x₊ + x₋ = 1` and `x₊ x₋ = 1`, so
  each is the other's inverse.
* `conj_root`: if `x` is a root, so is `1 − x`, the other root. This is the Galois swap
  `√−3 ↦ −√−3` of `x± = (1 ± √−3)/2`.
* `sixth_root`: every root satisfies `x³ = −1`, hence `x⁶ = 1`. The critical points are the
  primitive sixth roots of unity `e^{±iπ/3}`.

The critical values `V(x±) = ∓ i Vol(4₁)` need `Li₂`, so they are a naming bridge
(`Bridges/Periods/`) and are not stated here.
-/

set_option autoImplicit false

namespace QOU.Core.FigureEightCriticalPoints

variable {R : Type*} [CommRing R]

/-- The critical equation of the `4₁` potential is `x² − x + 1 = 0`. -/
theorem critical_iff {x xi : R} (h : x * xi = 1) :
    (1 - x) * (1 - xi) = 1 ↔ x ^ 2 - x + 1 = 0 := by
  constructor
  · intro hc
    linear_combination (-x) * hc + (x - 1) * h
  · intro hr
    have hxi : xi = 1 - x := by linear_combination xi * hr - (x - 1) * h
    rw [hxi]
    linear_combination (-1 : R) * hr

/-- The other root: `1 − x`. -/
theorem conj_root {x : R} (hr : x ^ 2 - x + 1 = 0) : (1 - x) ^ 2 - (1 - x) + 1 = 0 := by
  linear_combination hr

/-- A root is its own conjugate's inverse: `x (1 − x) = 1`. -/
theorem mul_conj {x : R} (hr : x ^ 2 - x + 1 = 0) : x * (1 - x) = 1 := by
  linear_combination -hr

/-- Every root is a cube root of `−1`, hence a sixth root of unity. -/
theorem cube_eq_neg_one {x : R} (hr : x ^ 2 - x + 1 = 0) : x ^ 3 = -1 := by
  linear_combination (x + 1) * hr

theorem sixth_root {x : R} (hr : x ^ 2 - x + 1 = 0) : x ^ 6 = 1 := by
  have h3 := cube_eq_neg_one hr
  calc x ^ 6 = (x ^ 3) ^ 2 := by ring
    _ = 1 := by rw [h3]; ring

/-- Vieta: two distinct roots (in a domain) sum to `1` and multiply to `1`. -/
theorem vieta [IsDomain R] {x y : R} (hx : x ^ 2 - x + 1 = 0) (hy : y ^ 2 - y + 1 = 0)
    (hne : x ≠ y) : x + y = 1 ∧ x * y = 1 := by
  have hsum : x + y = 1 := by
    have h : (x - y) * (x + y - 1) = 0 := by linear_combination hx - hy
    rcases mul_eq_zero.mp h with h0 | h1
    · exact absurd (sub_eq_zero.mp h0) hne
    · linear_combination h1
  refine ⟨hsum, ?_⟩
  have hy' : y = 1 - x := by linear_combination hsum
  rw [hy']
  exact mul_conj hx

end QOU.Core.FigureEightCriticalPoints
