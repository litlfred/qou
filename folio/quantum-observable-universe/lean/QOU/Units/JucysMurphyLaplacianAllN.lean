import Mathlib.Tactic

/-!
# The Jucys–Murphy Laplacian is `h²` times a square, for every strand count (N64, #14178)

The probe `computations/probes/n64_long_wavelength/n64_probe.py` (T5) checked, for `n ≤ 5`,
that `J_m + J_m⁻¹ − 2` is divisible by `h² = (q − q⁻¹)²` in the Hecke algebra with leading
term `h² L_m²`, `L_m` the additive Jucys–Murphy element. This file proves the algebra
identity for every `m`, in any ring, from the quadratic relation alone.

Setting: a ring `A`, an element `h` commuting with everything, generators `s k` with
`s k * s k = 1 + h * s k` (the Hecke relation `σ² = (q − q⁻¹) σ + 1`) and `s' k = s k − h`
(the inverse, `σ⁻¹ = σ − h`). The multiplicative Jucys–Murphy elements are
`J 0 = 1`, `J (m+1) = s m * J m * s m`, and `J'` the same with `s'`.

* `J_sub_one`: `J m − 1 = h · D m`, with `D (m+1) = s m · D m · s m + s m`. At `h = 0` this
  recursion is the additive Jucys–Murphy element `Σ_{i ≤ m} (i, m+1)` (Jucys 1974,
  Murphy 1981); the probe checks the `q = 1` quotient.
* `J'_sub_one`: `J' m − 1 = h · D' m`, with `D' (m+1) = s' m · D' m · s' m − s' m`.
* `J_mul_J'`: `J m * J' m = 1`.
* `D_add_D'`: `D m + D' m = h · E m` for an explicit `E`.
* `laplacian_eq`: **`J m + J' m − 2 = h² · D m² − h³ · D m · E m`.**
-/

namespace QOU.Units.JucysMurphyLaplacianAllN

variable {A : Type*} [Ring A] (h : A) (s : ℕ → A)

/-- Multiplicative Jucys–Murphy elements for a generator family `t`. -/
def J (t : ℕ → A) : ℕ → A
  | 0 => 1
  | (m + 1) => t m * J t m * t m

/-- First-order coefficient of `J s`. -/
def D : ℕ → A
  | 0 => 0
  | (m + 1) => s m * D m * s m + s m

/-- First-order coefficient of `J s'`. -/
def D' (s' : ℕ → A) : ℕ → A
  | 0 => 0
  | (m + 1) => s' m * D' s' m * s' m - s' m

/-- Second-order coefficient of `D + D'`. -/
def E (s' : ℕ → A) : ℕ → A
  | 0 => 0
  | (m + 1) => s m * E s' m * s m - (D' s' m * s m + s m * D' s' m) + h * D' s' m + 1

variable (hc : ∀ x : A, h * x = x * h) (hsq : ∀ k, s k * s k = 1 + h * s k)

include hc hsq

theorem J_sub_one : ∀ m, J s m - 1 = h * D s m
  | 0 => by simp [J, D]
  | (m + 1) => by
    have ih := J_sub_one m
    have hJ : J s m = 1 + h * D s m := by rw [← ih]; abel
    have e1 : s m * (h * D s m) * s m = h * (s m * D s m * s m) := by
      rw [← mul_assoc, ← hc (s m), mul_assoc h, mul_assoc h, mul_assoc]
    simp only [J, D]
    rw [hJ]
    calc s m * (1 + h * D s m) * s m - 1
        = s m * s m + s m * (h * D s m) * s m - 1 := by noncomm_ring
      _ = (1 + h * s m) + h * (s m * D s m * s m) - 1 := by rw [hsq m, e1]
      _ = h * (s m * D s m * s m + s m) := by noncomm_ring

theorem J'_sub_one (s' : ℕ → A) (hs' : ∀ k, s' k = s k - h) : ∀ m, J s' m - 1 = h * D' s' m
  | 0 => by simp [J, D']
  | (m + 1) => by
    have ih := J'_sub_one s' hs' m
    have hJ : J s' m = 1 + h * D' s' m := by rw [← ih]; abel
    have hsq' : s' m * s' m = 1 - h * s' m := by
      rw [hs' m, sub_mul, mul_sub, mul_sub, hsq m, hc (s m)]; noncomm_ring
    have e1 : s' m * (h * D' s' m) * s' m = h * (s' m * D' s' m * s' m) := by
      rw [← mul_assoc, ← hc (s' m), mul_assoc h, mul_assoc h, mul_assoc]
    simp only [J, D']
    rw [hJ]
    calc s' m * (1 + h * D' s' m) * s' m - 1
        = s' m * s' m + s' m * (h * D' s' m) * s' m - 1 := by noncomm_ring
      _ = (1 - h * s' m) + h * (s' m * D' s' m * s' m) - 1 := by rw [hsq', e1]
      _ = h * (s' m * D' s' m * s' m - s' m) := by noncomm_ring

theorem J_mul_J' (s' : ℕ → A) (hs' : ∀ k, s' k = s k - h) : ∀ m, J s m * J s' m = 1
  | 0 => by simp [J]
  | (m + 1) => by
    have ih := J_mul_J' s' hs' m
    have hss : s m * s' m = 1 := by
      rw [hs' m, mul_sub, hsq m, hc (s m)]; abel
    simp only [J]
    calc s m * J s m * s m * (s' m * J s' m * s' m)
        = s m * J s m * (s m * s' m) * J s' m * s' m := by noncomm_ring
      _ = s m * (J s m * J s' m) * s' m := by rw [hss]; noncomm_ring
      _ = 1 := by rw [ih, mul_one, hss]

omit hsq in
theorem D_add_D' (s' : ℕ → A) (hs' : ∀ k, s' k = s k - h) :
    ∀ m, D s m + D' s' m = h * E h s s' m
  | 0 => by simp [D, D', E]
  | (m + 1) => by
    have ih := D_add_D' s' hs' m
    have hD : D s m = h * E h s s' m - D' s' m := by rw [← ih]; abel
    simp only [D, D', E]
    rw [hs' m, hD]
    have c1 : ∀ x : A, s m * (h * x) * s m = h * (s m * x * s m) := fun x => by
      rw [← mul_assoc, ← hc (s m), mul_assoc h, mul_assoc h, mul_assoc]
    have c2 : ∀ x : A, x * h = h * x := fun x => (hc x).symm
    rw [mul_sub, sub_mul, c1]
    simp only [mul_sub, sub_mul, mul_add, c2, mul_assoc]
    noncomm_ring

/-- **The Jucys–Murphy Laplacian, for every `m`:** `J + J⁻¹ − 2 = h² D² − h³ D E`. Its
leading term is `h²` times the square of `D`, the deformed additive Jucys–Murphy element. -/
theorem laplacian_eq (s' : ℕ → A) (hs' : ∀ k, s' k = s k - h) (m : ℕ) :
    J s m + J s' m - 2 = h ^ 2 * D s m ^ 2 - h ^ 3 * (D s m * E h s s' m) := by
  have h1 := J_sub_one h s hc hsq m
  have h2 := J'_sub_one h s hc hsq s' hs' m
  have h3 := J_mul_J' h s hc hsq s' hs' m
  have h4 := D_add_D' h s hc s' hs' m
  have fac : J s m + J s' m - 2 = (J s m - 1) * (1 - J s' m) := by
    have e : (J s m - 1) * (1 - J s' m) = J s m - J s m * J s' m - 1 + J s' m := by
      noncomm_ring
    rw [e, h3, show (2 : A) = 1 + 1 from one_add_one_eq_two.symm]; abel
  have hD' : D' s' m = h * E h s s' m - D s m := by rw [← h4]; abel
  have cc : ∀ x y : A, h * x * (h * y) = h ^ 2 * (x * y) := fun x y => by
    have : h * x * (h * y) = h * (x * h) * y := by noncomm_ring
    rw [this, ← hc x]; noncomm_ring
  rw [fac, h1, show 1 - J s' m = -(J s' m - 1) by abel, h2, hD']
  calc h * D s m * -(h * (h * E h s s' m - D s m))
      = h * D s m * (h * D s m) - h * D s m * (h * (h * E h s s' m)) := by noncomm_ring
    _ = h ^ 2 * D s m ^ 2 - h ^ 3 * (D s m * E h s s' m) := by
      rw [cc, cc, ← mul_assoc (D s m) h, ← hc (D s m)]; noncomm_ring

end QOU.Units.JucysMurphyLaplacianAllN
