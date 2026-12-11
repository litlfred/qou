import Mathlib.Tactic
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# M_tower front F10: algebraic Haar moments, ladder Kron no-go, and exclusion-gas shift

Algebraic & ordered-ring core (§7c / `qou-dk7p`) of `QOU/MassTheory/MTower/SuqHaar.lean`
(`rem:mtower-ladder-log-det` -> `kron_rung_forces_point_mass`), with **zero** `Real.log`,
**zero** `Real.rpow`, **zero** `HasSum`, and **zero** `tsum`:

* `inv_n_qint_eq_haar_moment`, `symm_coeff_forced`, `midpoint_weight`, `dot_action_fixed_iff`.
* `zD_eq_q_sub_inv_qint2`, `kappa4_eq`, `qint3_div_qint2_sq`.
* `no_qWeyl_of_character` (generalised to `[CommRing R] [IsDomain R]`), `trivial_character_hecke`.
* `kron_rung_forces_point_mass` (over any strict ordered commutative ring), `gas_site_shift`.
* All statements over `[CommRing K]` with `q : Kˣ` and denominators as `Ring.inverse` of units.
* `verma_coeff`, `bar_zD`, `stabilisation_data`, `per_strand_qdim`.
* `inversion_commutes_bar`, `gas_particle_hole`, `E_first_zero`, `gaussian_quasi_period`, `gaussian_even`.

The archimedean `Real.log` / `HasSum` / `tsum` / `Real.rpow` theorems (`towerSum_symm_qdiff`,
`jackson_moment_hasSum`, `verma_qdim_hasSum`, `colour_weight_hasSum`, etc.) live behind the
boundary in `QOU/Transcendental/MassTheory/MTower/SuqHaarReal.lean`. No `sorry`, no axiom.
-/

set_option autoImplicit false

namespace QOU.MTowerF10

open Finset

section Ring

variable {K : Type*} [CommRing K]

private theorem inverse_eq_of_mul_eq_one' {x y : K} (h : x * y = 1) : Ring.inverse x = y := by
  have hx : IsUnit x := IsUnit.of_mul_eq_one (a := x) y h
  calc Ring.inverse x = Ring.inverse x * (x * y) := by rw [h, mul_one]
    _ = y := by rw [← mul_assoc, Ring.inverse_mul_cancel _ hx, one_mul]

/-- `[n]⁻¹ = q u^n (1 − u²)/(1 − u^{2n})` (`u = q⁻¹`), with `1 − u^{2n}` a unit. -/
theorem inv_n_qint_eq_haar_moment (q : Kˣ) {n : ℕ}
    (hd2 : IsUnit (1 - ((↑q⁻¹ : K) ^ 2) ^ n)) :
    ((q : K) - ↑q⁻¹) * Ring.inverse ((q : K) ^ n - (↑q⁻¹ : K) ^ n) =
      (q : K) * (↑q⁻¹ : K) ^ n *
        ((1 - (↑q⁻¹ : K) ^ 2) * Ring.inverse (1 - ((↑q⁻¹ : K) ^ 2) ^ n)) := by
  have hqu : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  have hqnun : (q : K) ^ n * (↑q⁻¹ : K) ^ n = 1 := by rw [← mul_pow, hqu, one_pow]
  have eJ : (1 - ((↑q⁻¹ : K) ^ 2) ^ n) * Ring.inverse (1 - ((↑q⁻¹ : K) ^ 2) ^ n) = 1 :=
    Ring.mul_inverse_cancel _ hd2
  rw [← pow_mul, mul_comm 2 n, pow_mul] at eJ ⊢
  have hI : Ring.inverse ((q : K) ^ n - (↑q⁻¹ : K) ^ n) =
      (↑q⁻¹ : K) ^ n * Ring.inverse (1 - ((↑q⁻¹ : K) ^ n) ^ 2) := by
    apply inverse_eq_of_mul_eq_one'
    linear_combination eJ + Ring.inverse (1 - ((↑q⁻¹ : K) ^ n) ^ 2) * hqnun
  rw [hI]
  generalize Ring.inverse (1 - ((↑q⁻¹ : K) ^ n) ^ 2) = J at *
  linear_combination ((↑q⁻¹ : K) ^ n * J * (↑q⁻¹ : K)) * hqu

/-- A coefficient symmetric under `q ↔ q⁻¹` is forced to be `c / [n]` (`q^n − q^{−n}` and
`q − q⁻¹` units). -/
theorem symm_coeff_forced (q : Kˣ) {a c : K} {n : ℕ}
    (hd : IsUnit ((q : K) ^ n - (↑q⁻¹ : K) ^ n)) (hh : IsUnit ((q : K) - ↑q⁻¹))
    (ha : a * ((q : K) ^ n - (↑q⁻¹ : K) ^ n) = ((q : K) - ↑q⁻¹) * c) :
    a = c * Ring.inverse (((q : K) ^ n - (↑q⁻¹ : K) ^ n) * Ring.inverse ((q : K) - ↑q⁻¹)) := by
  have e1 : ((q : K) ^ n - (↑q⁻¹ : K) ^ n) * Ring.inverse ((q : K) ^ n - (↑q⁻¹ : K) ^ n) = 1 :=
    Ring.mul_inverse_cancel _ hd
  have e2 : ((q : K) - ↑q⁻¹) * Ring.inverse ((q : K) - ↑q⁻¹) = 1 := Ring.mul_inverse_cancel _ hh
  have hI : Ring.inverse (((q : K) ^ n - (↑q⁻¹ : K) ^ n) * Ring.inverse ((q : K) - ↑q⁻¹)) =
      Ring.inverse ((q : K) ^ n - (↑q⁻¹ : K) ^ n) * ((q : K) - ↑q⁻¹) := by
    apply inverse_eq_of_mul_eq_one'
    linear_combination Ring.inverse ((q : K) - ↑q⁻¹) * ((q : K) - ↑q⁻¹) * e1 + e2
  rw [hI]
  linear_combination Ring.inverse ((q : K) ^ n - (↑q⁻¹ : K) ^ n) * ha - a * e1

theorem midpoint_weight (q : Kˣ) (m : ℕ) :
    ((↑q⁻¹ : K) ^ (2 * m) - (↑q⁻¹ : K) ^ (2 * m + 2)) * Ring.inverse ((↑q⁻¹ : K) ^ (2 * m + 1)) =
        (q : K) - ↑q⁻¹ ∧
      ((↑q⁻¹ : K) ^ (2 * m + 1)) ^ 2 = (↑q⁻¹ : K) ^ (2 * m) * (↑q⁻¹ : K) ^ (2 * m + 2) := by
  have hqu : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  constructor
  · have hPQ : (↑q⁻¹ : K) ^ (2 * m) * (q : K) ^ (2 * m) = 1 := by
      rw [← mul_pow, mul_comm, hqu, one_pow]
    have hI : Ring.inverse ((↑q⁻¹ : K) ^ (2 * m + 1)) = (q : K) ^ (2 * m) * (q : K) := by
      apply inverse_eq_of_mul_eq_one'
      rw [pow_succ]
      linear_combination (q : K) * (↑q⁻¹ : K) * hPQ + hqu
    rw [hI, pow_add]
    generalize (↑q⁻¹ : K) ^ (2 * m) = P at *
    generalize (q : K) ^ (2 * m) = Q at *
    linear_combination (-(q : K) * ((↑q⁻¹ : K) - 1) * ((↑q⁻¹ : K) + 1)) * hPQ -
      (↑q⁻¹ : K) * hqu
  · ring

theorem dot_action_fixed_iff (l : ℤ) : -l - 2 = l ↔ l = -1 := by omega

/-- `zD = q³/(q² + 1) = q − 1/[2]` (`q`, `q² + 1` units). -/
theorem zD_eq_q_sub_inv_qint2 (q : Kˣ) (h1 : IsUnit ((q : K) ^ 2 + 1)) :
    (q : K) ^ 3 * Ring.inverse ((q : K) ^ 2 + 1) = (q : K) - Ring.inverse ((q : K) + ↑q⁻¹) := by
  have hqu : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  have eJ : ((q : K) ^ 2 + 1) * Ring.inverse ((q : K) ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ h1
  have hI : Ring.inverse ((q : K) + ↑q⁻¹) = (q : K) * Ring.inverse ((q : K) ^ 2 + 1) := by
    apply inverse_eq_of_mul_eq_one'
    linear_combination eJ + Ring.inverse ((q : K) ^ 2 + 1) * hqu
  rw [hI]
  linear_combination (q : K) * eJ

theorem kappa4_eq (q : Kˣ) (h1 : IsUnit ((q : K) ^ 2 + 1)) :
    let z := (q : K) ^ 3 * Ring.inverse ((q : K) ^ 2 + 1)
    (z - q) * ((q : K) * z + 1) * Ring.inverse (q : K) =
      -(((q : K) ^ 4 + (q : K) ^ 2 + 1) * Ring.inverse (((q : K) ^ 2 + 1) ^ 2)) := by
  intro z
  have hqu : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  have eJ : ((q : K) ^ 2 + 1) * Ring.inverse ((q : K) ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ h1
  have hIq : Ring.inverse (q : K) = ↑q⁻¹ := inverse_eq_of_mul_eq_one' hqu
  simp only [z]
  rw [hIq, ← Ring.inverse_pow]
  generalize Ring.inverse ((q : K) ^ 2 + 1) = J at *
  generalize (↑q⁻¹ : K) = u at *
  linear_combination (J * (q : K) ^ 5 * u - J * (q : K) ^ 3 * u + J * (q : K) ^ 2 + J * (q : K) * u
    + 1) * eJ + (-J ^ 2 + J - 1) * hqu

theorem qint3_div_qint2_sq (q : Kˣ) (h1 : IsUnit ((q : K) ^ 2 + 1)) :
    (((q : K) ^ 4 + (q : K) ^ 2 + 1) * Ring.inverse ((q : K) ^ 2)) *
        Ring.inverse ((((q : K) ^ 2 + 1) * Ring.inverse (q : K)) ^ 2) =
      ((q : K) ^ 4 + (q : K) ^ 2 + 1) * Ring.inverse (((q : K) ^ 2 + 1) ^ 2) := by
  have hqu : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  have eJ : ((q : K) ^ 2 + 1) * Ring.inverse ((q : K) ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ h1
  have hIq : Ring.inverse (q : K) = ↑q⁻¹ := inverse_eq_of_mul_eq_one' hqu
  have hIq2 : Ring.inverse ((q : K) ^ 2) = (↑q⁻¹ : K) ^ 2 :=
    inverse_eq_of_mul_eq_one' (by rw [← mul_pow, hqu, one_pow])
  have hI : Ring.inverse ((((q : K) ^ 2 + 1) * ↑q⁻¹) ^ 2) =
      Ring.inverse ((q : K) ^ 2 + 1) ^ 2 * (q : K) ^ 2 := by
    apply inverse_eq_of_mul_eq_one'
    linear_combination ((q : K) ^ 2 * (↑q⁻¹ : K) ^ 2 * (Ring.inverse ((q : K) ^ 2 + 1) *
      (q : K) ^ 2 + Ring.inverse ((q : K) ^ 2 + 1) + 1)) * eJ + ((q : K) * ↑q⁻¹ + 1) * hqu
  rw [hIq, hIq2, hI, ← Ring.inverse_pow]
  generalize Ring.inverse ((q : K) ^ 2 + 1) = J at *
  generalize (↑q⁻¹ : K) = u at *
  linear_combination (J ^ 2 * ((q : K) * u + 1) * ((q : K) ^ 4 + (q : K) ^ 2 + 1)) * hqu

theorem no_qWeyl_of_character {R A : Type*} [CommRing R] [IsDomain R] [Ring A] [Algebra R A]
    (χ : A →ₐ[R] R) (X₀ X₁ : A) {c r : R} (hc : c ≠ 0) (h0 : χ X₀ = c) (h1 : χ X₁ = c)
    (hW : X₁ * X₀ = algebraMap R A r * (X₀ * X₁)) : r = 1 := by
  have := congrArg χ hW
  simp only [map_mul, AlgHom.commutes, h0, h1, Algebra.algebraMap_self, RingHom.id_apply]
    at this
  have hcc : c * c ≠ 0 := mul_ne_zero hc hc
  have h2 : (r - 1) * (c * c) = 0 := by linear_combination -this
  rcases mul_eq_zero.mp h2 with h | h
  · exact sub_eq_zero.mp h
  · exact absurd h hcc

theorem trivial_character_hecke (q : Kˣ) :
    (q : K) * q = ((q : K) - ↑q⁻¹) * q + 1 := by
  linear_combination q.inv_mul

/-- **F10b (`rem:mtower-ladder-log-det`):** the q-difference step is not a Kron rung of a
connected ladder (proved over any strict ordered commutative ring, with the denominators
`1 + x pₖ`, `1 + x` units). -/
theorem kron_rung_forces_point_mass [LinearOrder K] [IsStrictOrderedRing K] {ι : Type*}
    (s : Finset ι) (w pk : ι → K) {x : K}
    (hx : 0 < x) (hw : ∀ k ∈ s, 0 ≤ w k) (hp0 : ∀ k ∈ s, 0 ≤ pk k) (hp1 : ∀ k ∈ s, pk k ≤ 1)
    (hu : ∀ k ∈ s, IsUnit (1 + x * pk k)) (hx1 : IsUnit (1 + x))
    (hsum : ∑ k ∈ s, w k = 1)
    (hZ : ∑ k ∈ s, w k * Ring.inverse (1 + x * pk k) = Ring.inverse (1 + x)) :
    ∀ k ∈ s, pk k < 1 → w k = 0 := by
  have hpos_inv : ∀ k ∈ s, 0 < Ring.inverse (1 + x * pk k) := by
    intro k hk
    have hd : 0 < 1 + x * pk k := by nlinarith [hp0 k hk]
    have e := Ring.mul_inverse_cancel _ (hu k hk)
    by_contra h; push_neg at h; nlinarith
  have hrw : ∀ k ∈ s, (1 + x) * Ring.inverse (1 + x * pk k) - 1 =
      x * (1 - pk k) * Ring.inverse (1 + x * pk k) := by
    intro k hk
    have e := Ring.mul_inverse_cancel _ (hu k hk)
    linear_combination e
  have hterm : ∀ k ∈ s, 0 ≤ w k * ((1 + x) * Ring.inverse (1 + x * pk k) - 1) := by
    intro k hk
    rw [hrw k hk]
    have := hpos_inv k hk
    have h1 : 0 ≤ 1 - pk k := by linarith [hp1 k hk]
    exact mul_nonneg (hw k hk) (mul_nonneg (mul_nonneg hx.le h1) this.le)
  have htot : ∑ k ∈ s, w k * ((1 + x) * Ring.inverse (1 + x * pk k) - 1) = 0 := by
    have : ∑ k ∈ s, w k * ((1 + x) * Ring.inverse (1 + x * pk k) - 1)
        = (1 + x) * ∑ k ∈ s, w k * Ring.inverse (1 + x * pk k) - ∑ k ∈ s, w k := by
      rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
      refine Finset.sum_congr rfl (fun k _ => ?_)
      ring
    rw [this, hZ, hsum, Ring.mul_inverse_cancel _ hx1, sub_self]
  intro k hk hpk
  have h0 := (Finset.sum_eq_zero_iff_of_nonneg hterm).mp htot k hk
  rw [hrw k hk] at h0
  have hpos : 0 < x * (1 - pk k) * Ring.inverse (1 + x * pk k) :=
    mul_pos (mul_pos hx (by linarith)) (hpos_inv k hk)
  by_contra hne
  have hw0 : 0 < w k := lt_of_le_of_ne (hw k hk) (Ne.symm hne)
  have := mul_pos hw0 hpos
  linarith

/-- The half-line exclusion gas (#10498 R3): the q-difference is the one-site shift. -/
theorem gas_site_shift (q : Kˣ) (x : K) (N : ℕ) :
    ∏ y ∈ Finset.range (N + 1), (1 + (q : K) * x * (↑q⁻¹ : K) ^ (2 * y + 1)) =
      (1 + x) * ∏ y ∈ Finset.range N, (1 + x * ↑q⁻¹ * (↑q⁻¹ : K) ^ (2 * y + 1)) := by
  have hqu : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  have h0 : 1 + (q : K) * x * (↑q⁻¹ : K) ^ (2 * 0 + 1) = 1 + x := by
    linear_combination x * hqu
  have hs : ∀ y : ℕ, 1 + (q : K) * x * (↑q⁻¹ : K) ^ (2 * (y + 1) + 1) =
      1 + x * ↑q⁻¹ * (↑q⁻¹ : K) ^ (2 * y + 1) := by
    intro y
    linear_combination (x * (↑q⁻¹ : K) ^ (2 * y + 2)) * hqu
  rw [Finset.prod_range_succ', Finset.prod_congr rfl (fun y _ => hs y), h0, mul_comm]

theorem verma_coeff (q : Kˣ) {t : K} (ht : IsUnit t) (k : ℕ)
    (hA : IsUnit (1 - ((↑q⁻¹ : K) ^ 2) ^ (k + 1))) (hB : IsUnit (1 - (↑q⁻¹ : K) ^ 2)) :
    t ^ (k + 1) * Ring.inverse (1 - ((↑q⁻¹ : K) ^ 2) ^ (k + 1)) *
        Ring.inverse (t * Ring.inverse (1 - (↑q⁻¹ : K) ^ 2)) =
      (t * q) ^ k * (((q : K) - ↑q⁻¹) *
        Ring.inverse ((q : K) ^ (k + 1) - (↑q⁻¹ : K) ^ (k + 1))) := by
  have hqu : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  have hqnun : (q : K) ^ (k + 1) * (↑q⁻¹ : K) ^ (k + 1) = 1 := by rw [← mul_pow, hqu, one_pow]
  have et : t * Ring.inverse t = 1 := Ring.mul_inverse_cancel _ ht
  have eB : (1 - (↑q⁻¹ : K) ^ 2) * Ring.inverse (1 - (↑q⁻¹ : K) ^ 2) = 1 :=
    Ring.mul_inverse_cancel _ hB
  have hI : Ring.inverse (t * Ring.inverse (1 - (↑q⁻¹ : K) ^ 2)) =
      Ring.inverse t * (1 - (↑q⁻¹ : K) ^ 2) := by
    apply inverse_eq_of_mul_eq_one'
    linear_combination (Ring.inverse t * t) * eB + et
  rw [inv_n_qint_eq_haar_moment q hA, hI, mul_pow, pow_succ t k]
  rw [pow_succ (q : K) k] at hqnun
  generalize Ring.inverse (1 - ((↑q⁻¹ : K) ^ 2) ^ (k + 1)) = JA at *
  generalize Ring.inverse t = It at *
  linear_combination (-JA * t ^ k * ((↑q⁻¹ : K) - 1) * ((↑q⁻¹ : K) + 1)) * et +
    (JA * t ^ k * ((↑q⁻¹ : K) - 1) * ((↑q⁻¹ : K) + 1)) * hqnun

theorem bar_zD (q : Kˣ) (h1 : IsUnit ((q : K) ^ 2 + 1)) :
    (↑q⁻¹ : K) ^ 3 * Ring.inverse ((↑q⁻¹ : K) ^ 2 + 1) =
      (q : K) ^ 3 * Ring.inverse ((q : K) ^ 2 + 1) - ((q : K) - ↑q⁻¹) := by
  have hqu : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  have eJ : ((q : K) ^ 2 + 1) * Ring.inverse ((q : K) ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ h1
  have hI : Ring.inverse ((↑q⁻¹ : K) ^ 2 + 1) = (q : K) ^ 2 * Ring.inverse ((q : K) ^ 2 + 1) := by
    apply inverse_eq_of_mul_eq_one'
    linear_combination eJ + ((q : K) * ↑q⁻¹ + 1) * Ring.inverse ((q : K) ^ 2 + 1) * hqu
  rw [hI]
  generalize Ring.inverse ((q : K) ^ 2 + 1) = J at *
  generalize (↑q⁻¹ : K) = u at *
  linear_combination (J * u * ((q : K) * u + 1) - J * (q : K)) * hqu + (u - (q : K)) * eJ

theorem stabilisation_data (q : Kˣ) (h1 : IsUnit ((q : K) ^ 2 + 1)) :
    (1 + (q : K) ^ 2) * ((q : K) ^ 3 * Ring.inverse ((q : K) ^ 2 + 1)) = (q : K) ^ 3 ∧
      (1 + (q : K) ^ 2) * ((q : K) ^ 3 * Ring.inverse ((q : K) ^ 2 + 1) - ((q : K) - ↑q⁻¹)) =
        ↑q⁻¹ := by
  have hqu : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  have eJ : ((q : K) ^ 2 + 1) * Ring.inverse ((q : K) ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ h1
  constructor
  · linear_combination (q : K) ^ 3 * eJ
  · linear_combination (q : K) ^ 3 * eJ + (q : K) * hqu

theorem per_strand_qdim (q : Kˣ) :
    (1 + (q : K) ^ 2) * ↑q⁻¹ = (q : K) + ↑q⁻¹ := by
  linear_combination (q : K) * q.mul_inv

private theorem ringEquiv_inverse (β : K ≃+* K) (x : K) :
    β (Ring.inverse x) = Ring.inverse (β x) := by
  by_cases hx : IsUnit x
  · have h : β x * β (Ring.inverse x) = 1 := by
      rw [← map_mul, Ring.mul_inverse_cancel _ hx, map_one]
    exact (inverse_eq_of_mul_eq_one' h).symm
  · have hb : ¬ IsUnit (β x) := fun h => hx (by simpa using h.map β.symm.toRingHom)
    rw [Ring.inverse_non_unit _ hx, Ring.inverse_non_unit _ hb, map_zero]

theorem inversion_commutes_bar (β : K ≃+* K) (f : K → K)
    (hf : ∀ x, f (β x) = β (f x)) : ∀ x, f (Ring.inverse (β x)) = β (f (Ring.inverse x)) := by
  intro x
  rw [← ringEquiv_inverse, hf]

theorem gas_particle_hole {ι : Type*} (s : Finset ι) (a : ι → K) {x : K}
    (hx : IsUnit x) (ha : ∀ y ∈ s, IsUnit (a y)) :
    ∏ y ∈ s, (1 + x * a y) =
      x ^ s.card * (∏ y ∈ s, a y) * ∏ y ∈ s, (1 + Ring.inverse x * Ring.inverse (a y)) := by
  rw [mul_assoc, ← Finset.prod_const, ← Finset.prod_mul_distrib, ← Finset.prod_mul_distrib]
  refine Finset.prod_congr rfl (fun y hy => ?_)
  have ex : x * Ring.inverse x = 1 := Ring.mul_inverse_cancel _ hx
  have ea : a y * Ring.inverse (a y) = 1 := Ring.mul_inverse_cancel _ (ha y hy)
  linear_combination (-(Ring.inverse (a y) * a y)) * ex - ea

theorem E_first_zero (q : Kˣ) : 1 + (-(q : K)) * ↑q⁻¹ = 0 := by
  linear_combination (-1 : K) * q.mul_inv

/-- Gaussian quasi-period (`4L` a unit; over a field of characteristic zero: `L ≠ 0`). -/
theorem gaussian_quasi_period {L u : K} (hL : IsUnit (4 * L)) :
    (u + 2 * L) ^ 2 * Ring.inverse (4 * L) - u ^ 2 * Ring.inverse (4 * L) = u + L := by
  have e : 4 * L * Ring.inverse (4 * L) = 1 := Ring.mul_inverse_cancel _ hL
  linear_combination (u + L) * e

theorem gaussian_even (L u : K) :
    (-u) ^ 2 * Ring.inverse (4 * L) = u ^ 2 * Ring.inverse (4 * L) := by
  ring

end Ring

/-! ## F10c: bar selection and framing through an injective exponential

The F10c selections (`bar_selects_rho`, `stabilisation_forces_framing`) use one fact about the
real power `x ↦ q ^ x` at `q > 1`: it is injective. Here they are stated for any injective map
`E` out of a characteristic-zero domain of exponents, so they are algebraic; the real power is
one instance, supplied by `rpow_inj_of_one_lt` in
`QOU.Transcendental.MassTheory.MTower.SuqHaarReal` (owner ruling 2026-12-07, abstract interface;
issue #12834). -/

section InjectiveExponential

variable {G : Type*} [CommRing G] [IsDomain G] [CharZero G] {M : Type*}

private theorem eq_neg_one_of_two_mul {x : G} (h : 2 * (x + 1) = 0) : x = -1 := by
  rcases mul_eq_zero.mp h with h2 | h1
  · exact absurd h2 two_ne_zero
  · linear_combination h1

/-- **Bar invariance selects `λ = −1`.** For an injective exponential `E`,
`E(−(λ+1)) = E(λ+1)` iff `λ = −1`. With `E x = q ^ x`, `q > 1`, this is the real-power form. -/
theorem bar_selects_rho {E : G → M} (hE : Function.Injective E) {l : G} :
    E (-(l + 1)) = E (l + 1) ↔ l = -1 := by
  constructor
  · intro h
    exact eq_neg_one_of_two_mul (by linear_combination -(hE h))
  · rintro rfl
    simp

/-- **Markov stabilisation forces the framing `a = −1`, `b = −2`.** For an injective exponential
`E`, `E(a+b) = E(−3)` and `E(a−b) = E(1)` give `a = −1` and `b = −2`. -/
theorem stabilisation_forces_framing {E : G → M} (hE : Function.Injective E) {a b : G}
    (hpos : E (a + b) = E (-3)) (hneg : E (a - b) = E 1) : a = -1 ∧ b = -2 := by
  have h1 := hE hpos
  have h2 := hE hneg
  have ha : a = -1 := eq_neg_one_of_two_mul (by linear_combination h1 + h2)
  exact ⟨ha, by linear_combination h1 - ha⟩

/-- **The bar prefactor selects `a = −1`.** Let `E` be an injective exponential into a domain
`R` (`E 0 = 1`, `E (x + y) = E x * E y`) with `E 2 = q²` for a unit `q`, and `1 + q² ≠ 0`. Then
`(1 + q⁻²)·E(−a) = (1 + q²)·E(a)` iff `a = −1`. With `E x = q ^ x`, `q > 1`, this is the
real-power form. -/
theorem bar_prefactor_iff {R : Type*} [CommRing R] [IsDomain R] {E : G → R}
    (hE : Function.Injective E) (h0 : E 0 = 1) (hadd : ∀ x y, E (x + y) = E x * E y)
    (q : Rˣ) (h2 : E 2 = (q : R) ^ 2) (hq : (1 : R) + (q : R) ^ 2 ≠ 0) {a : G} :
    (1 + ((q⁻¹ : Rˣ) : R) ^ 2) * E (-a) = (1 + (q : R) ^ 2) * E a ↔ a = -1 := by
  have huv : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  constructor
  · intro h
    have h' : (1 + (q : R) ^ 2) * (E (-a) - E (2 + a)) = 0 := by
      rw [hadd, h2]
      linear_combination (q : R) ^ 2 * h
        + (-(E (-a)) * ((q : R) * ((q⁻¹ : Rˣ) : R) + 1)) * huv
    rcases mul_eq_zero.mp h' with h1 | h1
    · exact absurd h1 hq
    · have := hE (sub_eq_zero.mp h1)
      exact eq_neg_one_of_two_mul (by linear_combination -this)
  · rintro rfl
    have hu : E 1 * E (-1) = 1 := by rw [← hadd, add_neg_cancel, h0]
    have h11 : E 1 * E 1 = (q : R) ^ 2 := by rw [← hadd, ← h2]; norm_num
    have key : E 1 * ((1 + ((q⁻¹ : Rˣ) : R) ^ 2) * E (- -1)) = E 1 * ((1 + (q : R) ^ 2) * E (-1)) := by
      rw [neg_neg]
      linear_combination (1 + ((q⁻¹ : Rˣ) : R) ^ 2) * h11 - (1 + (q : R) ^ 2) * hu
        + ((q : R) * ((q⁻¹ : Rˣ) : R) + 1) * huv
    have hE1 : E 1 ≠ 0 := fun h => by simp [h] at hu
    exact mul_left_cancel₀ hE1 key

end InjectiveExponential

end QOU.MTowerF10
