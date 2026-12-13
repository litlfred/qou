import Mathlib.Tactic
import Mathlib.Algebra.Ring.GeomSum

/-!
# Long-wavelength order of the Jucys–Murphy Laplacian (N64, issue #14178)

The named choice N64 reads the four-dimensional gauge, fermion and Hodge actions as the
long-wavelength effective action of the fixed-`q₀` lattice, "with error of order `(a/ξ)²`".
This file proves, ring-first and with no division, the algebra behind that error order.

Write `J` for a multiplicative Jucys–Murphy element of `H_n(q)` (corpus `qJM`,
`J_{m+1} = σ_m J_m σ_m`) and `J'` for its inverse (corpus `qJMInv`). On a seminormal
vector `J` acts by `q^{2c}`, `c` the content of the box (Ram 1997, Thm 4.1; corpus
`QJucysMurphyEigen`). The corpus q-heat kernel generator is the bar-symmetric sum of
`J + J' − 2` (`QHeatKernelRate.heatRate_block`).

* `laplacian_factor`: `J + J' − 2 = (J − 1)(1 − J')`. The bar-symmetric generator is a
  forward difference times a backward difference, the shape of the lattice Laplacian
  `2 − z − z⁻¹` with `z = J`.
* `bracket_clear`: its eigenvalue `(q^c − q'^c)²`, cleared by `q^{2c}`, is
  `(q² − 1)² P_c²`, where `P_c = Σ_{j<c} q^{2j} = q^{c−1}[c]_q`.
* `qint_departure_eq`, `qint_departure_dvd`: `P_n − n q^{n−1}` is a sum of terms each
  divisible by `(q − 1)²`; the symmetric `q`-integer departs from `n` at second order. The
  first-order terms cancel by the reflection `j ↦ n − 1 − j`.
* `bracket_departure_dvd`: the cleared eigenvalue departs from its leading term
  `c² (q² − 1)² q^{2(c−1)}` by a multiple of `(q − 1)⁴`, i.e. at relative order two.
* `unsym_first_order`, `unsymQ_at_one`: the un-symmetrised `(J − 1)/(q² − 1)` has
  eigenvalue `P_c`, and `P_c − c = (q − 1) Q_c` with `Q_c(1) = c(c − 1)`, nonzero for
  `c ≥ 2`. The second-order claim therefore rests on bar symmetry, not on the Hecke
  relation alone.

No measured value enters. Probe: `computations/probes/n64_long_wavelength/`.
-/

namespace QOU.Units.HeckeLongWavelength

open Finset

/-- The bar-symmetric Laplacian factors as forward difference times backward difference. -/
theorem laplacian_factor {A : Type*} [Ring A] (J J' : A) (h : J * J' = 1) :
    J + J' - 2 = (J - 1) * (1 - J') := by
  have e : (J - 1) * (1 - J') = J - J * J' - 1 + J' := by noncomm_ring
  rw [e, h, show (2 : A) = 1 + 1 from one_add_one_eq_two.symm]; abel

/-- The same Laplacian is unchanged by exchanging `J` and `J'` (the bar involution sends
`J ↦ J'`). -/
theorem laplacian_bar_symm {A : Type*} [Ring A] (J J' : A) :
    J + J' - 2 = J' + J - 2 := by abel

variable {R : Type*} [CommRing R]

/-- `P q n = Σ_{j<n} q^{2j} = q^{n−1} [n]_q`. -/
def P (q : R) (n : ℕ) : R := ∑ j ∈ range n, (q ^ 2) ^ j

theorem sub_one_dvd_pow_sub_pow (q : R) (a b : ℕ) : q - 1 ∣ q ^ a - q ^ b := by
  have ha : q - 1 ∣ q ^ a - 1 := by simpa using sub_dvd_pow_sub_pow q 1 a
  have hb : q - 1 ∣ q ^ b - 1 := by simpa using sub_dvd_pow_sub_pow q 1 b
  have := dvd_sub ha hb
  rwa [sub_sub_sub_cancel_right] at this

/-- The departure of the symmetric `q`-integer, as a sum of products of two first-order
differences. The first-order part `Σ (q^j − q^{n−1−j})` vanishes by reflection. -/
theorem qint_departure_eq (q : R) (n : ℕ) :
    P q n - n * q ^ (n - 1) = ∑ j ∈ range n, (q ^ j - 1) * (q ^ j - q ^ (n - 1 - j)) := by
  have hz : ∑ j ∈ range n, (q ^ j - q ^ (n - 1 - j)) = 0 := by
    rw [Finset.sum_sub_distrib, Finset.sum_range_reflect (fun j => q ^ j) n, sub_self]
  have hterm : ∀ j ∈ range n, (q ^ 2) ^ j - q ^ (n - 1)
      = (q ^ j - 1) * (q ^ j - q ^ (n - 1 - j)) + (q ^ j - q ^ (n - 1 - j)) := by
    intro j hj
    have hjn := Finset.mem_range.mp hj
    have e : q ^ (n - 1) = q ^ j * q ^ (n - 1 - j) := by
      rw [← pow_add]; congr 1; omega
    rw [e, ← pow_mul]; ring
  calc P q n - n * q ^ (n - 1) = ∑ j ∈ range n, ((q ^ 2) ^ j - q ^ (n - 1)) := by
        simp [P, Finset.sum_sub_distrib]
    _ = ∑ j ∈ range n, ((q ^ j - 1) * (q ^ j - q ^ (n - 1 - j))
          + (q ^ j - q ^ (n - 1 - j))) := Finset.sum_congr rfl hterm
    _ = _ := by rw [Finset.sum_add_distrib, hz, add_zero]

/-- **The symmetric `q`-integer departs from `n` at second order.** -/
theorem qint_departure_dvd (q : R) (n : ℕ) : (q - 1) ^ 2 ∣ P q n - n * q ^ (n - 1) := by
  rw [qint_departure_eq]
  apply Finset.dvd_sum
  intro j _
  rw [sq]
  exact mul_dvd_mul (by simpa using sub_one_dvd_pow_sub_pow q j 0)
    (sub_one_dvd_pow_sub_pow q j (n - 1 - j))

/-- Clearing the Jucys–Murphy eigenvalue: with `q q' = 1`,
`q^{2c} (q^c − q'^c)² = (q² − 1)² P_c²`. -/
theorem bracket_clear (q q' : R) (h : q * q' = 1) (c : ℕ) :
    q ^ (2 * c) * (q ^ c - q' ^ c) ^ 2 = (q ^ 2 - 1) ^ 2 * P q c ^ 2 := by
  have h1 : q ^ c * q' ^ c = 1 := by rw [← mul_pow, h, one_pow]
  have h2 : (q ^ 2) ^ c - 1 = P q c * (q ^ 2 - 1) := (geom_sum_mul (q ^ 2) c).symm
  calc q ^ (2 * c) * (q ^ c - q' ^ c) ^ 2 = (q ^ c * q ^ c - q ^ c * q' ^ c) ^ 2 := by ring
    _ = ((q ^ 2) ^ c - 1) ^ 2 := by rw [h1]; ring
    _ = _ := by rw [h2]; ring

/-- **The Jucys–Murphy Laplacian has no first-order artefact.** Its cleared eigenvalue
`(q² − 1)² P_c²` departs from the leading term `c² (q² − 1)² q^{2(c−1)}` by a multiple of
`(q − 1)⁴`; the leading term is itself of order `(q − 1)²`. -/
theorem bracket_departure_dvd (q : R) (c : ℕ) :
    (q - 1) ^ 4 ∣ (q ^ 2 - 1) ^ 2 * (P q c ^ 2 - (c : R) ^ 2 * q ^ (2 * (c - 1))) := by
  obtain ⟨k, hk⟩ := qint_departure_dvd q c
  refine ⟨(q + 1) ^ 2 * k * (P q c + c * q ^ (c - 1)), ?_⟩
  have e : P q c ^ 2 - (c : R) ^ 2 * q ^ (2 * (c - 1))
      = (P q c - c * q ^ (c - 1)) * (P q c + c * q ^ (c - 1)) := by ring
  rw [e, hk]; ring

/-- The first-order coefficient of the un-symmetrised derivative. -/
def unsymQ (q : R) (c : ℕ) : R := ∑ j ∈ range c, (q + 1) * ∑ i ∈ range j, (q ^ 2) ^ i

/-- **Contrast: the un-symmetrised derivative has a first-order artefact.** -/
theorem unsym_first_order (q : R) (c : ℕ) : P q c - c = (q - 1) * unsymQ q c := by
  have e : P q c - c = ∑ j ∈ range c, ((q ^ 2) ^ j - 1) := by
    simp [P, Finset.sum_sub_distrib]
  rw [e, unsymQ, Finset.mul_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [← geom_sum_mul (q ^ 2) j]; ring

theorem unsymQ_at_one (c : ℕ) : unsymQ (1 : R) c = ((c * (c - 1) : ℕ) : R) := by
  have e : unsymQ (1 : R) c = ((∑ j ∈ range c, j * 2 : ℕ) : R) := by
    simp only [unsymQ, one_pow, Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_one]
    push_cast
    refine Finset.sum_congr rfl fun j _ => ?_
    ring
  rw [e, ← Finset.sum_mul, Finset.sum_range_id_mul_two]

theorem unsymQ_at_one_ne_zero {c : ℕ} (hc : 2 ≤ c) : unsymQ (1 : ℤ) c ≠ 0 := by
  rw [unsymQ_at_one]
  have : 0 < c * (c - 1) := Nat.mul_pos (by omega) (by omega)
  exact_mod_cast this.ne'

end QOU.Units.HeckeLongWavelength
