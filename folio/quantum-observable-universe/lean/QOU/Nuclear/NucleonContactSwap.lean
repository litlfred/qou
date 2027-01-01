/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Module
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring

/-!
# The bond between one quark of each nucleon

`e₀ e₁ e₂ e₃` are Temperley-Lieb elements (`e = q - σ`) on neighbouring quark strands with loop value `d = [2]`, over any commutative
ring and without fractions. One nucleon sits on the strands of `e₀, e₁`, and `e₂` is the contact. `u = d - e₀` is `d` times the
projector onto isospin 1 of the first two quarks, `G = u e₁ u` is `d (d² - 1)` times the nucleon projector `p`, and
`F = u e₁ e₀ e₂ e₁ u` is `d (d² - 1)` times the nucleon bond `E`.

* `contact`: `p e₂ p = (d/[3]) p - (1/[3]) E` with `[3] = d² - 1`, so the swap coefficient of this inner state is `-1/[3]`.
* `bond_sq`, `bond_next`: `E` is again a Temperley-Lieb element, so the step can be repeated for the second nucleon.
* `isospin_zero`, `isospin_one`, `ratio_le`: the value of the contact in the two isospin channels, given the one-nucleon average, and
  the bound `2/3` on their ratio, all cleared of denominators.
* `self_reproducing`, `bond_is_two_photons`: which photon `1 + φσ` squares to a multiple of itself.

That the average over the inner states is the mean of the two cases is by hand (`docs/audits/2026-12-27-contact-between-nucleons.md`).
No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.NucleonContactSwap

section Contact
variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {d : R} {e₀ e₁ e₂ e₃ : A}

/-- `u² = d u` for `u = d - e₀`. -/
theorem u_sq (h0 : e₀ * e₀ = d • e₀) :
    (d • (1 : A) - e₀) * (d • (1 : A) - e₀) = d • (d • (1 : A) - e₀) := by
  rw [sub_mul, mul_sub, mul_sub, h0]; simp only [smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
  module

/-- `e₁ u e₁ = [3] e₁`. -/
theorem e1_u_e1 (h1 : e₁ * e₁ = d • e₁) (h101 : e₁ * e₀ * e₁ = e₁) :
    e₁ * (d • (1 : A) - e₀) * e₁ = (d ^ 2 - 1) • e₁ := by
  rw [mul_sub, sub_mul, h101]; simp only [mul_smul_comm, smul_mul_assoc, mul_one, h1]; module

/-- `p² = p`. -/
theorem nucleon_sq (u G : A) (hu : u * u = d • u) (h : e₁ * u * e₁ = (d ^ 2 - 1) • e₁)
    (hG : G = u * e₁ * u) : G * G = (d * (d ^ 2 - 1)) • G := by
  subst hG
  calc u * e₁ * u * (u * e₁ * u) = u * e₁ * (u * u) * e₁ * u := by noncomm_ring
    _ = d • (u * (e₁ * u * e₁) * u) := by rw [hu]; simp only [mul_smul_comm, smul_mul_assoc, mul_assoc]
    _ = _ := by rw [h]; simp only [mul_smul_comm, smul_mul_assoc, smul_smul]

/-- The contact between the nucleon and the next strand. -/
theorem contact (u G F : A) (hu : u * u = d • u) (hdef : u = d • (1 : A) - e₀)
    (hc : u * e₂ = e₂ * u) (h02 : e₀ * e₂ = e₂ * e₀) (h121 : e₁ * e₂ * e₁ = e₁)
    (hG : G = u * e₁ * u) (hF : F = u * e₁ * e₀ * e₂ * e₁ * u) :
    G * e₂ * G = (d ^ 2) • G - d • F := by
  have k : e₁ * e₂ * u * e₁ = d • e₁ - e₁ * e₀ * e₂ * e₁ := by
    rw [hdef, mul_sub, sub_mul]; simp only [mul_smul_comm, smul_mul_assoc, mul_one, h121]
    rw [mul_assoc e₁ e₂ e₀, ← h02, ← mul_assoc]
  subst hG hF
  calc u * e₁ * u * e₂ * (u * e₁ * u) = u * e₁ * (u * e₂) * u * e₁ * u := by noncomm_ring
    _ = u * e₁ * e₂ * (u * u) * e₁ * u := by rw [hc]; noncomm_ring
    _ = d • (u * (e₁ * e₂ * u * e₁) * u) := by
        rw [hu]; simp only [mul_smul_comm, smul_mul_assoc, mul_assoc]
    _ = _ := by
        rw [k]; simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, smul_sub, smul_smul,
          mul_assoc, pow_two]

/-- `E² = [2] E`: the nucleon bond is a bond. -/
theorem bond_sq (u F : A) (hu : u * u = d • u) (h : e₁ * u * e₁ = (d ^ 2 - 1) • e₁)
    (h2 : e₂ * e₂ = d • e₂) (h02 : e₀ * e₂ = e₂ * e₀) (h010 : e₀ * e₁ * e₀ = e₀)
    (hF : F = u * e₁ * e₀ * e₂ * e₁ * u) : F * F = (d * (d * (d ^ 2 - 1))) • F := by
  have k : e₀ * e₂ * e₁ * (e₀ * e₂) = d • (e₀ * e₂) := by
    calc e₀ * e₂ * e₁ * (e₀ * e₂) = e₂ * (e₀ * e₁ * e₀) * e₂ := by nth_rewrite 1 [h02]; noncomm_ring
      _ = e₀ * (e₂ * e₂) := by rw [h010, ← h02, mul_assoc]
      _ = _ := by rw [h2, mul_smul_comm]
  subst hF
  calc u * e₁ * e₀ * e₂ * e₁ * u * (u * e₁ * e₀ * e₂ * e₁ * u)
      = u * e₁ * e₀ * e₂ * e₁ * (u * u) * e₁ * e₀ * e₂ * e₁ * u := by noncomm_ring
    _ = d • (u * e₁ * e₀ * e₂ * (e₁ * u * e₁) * e₀ * e₂ * e₁ * u) := by
        rw [hu]; simp only [mul_smul_comm, smul_mul_assoc, mul_assoc]
    _ = (d * (d ^ 2 - 1)) • (u * e₁ * (e₀ * e₂ * e₁ * (e₀ * e₂)) * e₁ * u) := by
        rw [h]; simp only [mul_smul_comm, smul_mul_assoc, mul_assoc, smul_smul]
    _ = _ := by
        rw [k]; simp only [mul_smul_comm, smul_mul_assoc, mul_assoc, smul_smul]
        congr 1; ring

/-- `E e₃ E = E`: with the next bond the nucleon behaves like a single strand, so the same step
applies again to the second nucleon and the two coefficients multiply. -/
theorem bond_next (u F : A) (hu : u * u = d • u) (h : e₁ * u * e₁ = (d ^ 2 - 1) • e₁)
    (hc : u * e₃ = e₃ * u) (h13 : e₁ * e₃ = e₃ * e₁) (h03 : e₀ * e₃ = e₃ * e₀)
    (h02 : e₀ * e₂ = e₂ * e₀) (h010 : e₀ * e₁ * e₀ = e₀) (h232 : e₂ * e₃ * e₂ = e₂)
    (hF : F = u * e₁ * e₀ * e₂ * e₁ * u) : F * e₃ * F = (d * (d ^ 2 - 1)) • F := by
  have k : e₀ * e₂ * e₃ * e₁ * (e₀ * e₂) = e₀ * e₂ := by
    calc e₀ * e₂ * e₃ * e₁ * (e₀ * e₂) = e₂ * (e₀ * e₃) * e₁ * e₀ * e₂ := by
          nth_rewrite 1 [h02]; noncomm_ring
      _ = e₂ * e₃ * (e₀ * e₁ * e₀) * e₂ := by rw [h03]; noncomm_ring
      _ = e₂ * e₃ * (e₀ * e₂) := by rw [h010, mul_assoc (e₂ * e₃)]
      _ = e₂ * e₃ * e₂ * e₀ := by rw [h02, ← mul_assoc]
      _ = _ := by rw [h232, h02]
  subst hF
  calc u * e₁ * e₀ * e₂ * e₁ * u * e₃ * (u * e₁ * e₀ * e₂ * e₁ * u)
      = u * e₁ * e₀ * e₂ * e₁ * (u * e₃) * u * e₁ * e₀ * e₂ * e₁ * u := by noncomm_ring
    _ = u * e₁ * e₀ * e₂ * (e₁ * e₃) * (u * u) * e₁ * e₀ * e₂ * e₁ * u := by
        rw [hc]; noncomm_ring
    _ = d • (u * e₁ * e₀ * e₂ * e₃ * (e₁ * u * e₁) * e₀ * e₂ * e₁ * u) := by
        rw [hu, h13]; simp only [mul_smul_comm, smul_mul_assoc, mul_assoc]
    _ = (d * (d ^ 2 - 1)) • (u * e₁ * (e₀ * e₂ * e₃ * e₁ * (e₀ * e₂)) * e₁ * u) := by
        rw [h]; simp only [mul_smul_comm, smul_mul_assoc, mul_assoc, smul_smul]
    _ = _ := by rw [k]; simp only [mul_assoc]

end Contact

/-! ## The two channels

`c` and `k` are the mean constant and the mean swap coefficient of one nucleon: `2 D c = d`, `2 D k = D - 1` with `D = [3]`.
The contact is `c + k (c + k e)` with `e = d` on isospin 0 and `e = 0` on isospin 1. -/

section Channels
variable {R : Type*} [CommRing R] {d D c k : R}

/-- Isospin 0: the value is `d³ / (4 D)`. -/
theorem isospin_zero (hc : 2 * D * c = d) (hk : 2 * D * k = D - 1) (h : d ^ 2 = D + 1) :
    4 * D ^ 2 * (c + k * (c + k * d)) = D * d ^ 3 := by
  linear_combination (2 * D + (D - 1)) * hc + (2 * D * c + d * (2 * D * k) + d * (D - 1)) * hk - d * D * h

/-- Isospin 1: the value is `d (3 D - 1) / (4 D²)`. -/
theorem isospin_one (hc : 2 * D * c = d) (hk : 2 * D * k = D - 1) :
    4 * D ^ 2 * (c + k * (c + k * 0)) = d * (3 * D - 1) := by
  linear_combination (2 * D + (D - 1)) * hc + (2 * D * c) * hk

/-- The swap coefficient of two nucleons: `k² = ((q² + q⁻²) / (2 [3]))²`, with `p = q⁻¹`. -/
theorem swap_coefficient {q p : R} (hD : D = q ^ 2 + 1 + p ^ 2) (hk : 2 * D * k = D - 1) :
    (2 * D) ^ 2 * k ^ 2 = (q ^ 2 + p ^ 2) ^ 2 := by
  have : 2 * D * k = q ^ 2 + p ^ 2 := by rw [hk, hD]; ring
  rw [← mul_pow, this]

/-- The ratio `(3 D - 1) / (D (D + 1))` of the two channels is at most `2/3` when `D ≥ 3`. -/
theorem ratio_le [LinearOrder R] [IsStrictOrderedRing R] (hD : 3 ≤ D) :
    3 * (3 * D - 1) ≤ 2 * (D * (D + 1)) := by
  nlinarith [mul_nonneg (show (0 : R) ≤ 2 * D - 1 by linarith) (sub_nonneg.2 hD)]

end Channels

/-! ## Photons at the contact -/

section Photon

/-- Comparing coefficients of `1` and `σ` in `(1 + φσ)² = c (1 + φσ)` with `φ ≠ 0` forces `φ = q` or `φ = -q⁻¹`; here `p = q⁻¹`. -/
theorem self_reproducing {R : Type*} [CommRing R] [NoZeroDivisors R] {q p φ c : R} (hq : q * p = 1) (hφ : φ ≠ 0)
    (h1 : 1 + φ ^ 2 = c) (h2 : 2 * φ + (q - p) * φ ^ 2 = c * φ) : φ = q ∨ φ = -p := by
  have h3 : φ * ((φ - q) * (φ + p)) = 0 := by
    subst h1
    linear_combination (-1 : R) * h2 - φ * hq
  rcases mul_eq_zero.1 ((mul_eq_zero.1 h3).resolve_left hφ) with h | h
  · exact Or.inl (sub_eq_zero.1 h)
  · exact Or.inr (eq_neg_of_add_eq_zero_left h)

/-- The bond `e = q - σ` is, up to the factor `q + q⁻¹`, a product of two equal photons. -/
theorem bond_is_two_photons {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {q p : R}
    (hqp : q * p = 1) {s : A} (hs : s * s = (q - p) • s + 1) :
    (q • (1 - p • s)) * (q • (1 - p • s)) = (q + p) • (q • (1 : A) - s) := by
  have e : q • ((1 : A) - p • s) = q • (1 : A) - s := by
    rw [smul_sub, smul_smul, hqp, one_smul]
  rw [e, sub_mul, mul_sub, mul_sub, hs]
  simp only [smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_smul]
  have : (1 : A) = (q * p) • (1 : A) := by rw [hqp, one_smul]
  rw [this]
  simp only [smul_smul]
  match_scalars <;> first | ring1 | linear_combination (-(q * p)) * hqp

end Photon

end QOU.NucleonContactSwap
