/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.StandardModel.HyperchargeWittOrientation
import Mathlib.Data.Complex.Basic

/-!
# Relative signs of the open ± rows, and where the Witt orientation sits

Bean `qou-pm7s` (epic "One ordering choice fixes every open ± sign"). Owner ruling 2026-12-04:
"Two bits, record both, adopt none" — every open sign is conditional on the time bit `χ`
(`σ ↦ σ⁻¹`, `q ↦ q⁻¹`) and the complex bit `C` (complex conjugation). This file finishes the
bookkeeping: each open sign is a fixed relative sign times a character of `(χ, C)`.

## Results

1. `two_bit_sign_eq` — a sign on `ℤˣ × ℤˣ` that flips with the first bit and ignores the second
   is `s₀ · χ`; `two_bit_sign_eq_C` the same for `C`; `two_bit_sign_eq_prod`: one that flips with
   each bit separately is `s₀ · χ · C`, so it is fixed by the product bit `χ·C`.
   With `OneOrderingSignBits.equivariant_sign_eq` (one bit) these are all the possibilities: every open
   sign is one of `s₀`, `s₀χ`, `s₀C`, `s₀χC`.
2. `conj_zpow_eq_inv` — on the unit circle, complex conjugation of a twist `θ = ζᵏ` is `θ⁻¹`,
   which is also what reversing the braiding does to a twist. `twist_exponent_actions`: on twist
   exponents in `ℤ/N` both `χ` and `C` act by `k ↦ −k`.
3. `witt_common_orientation_sign` — so the common orientation of the hypercharge glue
   (`HyperchargeWitt.glue_common_orientation`, the form `q ↦ −q`) is flipped by `χ` and by `C`
   separately and is fixed by `χ·C`: it is the row `s₀ · χ · C`.
4. `witt_relative_bits_derived` — the two relative orientation bits of the glue
   (hypercharge against colour and isospin, colour against isospin) are not free: the glue
   forces `ε₃ = ε₂ = ε_Y` (`glue_orientations_iff`). They are derived relative signs `+1`,
   neither `χ` nor `C`.
5. `witt_blind_to_Y_sign` — the sign of `Y` (`n ↦ −n`) is invisible to the glue in **both**
   common orientations, so the Witt route assigns `Y` to no bit. Its bit comes from elsewhere:
   `C` (Bring's `c`, `BringOrientation.minus_copy_c_flips`) relative to the `T₃` order
   (`TwistChargeAnomaly.hypercharge_sign_is_neutrino_isospin`).

Integer, `ZMod` and complex algebra only. No empirical value enters. No sign is adopted.
-/

namespace QOU.StandardModel.SignBitsRelativeSigns

/-! ## 1. Characters of two bits -/

/-- A sign that flips with the first bit and ignores the second is `s₀ · χ`. -/
theorem two_bit_sign_eq (s : ℤˣ × ℤˣ → ℤˣ) (h₁ : ∀ a b, s (-a, b) = -s (a, b))
    (h₂ : ∀ a b, s (a, -b) = s (a, b)) (a b : ℤˣ) : s (a, b) = s (1, 1) * a := by
  rcases Int.units_eq_one_or a with rfl | rfl <;>
    rcases Int.units_eq_one_or b with rfl | rfl <;> simp [h₁, h₂]

/-- A sign that ignores the first bit and flips with the second is `s₀ · C`. -/
theorem two_bit_sign_eq_C (s : ℤˣ × ℤˣ → ℤˣ) (h₁ : ∀ a b, s (-a, b) = s (a, b))
    (h₂ : ∀ a b, s (a, -b) = -s (a, b)) (a b : ℤˣ) : s (a, b) = s (1, 1) * b := by
  rcases Int.units_eq_one_or a with rfl | rfl <;>
    rcases Int.units_eq_one_or b with rfl | rfl <;> simp [h₁, h₂]

/-- A sign that flips with each bit separately is `s₀ · χ · C`. -/
theorem two_bit_sign_eq_prod (s : ℤˣ × ℤˣ → ℤˣ) (h₁ : ∀ a b, s (-a, b) = -s (a, b))
    (h₂ : ∀ a b, s (a, -b) = -s (a, b)) (a b : ℤˣ) : s (a, b) = s (1, 1) * (a * b) := by
  rcases Int.units_eq_one_or a with rfl | rfl <;>
    rcases Int.units_eq_one_or b with rfl | rfl <;> simp [h₁, h₂]

/-- Such a sign is fixed by the product bit. -/
theorem prod_sign_fixed_by_product (s : ℤˣ × ℤˣ → ℤˣ) (h₁ : ∀ a b, s (-a, b) = -s (a, b))
    (h₂ : ∀ a b, s (a, -b) = -s (a, b)) (a b : ℤˣ) : s (-a, -b) = s (a, b) := by
  rw [h₁, h₂, neg_neg]

/-! ## 2. On twists, `χ` and `C` act the same way -/

open Complex in
/-- On the unit circle, conjugating a twist `ζᵏ` gives `(ζᵏ)⁻¹`. -/
theorem conj_zpow_eq_inv (ζ : ℂ) (h : normSq ζ = 1) (k : ℤ) :
    (starRingEnd ℂ) (ζ ^ k) = (ζ ^ k)⁻¹ := by
  have hk : normSq (ζ ^ k) = 1 := by rw [map_zpow₀, h, one_zpow]
  rw [inv_def, hk]; simp

/-- The action of a bit on twist exponents `k ∈ ℤ/N` (`θ = ζᵏ`): reversing the braiding sends
`θ ↦ θ⁻¹`, conjugation sends `θ ↦ θ̄ = θ⁻¹`; both are `k ↦ −k`. -/
def bitOnExponent {N : ℕ} (o : ℤˣ) (k : ZMod N) : ZMod N := ((o : ℤ) : ZMod N) * k

theorem twist_exponent_actions {N : ℕ} (k : ZMod N) :
    bitOnExponent (-1) k = -k ∧ bitOnExponent 1 k = k := by
  simp [bitOnExponent]

/-- The pair `(χ, C)` acts on twist exponents through the product `χ·C`. -/
theorem pair_acts_by_product {N : ℕ} (χ C : ℤˣ) (k : ZMod N) :
    bitOnExponent χ (bitOnExponent C k) = bitOnExponent (χ * C) k := by
  simp [bitOnExponent, mul_assoc]

/-! ## 3–5. The hypercharge glue -/

open QOU.StandardModel.HyperchargeWitt

/-- The common orientation of the glue as a sign of `(χ, C)`: the orientation of the form
after acting on all exponents by `χ·C`. -/
def wittOrientation (o : ℤˣ × ℤˣ) : ℤˣ := o.1 * o.2

/-- **The common Witt orientation reads `χ·C`.** It flips with each bit separately and is fixed
by the product bit. -/
theorem witt_common_orientation_sign :
    (∀ a b, wittOrientation (-a, b) = -wittOrientation (a, b)) ∧
      (∀ a b, wittOrientation (a, -b) = -wittOrientation (a, b)) ∧
      (∀ a b, wittOrientation (-a, -b) = wittOrientation (a, b)) := by
  refine ⟨fun a b => ?_, fun a b => ?_, fun a b => ?_⟩ <;> simp [wittOrientation]

/-- **The relative Witt bits are derived, not free:** the glue holds iff the three factor
orientations agree. So both relative signs are `+1`, and only the common orientation remains. -/
theorem witt_relative_bits_derived (e₃ e₂ eY : Bool) (n : ZMod 30)
    (h : Isotropic (qor e₃ e₂ eY) (diagFamily n)) : e₃ = e₂ ∧ e₂ = eY :=
  ((glue_orientations_iff e₃ e₂ eY n).1 h).1

/-- **The glue is blind to the sign of `Y` in both common orientations.** -/
theorem witt_blind_to_Y_sign (e : Bool) (n : ZMod 30) :
    Isotropic (qor e e e) (diagFamily (-n)) ↔ Isotropic (qor e e e) (diagFamily n) := by
  rw [glue_orientations_iff, glue_orientations_iff]
  constructor <;> rintro ⟨h, h5 | h5⟩ <;> refine ⟨h, ?_⟩
  · right; rw [← neg_neg n, h5]
  · left; rw [← neg_neg n, h5]; decide
  · right; rw [h5]
  · left; rw [h5]; decide

end QOU.StandardModel.SignBitsRelativeSigns
