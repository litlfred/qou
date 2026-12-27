/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Hopping between sites that each have one isospin direction

Let the isospin state of a site be `(c, s)` on one half of the sites and `(c, -s)` on the other, with `c² + s² = 1`: `c²` is the
chance of a neutron and `s²` that of a proton, the same on every site, so `x = c² - s²` is `(N - Z)/A`.

* `overlap_across`: a hop between the halves carries the factor `x`; `overlap_within`: a hop inside a half carries `1`;
* `cross_sq`: the unlike part of a pair across the halves is `1 - x²`;
* `motion_never_raises`: let the energy of motion be `e₀ + x e₁` on a set of states closed under the change of sign on one half,
  which keeps `e₀` and reverses `e₁`. Then for every `x` some state lies no higher than the best state at `x = 0`.

So when each site has one direction, motion does not oppose an excess of neutrons. This is the opposite of filling
separate proton and neutron levels.
-/

set_option autoImplicit false

namespace QOU.Nuclear.CantedHopOverlap

variable {R : Type*} [CommRing R]

theorem overlap_across {c s x : R} (hx : x = c ^ 2 - s ^ 2) : c * c + s * -s = x := by
  rw [hx]; ring

theorem overlap_within {c s : R} (h : c ^ 2 + s ^ 2 = 1) : c * c + s * s = 1 := by
  linear_combination h

/-- `(2cs)² = 1 - x²`. -/
theorem cross_sq {c s x : R} (h : c ^ 2 + s ^ 2 = 1) (hx : x = c ^ 2 - s ^ 2) :
    (2 * c * s) ^ 2 = 1 - x ^ 2 := by
  rw [hx]
  linear_combination (c ^ 2 + s ^ 2 + 1) * h

/-- Motion never raises the least energy above its value at `x = 0`. -/
theorem motion_never_raises [LinearOrder R] [IsStrictOrderedRing R] {S : Type*} (e₀ e₁ : S → R)
    (flip : S → S) (h₀ : ∀ a, e₀ (flip a) = e₀ a) (h₁ : ∀ a, e₁ (flip a) = -e₁ a) (a : S) (x : R) :
    ∃ b, e₀ b + x * e₁ b ≤ e₀ a := by
  rcases le_total (x * e₁ a) 0 with h | h
  · exact ⟨a, by linarith⟩
  · refine ⟨flip a, ?_⟩
    rw [h₀, h₁]
    linarith

end QOU.Nuclear.CantedHopOverlap
