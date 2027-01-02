/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.ExchangeGyrator
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Fintype.BigOperators

/-!
# A bond on spin and isospin together (bean qou-6ldx)

A nucleon has two spin states and two isospin states. The bond between two nucleons is `1 - σ τ⁻¹`, where `σ` is the crossing on the
spins and `τ` the crossing on the isospins, so the two cross with opposite signs.

* `bond_deuteron`, `bond_neutrons`, `bond_odd`, `bond_even`: on spin one and isospin zero the bond is `q (q + p)`; on spin zero and
  isospin one it is `p (q + p)`; on the other two kinds of pairs it is zero. So the second is `p²` times the first.
* `triton_value`, `alpha_value`: at `q = 1`, the two kinds of bonds on all pairs of three nucleons, two of them neutrons, and of four
  nucleons with all four states, in the antisymmetric state.
* `neutrons_no_gain`, `window`: what the cost of a bond must be for two neutrons to gain nothing while three and four nucleons gain
  more than their proton-neutron pairs, and when such a cost exists.
-/

namespace QOU.Nuclear.SpinIsospinBond

open ExchangeGyrator Finset

section Two

variable {R : Type*} [CommRing R]

/-- The inverse crossing. -/
def crossInv (q p : R) (χ : Fin 2 → Fin 2 → R) : Fin 2 → Fin 2 → R := fun a b => cross q p χ a b - (q - p) * χ a b

theorem cross_crossInv {q p : R} (h : q * p = 1) (χ : Fin 2 → Fin 2 → R) (a b : Fin 2) :
    crossInv q p (cross q p χ) a b = χ a b := by
  rw [crossInv, cross_skein h]; ring

/-- The bond on the product of a spin state and an isospin state. -/
def bond2 (q p : R) (φ χ : Fin 2 → Fin 2 → R) (a b c d : Fin 2) : R :=
  φ a b * χ c d - cross q p φ a b * crossInv q p χ c d

/-- Isospin or spin one: the crossing is `q`. -/
def IsOne (q p : R) (φ : Fin 2 → Fin 2 → R) : Prop := ∀ a b, cross q p φ a b = q * φ a b

/-- Isospin or spin zero: the crossing is `-p`. -/
def IsZero (q p : R) (φ : Fin 2 → Fin 2 → R) : Prop := ∀ a b, cross q p φ a b = -p * φ a b

/-- The pair of isospin zero, and the three states of isospin one. -/
theorem isZero_singlet {q p : R} (h : q * p = 1) : IsZero q p (singlet q) := fun a b => by
  have := bond_singlet h a b; unfold bond at this; linear_combination -this

theorem isOne_triplet {q p : R} (h : q * p = 1) : IsOne q p (triplet q) := fun a b => by
  have := bond_triplet h a b; unfold bond at this; linear_combination -this

theorem isOne_like (q p : R) (c : Fin 2) : IsOne q p (pt c c) := fun a b => by
  fin_cases c <;> fin_cases a <;> fin_cases b <;> simp [cross, pt]

variable {q p : R} {φ χ : Fin 2 → Fin 2 → R}

theorem bond_deuteron (h : q * p = 1) (hφ : IsOne q p φ) (hχ : IsZero q p χ) (a b c d : Fin 2) :
    bond2 q p φ χ a b c d = q * (q + p) * (φ a b * χ c d) := by
  rw [bond2, crossInv, hφ, hχ]; linear_combination (-(φ a b * χ c d)) * h

theorem bond_neutrons (h : q * p = 1) (hφ : IsZero q p φ) (hχ : IsOne q p χ) (a b c d : Fin 2) :
    bond2 q p φ χ a b c d = p * (q + p) * (φ a b * χ c d) := by
  rw [bond2, crossInv, hφ, hχ]; linear_combination (-(φ a b * χ c d)) * h

theorem bond_odd (h : q * p = 1) (hφ : IsOne q p φ) (hχ : IsOne q p χ) (a b c d : Fin 2) :
    bond2 q p φ χ a b c d = 0 := by
  rw [bond2, crossInv, hφ, hχ]; linear_combination (-(φ a b * χ c d)) * h

theorem bond_even (h : q * p = 1) (hφ : IsZero q p φ) (hχ : IsZero q p χ) (a b c d : Fin 2) :
    bond2 q p φ χ a b c d = 0 := by
  rw [bond2, crossInv, hφ, hχ]; linear_combination (-(φ a b * χ c d)) * h

end Two

section Many

/-- The exchange of the spins, and of the isospins, of two labels; the label is twice the isospin plus the spin. -/
def sp (a b : Fin 4) : Fin 4 := if a.val / 2 = 0 then (if b.val % 2 = 0 then 0 else 1) else (if b.val % 2 = 0 then 2 else 3)

/-- The antisymmetric state of four nucleons, up to a factor. -/
def alpha (a b c d : Fin 4) : ℤ :=
  ((b : ℤ) - a) * ((c : ℤ) - a) * ((d : ℤ) - a) * ((c : ℤ) - b) * ((d : ℤ) - b) * ((d : ℤ) - c)

/-- The antisymmetric state of two neutrons of both spins and a proton, up to a factor. -/
def triton (a b c : Fin 4) : ℤ := if a = 3 ∨ b = 3 ∨ c = 3 then 0 else ((b : ℤ) - a) * ((c : ℤ) - a) * ((c : ℤ) - b)

/-- Twice the bond of the deuteron kind (`ε = 1`) or of the other kind (`ε = -1`) on two labels, at `q = 1`. -/
def kind (ε : ℤ) (f : Fin 4 → Fin 4 → ℤ) (a b : Fin 4) : ℤ :=
  f a b + ε * f (sp a b) (sp b a) - ε * f (sp b a) (sp a b) - f b a

theorem triton_value : ∀ ε : ℤ, ε = 1 ∨ ε = -1 →
    ∑ a, ∑ b, ∑ c, triton a b c * (kind ε (fun x y => triton x y c) a b + kind ε (fun x y => triton x b y) a c +
      kind ε (fun x y => triton a x y) b c) = 2 * 3 * ∑ a, ∑ b, ∑ c, triton a b c ^ 2 := by
  rintro ε (rfl | rfl) <;> decide +kernel

theorem alpha_value : ∀ ε : ℤ, ε = 1 ∨ ε = -1 →
    ∑ a, ∑ b, ∑ c, ∑ d, alpha a b c d * (kind ε (fun x y => alpha x y c d) a b + kind ε (fun x y => alpha x b y d) a c +
      kind ε (fun x y => alpha x b c y) a d + kind ε (fun x y => alpha a x y d) b c +
      kind ε (fun x y => alpha a x c y) b d + kind ε (fun x y => alpha a b x y) c d) =
        2 * 6 * ∑ a, ∑ b, ∑ c, ∑ d, alpha a b c d ^ 2 := by
  rintro ε (rfl | rfl) <;> decide +kernel

end Many

section Window

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Neutrons alone have isospin one in every pair. If each of `m` bonds is worth at most `2 s g` and `2 s g ≤ k`, nothing is gained. -/
theorem neutrons_no_gain {g k s m v : R} (hm : 0 ≤ m) (hv : v ≤ 2 * s * g * m) (hk : 2 * s * g ≤ k) : 0 ≤ k * m - v := by
  nlinarith [mul_nonneg (sub_nonneg.mpr hk) hm]

/-- With three bonds three nucleons gain more than a deuteron, and with six bonds four nucleons gain more than two deuterons, exactly
when `2 k < (1 + 3 s) g`. -/
theorem window {g k s : R} :
    (2 * g - k < 3 * ((1 + s) * g - k) ↔ 2 * k < (1 + 3 * s) * g) ∧
      (2 * (2 * g - k) < 6 * ((1 + s) * g - k) ↔ 2 * k < (1 + 3 * s) * g) := by
  constructor <;> constructor <;> intro h <;> linarith

/-- There is a cost `k` with `g ≤ k`, `2 s g ≤ k` and `2 k < (1 + 3 s) g` exactly when `1 < 3 s` and `s < 1`. -/
theorem window_nonempty {g s : R} (hg : 0 < g) :
    (∃ k, g ≤ k ∧ 2 * s * g ≤ k ∧ 2 * k < (1 + 3 * s) * g) ↔ 1 < 3 * s ∧ s < 1 := by
  constructor
  · rintro ⟨k, h1, h2, h3⟩
    exact ⟨lt_of_mul_lt_mul_right (by linarith) hg.le, lt_of_mul_lt_mul_right (by linarith) hg.le⟩
  · rintro ⟨h1, h2⟩
    have a := mul_lt_mul_of_pos_right h1 hg
    have b := mul_lt_mul_of_pos_right h2 hg
    exact ⟨max g (2 * s * g), le_max_left _ _, le_max_right _ _, by
      rcases max_cases g (2 * s * g) with ⟨h, _⟩ | ⟨h, _⟩ <;> rw [h] <;> linarith⟩

end Window

end QOU.Nuclear.SpinIsospinBond
