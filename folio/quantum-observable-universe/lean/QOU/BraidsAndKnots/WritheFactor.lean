/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Tactic

/-!
# A multiplicative factor on three-strand words is a power of the writhe

Bean `qou-6gf9`. Audit: `docs/audits/2026-12-26-mu-p-writhe-rule.md`.

Let `a, b` be two crossings with `a b a = b a b`, and let `χ` be a multiplicative map to a
commutative group. Then `χ a = χ b = u`, and `χ` of a word is `u` to its exponent sum. On the
particle words, relative to the electron word `a b a`:

* `muon_factor`: the muon word `a⁴ b⁻¹` has factor `1`, for every `u`;
* `proton_factor`: the proton word `(a b⁻¹)³` has factor `u⁻³`;
* `tau_factor`: the tau word `a⁶ b⁻¹` has factor `u²`;
* `factor_trivial_of_stabilisation`: a factor unchanged by adding a strand with one crossing,
  `χ b = 1`, is trivial. So no such factor is an invariant of the closed link.

* `sq_eq_one_of_inverse_invariant`: a multiplicative function that takes the same value on a word and
  on its inverse, as a volume does, has square `1` (`eq_one_of_inverse_invariant`: over an ordered
  ring, a positive one is constantly `1`). So a law read from the volume of the ratio word cannot
  multiply when words are stacked; only a separate factor of it can.

That the mass laws carry a multiplicative factor is an assumption, not proved here. No measured
value is used.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.WritheFactor

variable {G M : Type*} [Group G] [CommGroup M] {a b : G}

/-- The two crossings have the same factor. -/
theorem factor_eq (χ : G →* M) (h : a * b * a = b * a * b) : χ a = χ b := by
  have e := congrArg χ h
  simp only [map_mul] at e
  rw [mul_comm (χ b) (χ a)] at e
  exact mul_left_cancel e

/-- The muon word carries no factor relative to the electron word. -/
theorem muon_factor (χ : G →* M) (h : a * b * a = b * a * b) :
    χ (a ^ 4 * b⁻¹) = χ (a * b * a) := by
  simp only [map_mul, map_pow, map_inv, factor_eq χ h]
  rw [pow_succ, mul_inv_cancel_right, pow_three']

/-- The proton word carries `u⁻³` relative to the electron word. -/
theorem proton_factor (χ : G →* M) (h : a * b * a = b * a * b) :
    χ ((a * b⁻¹) ^ 3) = χ (a * b * a) * (χ b)⁻¹ ^ 3 := by
  simp only [map_mul, map_pow, map_inv, factor_eq χ h]
  group

/-- The tau word carries `u²` relative to the electron word. -/
theorem tau_factor (χ : G →* M) (h : a * b * a = b * a * b) :
    χ (a ^ 6 * b⁻¹) = χ (a * b * a) * χ b ^ 2 := by
  simp only [map_mul, map_pow, map_inv, factor_eq χ h]
  group

/-- A factor that ignores one added crossing ignores every crossing. -/
theorem factor_trivial_of_stabilisation (χ : G →* M) (h : a * b * a = b * a * b)
    (hs : χ b = 1) : χ a = 1 := (factor_eq χ h).trans hs

/-- A multiplicative function that does not see inversion has square one. -/
theorem sq_eq_one_of_inverse_invariant {R : Type*} [CommRing R] (f : G →* R)
    (hf : ∀ w, f w⁻¹ = f w) (w : G) : f w ^ 2 = 1 := by
  have h : f w * f w⁻¹ = 1 := by rw [← map_mul, mul_inv_cancel, map_one]
  rwa [hf, ← sq] at h

/-- Over an ordered ring a positive one is constantly one. -/
theorem eq_one_of_inverse_invariant {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (f : G →* R) (hf : ∀ w, f w⁻¹ = f w) (hpos : ∀ w, 0 < f w) (w : G) :
    f w = 1 :=
  (pow_eq_one_iff_of_nonneg (hpos w).le two_ne_zero).1 (sq_eq_one_of_inverse_invariant f hf w)

end QOU.BraidKnot.WritheFactor
