import Mathlib.Tactic
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# M_tower front F10: algebraic Haar moments, ladder Kron no-go, and exclusion-gas shift

Algebraic & ordered-field core (§7c / `qou-dk7p`) of `QOU/MassTheory/MTower/SuqHaar.lean`
(`rem:mtower-ladder-log-det` -> `kron_rung_forces_point_mass`), with **zero** `Real.log`,
**zero** `Real.rpow`, **zero** `HasSum`, and **zero** `tsum`:

* `inv_n_qint_eq_haar_moment`, `symm_coeff_forced`, `midpoint_weight`, `dot_action_fixed_iff`.
* `zD_eq_q_sub_inv_qint2`, `kappa4_eq`, `qint3_div_qint2_sq`.
* `no_qWeyl_of_character` (generalised to `[CommRing R] [IsDomain R]`), `trivial_character_hecke`.
* `kron_rung_forces_point_mass` (over any strict ordered field `[Field K]`), `gas_site_shift`.
* `verma_coeff`, `bar_zD`, `stabilisation_data`, `per_strand_qdim`.
* `inversion_commutes_bar`, `gas_particle_hole`, `E_first_zero`, `gaussian_quasi_period`, `gaussian_even`.

The archimedean `Real.log` / `HasSum` / `tsum` / `Real.rpow` theorems (`towerSum_symm_qdiff`,
`jackson_moment_hasSum`, `verma_qdim_hasSum`, `colour_weight_hasSum`, etc.) live behind the
boundary in `QOU/Transcendental/MassTheory/MTower/SuqHaarReal.lean`. No `sorry`, no axiom.
-/

set_option autoImplicit false

namespace QOU.MTowerF10

open Finset

section OrderedField

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

theorem inv_n_qint_eq_haar_moment {q : K} (hq : 1 < q) {n : ℕ} (hn : 1 ≤ n) :
    (q - q⁻¹) / (q ^ n - q⁻¹ ^ n) = q * q⁻¹ ^ n * ((1 - q⁻¹ ^ 2) / (1 - (q⁻¹ ^ 2) ^ n)) := by
  have hq0 : q ≠ 0 := by positivity
  have hqn : 1 < q ^ n := one_lt_pow₀ hq (by omega)
  have hden : q ^ n - q⁻¹ ^ n ≠ 0 := by
    have : q⁻¹ ^ n < 1 := pow_lt_one₀ (by positivity) (inv_lt_one_of_one_lt₀ hq) (by omega)
    linarith
  have hden2 : 1 - (q⁻¹ ^ 2) ^ n ≠ 0 := by
    have : (q⁻¹ ^ 2) ^ n < 1 :=
      pow_lt_one₀ (by positivity) (by
        have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
        nlinarith [inv_pos.mpr (lt_trans zero_lt_one hq)]) (by omega)
    linarith
  set u := q⁻¹ with hu
  have hqu : q * u = 1 := mul_inv_cancel₀ hq0
  have hqnun : q ^ n * u ^ n = 1 := by rw [← mul_pow, hqu, one_pow]
  have key : q ^ n - u ^ n = q ^ n * (1 - (u ^ 2) ^ n) := by
    linear_combination (u ^ n) * hqnun
  rw [div_eq_iff hden, key,
    show q * u ^ n * ((1 - u ^ 2) / (1 - (u ^ 2) ^ n)) * (q ^ n * (1 - (u ^ 2) ^ n))
      = q * (q ^ n * u ^ n) * (1 - u ^ 2) by field_simp, hqnun]
  linear_combination u * hqu

theorem symm_coeff_forced {q a c : K} (hq : 1 < q) {n : ℕ} (hn : 1 ≤ n)
    (ha : a * (q ^ n - q⁻¹ ^ n) = (q - q⁻¹) * c) :
    a = c / ((q ^ n - q⁻¹ ^ n) / (q - q⁻¹)) := by
  have hqn : q⁻¹ ^ n < q ^ n := by
    have h1 : q⁻¹ ^ n < 1 := pow_lt_one₀ (by positivity) (inv_lt_one_of_one_lt₀ hq) (by omega)
    have h2 : 1 < q ^ n := one_lt_pow₀ hq (by omega)
    linarith
  have hd : q ^ n - q⁻¹ ^ n ≠ 0 := by linarith
  have hh : q - q⁻¹ ≠ 0 := by
    have : q⁻¹ < q := lt_trans (inv_lt_one_of_one_lt₀ hq) hq
    linarith
  rw [div_div_eq_mul_div, eq_div_iff hd]
  linarith

theorem midpoint_weight {F : Type*} [Field F] {q : F} (hq : q ≠ 0) (m : ℕ) :
    (q⁻¹ ^ (2 * m) - q⁻¹ ^ (2 * m + 2)) / q⁻¹ ^ (2 * m + 1) = q - q⁻¹ ∧
      (q⁻¹ ^ (2 * m + 1)) ^ 2 = q⁻¹ ^ (2 * m) * q⁻¹ ^ (2 * m + 2) := by
  constructor
  · have : q⁻¹ ^ (2 * m + 1) ≠ 0 := pow_ne_zero _ (inv_ne_zero hq)
    rw [div_eq_iff this]
    have hqu : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
    linear_combination (-(q⁻¹ ^ (2 * m))) * hqu
  · ring

theorem dot_action_fixed_iff (l : ℤ) : -l - 2 = l ↔ l = -1 := by omega

theorem zD_eq_q_sub_inv_qint2 {q : K} (hq : 0 < q) :
    q ^ 3 / (q ^ 2 + 1) = q - 1 / (q + q⁻¹) := by
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  have h2 : q + q⁻¹ ≠ 0 := by positivity
  field_simp
  ring

theorem kappa4_eq {q : K} (hq : 0 < q) :
    let z := q ^ 3 / (q ^ 2 + 1)
    (z - q) * (q * z + 1) / q = -((q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1) ^ 2) := by
  intro z
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  have h0 : q ≠ 0 := hq.ne'
  simp only [z]
  field_simp
  ring

theorem qint3_div_qint2_sq {q : K} (hq : 0 < q) :
    ((q ^ 4 + q ^ 2 + 1) / q ^ 2) / ((q ^ 2 + 1) / q) ^ 2 =
      (q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1) ^ 2 := by
  have h0 : q ≠ 0 := hq.ne'
  have h3 : q ^ 2 + 1 ≠ 0 := by positivity
  field_simp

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

theorem trivial_character_hecke {F : Type*} [Field F] (q : F) (hq : q ≠ 0) :
    q * q = (q - q⁻¹) * q + 1 := by
  field_simp
  ring

/-- **F10b (`rem:mtower-ladder-log-det`):** the q-difference step is not a Kron rung of a
connected ladder (proved over any strict ordered field `[Field K]`). -/
theorem kron_rung_forces_point_mass {ι : Type*} (s : Finset ι) (w pk : ι → K) {x : K}
    (hx : 0 < x) (hw : ∀ k ∈ s, 0 ≤ w k) (hp0 : ∀ k ∈ s, 0 ≤ pk k) (hp1 : ∀ k ∈ s, pk k ≤ 1)
    (hsum : ∑ k ∈ s, w k = 1)
    (hZ : ∑ k ∈ s, w k / (1 + x * pk k) = 1 / (1 + x)) :
    ∀ k ∈ s, pk k < 1 → w k = 0 := by
  have hx1 : 0 < 1 + x := by linarith
  have hterm : ∀ k ∈ s, 0 ≤ w k * ((1 + x) / (1 + x * pk k) - 1) := by
    intro k hk
    have hd : 0 < 1 + x * pk k := by nlinarith [hp0 k hk]
    apply mul_nonneg (hw k hk)
    rw [sub_nonneg, le_div_iff₀ hd]
    nlinarith [hp1 k hk]
  have htot : ∑ k ∈ s, w k * ((1 + x) / (1 + x * pk k) - 1) = 0 := by
    have : ∑ k ∈ s, w k * ((1 + x) / (1 + x * pk k) - 1)
        = (1 + x) * ∑ k ∈ s, w k / (1 + x * pk k) - ∑ k ∈ s, w k := by
      rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
      refine Finset.sum_congr rfl (fun k _ => ?_)
      ring
    rw [this, hZ, hsum]
    field_simp
    ring
  intro k hk hpk
  have h0 := (Finset.sum_eq_zero_iff_of_nonneg hterm).mp htot k hk
  have hd : 0 < 1 + x * pk k := by nlinarith [hp0 k hk]
  have hpos : 0 < (1 + x) / (1 + x * pk k) - 1 := by
    rw [sub_pos, lt_div_iff₀ hd]
    nlinarith
  rcases mul_eq_zero.mp h0 with h | h
  · exact h
  · linarith

/-- The half-line exclusion gas (#10498 R3): the q-difference is the one-site shift. -/
theorem gas_site_shift {F : Type*} [Field F] {q x : F} (hq : q ≠ 0) (N : ℕ) :
    ∏ y ∈ Finset.range (N + 1), (1 + q * x * q⁻¹ ^ (2 * y + 1)) =
      (1 + x) * ∏ y ∈ Finset.range N, (1 + x / q * q⁻¹ ^ (2 * y + 1)) := by
  have hqu : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  have h0 : 1 + q * x * q⁻¹ ^ (2 * 0 + 1) = 1 + x := by
    linear_combination x * hqu
  have hs : ∀ y : ℕ, 1 + q * x * q⁻¹ ^ (2 * (y + 1) + 1) = 1 + x / q * q⁻¹ ^ (2 * y + 1) := by
    intro y
    rw [div_eq_mul_inv]
    linear_combination (x * q⁻¹ ^ (2 * y + 2)) * hqu
  rw [Finset.prod_range_succ', Finset.prod_congr rfl (fun y _ => hs y), h0, mul_comm]

theorem verma_coeff {q t : K} (hq : 1 < q) (ht : 0 < t) (k : ℕ) :
    t ^ (k + 1) / (1 - (q⁻¹ ^ 2) ^ (k + 1)) / (t / (1 - q⁻¹ ^ 2)) =
      (t * q) ^ k * ((q - q⁻¹) / (q ^ (k + 1) - q⁻¹ ^ (k + 1))) := by
  have hq0 : q ≠ 0 := by positivity
  have hu1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hu0 : 0 < q⁻¹ := by positivity
  have hA : 1 - (q⁻¹ ^ 2) ^ (k + 1) ≠ 0 := by
    have : (q⁻¹ ^ 2) ^ (k + 1) < 1 := pow_lt_one₀ (by positivity) (by nlinarith) (by omega)
    linarith
  have hB : 1 - q⁻¹ ^ 2 ≠ 0 := by nlinarith
  have hqnun : q ^ (k + 1) * q⁻¹ ^ (k + 1) = 1 := by rw [← mul_pow, mul_inv_cancel₀ hq0, one_pow]
  rw [inv_n_qint_eq_haar_moment hq (by omega : 1 ≤ k + 1)]
  rw [show (t * q) ^ k * (q * q⁻¹ ^ (k + 1) * ((1 - q⁻¹ ^ 2) / (1 - (q⁻¹ ^ 2) ^ (k + 1))))
      = t ^ k * (q ^ (k + 1) * q⁻¹ ^ (k + 1)) * ((1 - q⁻¹ ^ 2) / (1 - (q⁻¹ ^ 2) ^ (k + 1))) by ring,
    hqnun]
  field_simp
  ring

theorem bar_zD {q : K} (hq : 0 < q) :
    q⁻¹ ^ 3 / (q⁻¹ ^ 2 + 1) = q ^ 3 / (q ^ 2 + 1) - (q - q⁻¹) := by
  have h0 : q ≠ 0 := hq.ne'
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  rw [inv_pow, inv_pow]
  field_simp
  ring

theorem stabilisation_data {q : K} (hq : 0 < q) :
    (1 + q ^ 2) * (q ^ 3 / (q ^ 2 + 1)) = q ^ 3 ∧
      (1 + q ^ 2) * (q ^ 3 / (q ^ 2 + 1) - (q - q⁻¹)) = q⁻¹ := by
  have h0 : q ≠ 0 := hq.ne'
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  constructor <;> field_simp <;> ring

theorem per_strand_qdim {F : Type*} [Field F] {q : F} (hq : q ≠ 0) :
    (1 + q ^ 2) * q⁻¹ = q + q⁻¹ := by
  field_simp
  ring

theorem inversion_commutes_bar {F : Type*} [Field F] (β : F ≃+* F) (f : F → F)
    (hf : ∀ x, f (β x) = β (f x)) : ∀ x, f (β x)⁻¹ = β (f x⁻¹) := by
  intro x
  rw [← map_inv₀, hf]

theorem gas_particle_hole {F : Type*} [Field F] {ι : Type*} (s : Finset ι) (a : ι → F) {x : F}
    (hx : x ≠ 0) (ha : ∀ y ∈ s, a y ≠ 0) :
    ∏ y ∈ s, (1 + x * a y) = x ^ s.card * (∏ y ∈ s, a y) * ∏ y ∈ s, (1 + x⁻¹ * (a y)⁻¹) := by
  rw [mul_assoc, ← Finset.prod_const, ← Finset.prod_mul_distrib, ← Finset.prod_mul_distrib]
  refine Finset.prod_congr rfl (fun y hy => ?_)
  have := ha y hy
  field_simp
  ring

theorem E_first_zero {F : Type*} [Field F] {q : F} (hq : q ≠ 0) : 1 + (-q) * q⁻¹ = 0 := by
  field_simp
  ring

theorem gaussian_quasi_period {F : Type*} [Field F] [CharZero F] {L u : F} (hL : L ≠ 0) :
    (u + 2 * L) ^ 2 / (4 * L) - u ^ 2 / (4 * L) = u + L := by
  field_simp
  ring

theorem gaussian_even {F : Type*} [Field F] (L u : F) :
    (-u) ^ 2 / (4 * L) = u ^ 2 / (4 * L) := by
  ring

end OrderedField

end QOU.MTowerF10
