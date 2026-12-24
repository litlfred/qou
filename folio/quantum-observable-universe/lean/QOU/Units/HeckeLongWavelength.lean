import Mathlib.Tactic
import Mathlib.Algebra.Ring.GeomSum

/-!
# Long-wavelength order of the Jucys–Murphy Laplacian (N64, issue #14178)

The named choice N64 reads the four-dimensional gauge, fermion and Hodge actions as the
long-wavelength effective action of the fixed-`q₀` lattice, "with error of order `(a/ξ)²`".
This file proves, ring-first and with no division, the algebra behind that error order.

Write `J` for a multiplicative Jucys–Murphy element of `H_n(q)` (corpus `qJM`,
`J_{m+1} = σ_m J_m σ_m`) and `J'` for its inverse (corpus `qJMInv`). On a seminormal
vector `J` acts by `q^{2c}`, `c` the content of the box (Ram 1997, Thm 3.22; corpus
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

* `lap_eq`, `B_closed`, `eigen_expand`: the exact error term. The eigenvalue is an integer
  polynomial in `u = (q − q⁻¹)²`, `c² u + B_c u² + u³ r`, with `12 B_c = c²(c² − 1)`.
* `eigen_closed_form`, `coeff_form`: every coefficient, for every content. The eigenvalue
  is a sum of two Chebyshev-type sums `Σ C(n+j, 2j) uʲ`; the coefficient of `uᵏ` at content
  `c` is `(c/k)·C(c+k−1, 2k−1)`, stated division-free.
* `odd_symbol_eq_zero_iff` (over `ℝ`, archimedean) and `odd_symbol_zero_of_root`: the
  bar-odd symbol has one zero on the real line but recurs at roots of unity.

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

/-! ## Exact form of the error term (T7)

With `u = (a − b)²` and `a b = 1`, the Laplacian eigenvalue `(a^c − b^c)²` is the integer
polynomial `lap u c`, defined by the Chebyshev-type recursion below. Its `u`-coefficient is
`c²` (the long-wavelength term) and its `u²`-coefficient is `B c` with `12 B c = c²(c² − 1)`;
the whole error term is the finite tail `B c · u² + u³ · r`. The probe lists the closed form
`Σ_{k=1}^{c} (c/k) binom(c+k−1, 2k−1) u^k` for `c ≤ 20`. -/

/-- `lap u c`: `0, u, …`, with `lap u (c+2) = (u + 2) lap u (c+1) − lap u c + 2u`. -/
def lap (u : R) : ℕ → R
  | 0 => 0
  | 1 => u
  | (c + 2) => (u + 2) * lap u (c + 1) - lap u c + 2 * u

theorem lap_eq_aux (a b : R) (hab : a * b = 1) :
    ∀ c : ℕ, (a ^ c - b ^ c) ^ 2 = lap ((a - b) ^ 2) c ∧
      (a ^ (c + 1) - b ^ (c + 1)) ^ 2 = lap ((a - b) ^ 2) (c + 1)
  | 0 => ⟨by simp [lap], by simp [lap]⟩
  | (c + 1) => by
    obtain ⟨h0, h1⟩ := lap_eq_aux a b hab c
    refine ⟨h1, ?_⟩
    have hAB : a ^ c * b ^ c = 1 := by rw [← mul_pow, hab, one_pow]
    show _ = (((a - b) ^ 2) + 2) * lap ((a - b) ^ 2) (c + 1) - lap ((a - b) ^ 2) c
      + 2 * (a - b) ^ 2
    rw [← h0, ← h1]
    linear_combination
      (2 * (a ^ c) ^ 2 * a ^ 2 - (a ^ c) ^ 2 * a * b - (a ^ c) ^ 2 + 2 * a ^ c * b ^ c * a ^ 2
        - 6 * a ^ c * b ^ c * a * b + 2 * a ^ c * b ^ c * b ^ 2 - 2 * a ^ c * b ^ c
        - (b ^ c) ^ 2 * a * b + 2 * (b ^ c) ^ 2 * b ^ 2 - (b ^ c) ^ 2 + 4) * hab
      + (2 * a ^ 2 + 2 * b ^ 2 - 4) * hAB

/-- **The eigenvalue is an integer polynomial in `u = h²`.** -/
theorem lap_eq (a b : R) (hab : a * b = 1) (c : ℕ) :
    (a ^ c - b ^ c) ^ 2 = lap ((a - b) ^ 2) c := (lap_eq_aux a b hab c).1

/-- The `u²`-coefficient: `B 0 = B 1 = 0`, `B (c+2) = 2 B (c+1) − B c + (c+1)²`. -/
def B : ℕ → ℤ
  | 0 => 0
  | 1 => 0
  | (c + 2) => 2 * B (c + 1) - B c + ((c : ℤ) + 1) ^ 2

theorem B_closed_aux : ∀ c : ℕ, 12 * B c = (c : ℤ) ^ 2 * ((c : ℤ) ^ 2 - 1) ∧
    12 * B (c + 1) = ((c : ℤ) + 1) ^ 2 * (((c : ℤ) + 1) ^ 2 - 1)
  | 0 => ⟨by simp [B], by simp [B]⟩
  | (c + 1) => by
    obtain ⟨h0, h1⟩ := B_closed_aux c
    refine ⟨by push_cast; exact h1, ?_⟩
    show 12 * (2 * B (c + 1) - B c + ((c : ℤ) + 1) ^ 2) = _
    push_cast
    linear_combination 2 * h1 - h0

/-- **Leading error coefficient:** `12 B c = c² (c² − 1)`. -/
theorem B_closed (c : ℕ) : 12 * B c = (c : ℤ) ^ 2 * ((c : ℤ) ^ 2 - 1) := (B_closed_aux c).1

theorem lap_expand_aux (u : R) : ∀ c : ℕ,
    (∃ r, lap u c = (c : R) ^ 2 * u + (B c : R) * u ^ 2 + u ^ 3 * r) ∧
    (∃ r, lap u (c + 1) = ((c : R) + 1) ^ 2 * u + (B (c + 1) : R) * u ^ 2 + u ^ 3 * r)
  | 0 => ⟨⟨0, by simp [lap, B]⟩, ⟨0, by simp [lap, B]⟩⟩
  | (c + 1) => by
    obtain ⟨⟨r0, h0⟩, ⟨r1, h1⟩⟩ := lap_expand_aux u c
    refine ⟨⟨r1, by push_cast; exact h1⟩, ⟨(B (c + 1) : R) + (u + 2) * r1 - r0, ?_⟩⟩
    show (u + 2) * lap u (c + 1) - lap u c + 2 * u = _
    rw [h0, h1]
    simp only [B]
    push_cast
    ring

/-- **Exact error term.** The eigenvalue of the Jucys–Murphy Laplacian is
`c² u + B c · u² + u³ r` with `u = (q − q⁻¹)²` and `12 B c = c²(c² − 1)`. -/
theorem eigen_expand (a b : R) (hab : a * b = 1) (c : ℕ) :
    ∃ r, (a ^ c - b ^ c) ^ 2
      = (c : R) ^ 2 * (a - b) ^ 2 + (B c : R) * ((a - b) ^ 2) ^ 2 + ((a - b) ^ 2) ^ 3 * r := by
  rw [lap_eq a b hab]; exact (lap_expand_aux _ c).1

/-! ## Doublers in the content picture (T8)

The bar-odd first-derivative symbol `q^{2c} − q^{−2c}` has a single zero on the real line
`0 < q ≠ 1`, but on the unit circle its zeros recur: at any `q` with `q^{4c} = 1`. Under the
N65 Reading real `q` is imaginary (Euclidean) momentum, so for propagating momentum the zeros
repeat and the Nielsen–Ninomiya counting is not bypassed by this construction alone. -/

/-- On the real line the odd symbol vanishes only at content `0`. -/
theorem odd_symbol_eq_zero_iff {q : ℝ} (h0 : 0 < q) (h1 : q ≠ 1) (c : ℤ) :
    q ^ (2 * c) - q ^ (-(2 * c)) = 0 ↔ c = 0 := by
  constructor
  · intro h
    have := zpow_right_injective₀ h0 h1 (sub_eq_zero.mp h)
    omega
  · rintro rfl; simp

/-- At a root of unity with `q^{4c} = 1` the odd symbol vanishes again (a doubler). -/
theorem odd_symbol_zero_of_root (q qi : R) (hq : q * qi = 1) (c : ℕ) (h4 : q ^ (4 * c) = 1) :
    q ^ (2 * c) - qi ^ (2 * c) = 0 := by
  have h1 : (q * qi) ^ (2 * c) = 1 := by rw [hq, one_pow]
  linear_combination qi ^ (2 * c) * h4 - q ^ (2 * c) * h1


/-! ## Closed form of the exact error term (T7, every `c`) -/

section ErrorClosedForm

open Polynomial

/-- Pascal form of the Chebyshev recursion for `C(c+j, 2j)`. -/
theorem d_rec (c j : ℕ) :
    ((c + 2 + (j + 1)).choose (2 * (j + 1)) : ℤ)
      = ((c + 1 + j).choose (2 * j) : ℤ) + 2 * ((c + 1 + (j + 1)).choose (2 * (j + 1)))
        - ((c + (j + 1)).choose (2 * (j + 1))) := by
  have e1 : c + 2 + (j + 1) = (c + j + 1) + 1 + 1 := by ring
  have e2 : c + 1 + (j + 1) = (c + j + 1) + 1 := by ring
  have e3 : c + (j + 1) = c + j + 1 := by ring
  have e4 : c + 1 + j = c + j + 1 := by ring
  have f1 : 2 * (j + 1) = 2 * j + 1 + 1 := by ring
  rw [e1, e2, e3, e4, f1, Nat.choose_succ_succ' (c + j + 1 + 1), Nat.choose_succ_succ' (c + j + 1),
    Nat.choose_succ_succ' (c + j + 1) (2 * j + 1)]
  push_cast; ring

/-- Chebyshev-type polynomials `cheb 0 = 1`, `cheb 1 = 1 + X`, `cheb (c+2) = (X+2) cheb (c+1) − cheb c`. -/
noncomputable def cheb : ℕ → ℤ[X]
  | 0 => 1
  | 1 => 1 + X
  | (c + 2) => (X + C 2) * cheb (c + 1) - cheb c

theorem coeff_shift (P : ℤ[X]) (j : ℕ) :
    ((X + C 2) * P).coeff (j + 1) = P.coeff j + 2 * P.coeff (j + 1) := by
  rw [add_mul, coeff_add, coeff_X_mul, coeff_C_mul]

theorem coeff_shift0 (P : ℤ[X]) : ((X + C 2) * P).coeff 0 = 2 * P.coeff 0 := by
  rw [add_mul, coeff_add, coeff_X_mul_zero, coeff_C_mul, zero_add]

theorem coeff_cheb : ∀ c j : ℕ, (cheb c).coeff j = ((c + j).choose (2 * j) : ℤ)
  | 0, j => by
    rcases j with _ | j
    · simp [cheb]
    · rw [Nat.choose_eq_zero_of_lt (by omega)]; simp [cheb, coeff_one]
  | 1, j => by
    rcases j with _ | _ | j
    · simp [cheb]
    · simp [cheb, coeff_X, coeff_one]
    · rw [Nat.choose_eq_zero_of_lt (by omega)]
      simp [cheb, coeff_one, coeff_X]
  | (c + 2), j => by
    have h1 := coeff_cheb (c + 1)
    have h0 := coeff_cheb c
    show ((X + C 2) * cheb (c + 1) - cheb c).coeff j = _
    rcases j with _ | j
    · rw [coeff_sub, coeff_shift0, h1, h0]; simp
    · rw [coeff_sub, coeff_shift, h1, h1, h0, d_rec]


/-- Evaluation of `cheb c` in `R`. -/
noncomputable def chebEval (u : R) (c : ℕ) : R := (cheb c).eval₂ (Int.castRingHom R) u

theorem chebEval_rec (u : R) (c : ℕ) :
    chebEval u (c + 2) = (u + 2) * chebEval u (c + 1) - chebEval u c := by
  simp [chebEval, cheb, eval₂_mul, eval₂_add, eval₂_sub]

theorem lap_eq_cheb_aux (u : R) : ∀ c : ℕ,
    lap u (c + 1) = chebEval u (c + 1) + chebEval u c - 2 ∧
    lap u (c + 2) = chebEval u (c + 2) + chebEval u (c + 1) - 2
  | 0 => by
    refine ⟨?_, ?_⟩
    · simp [lap, chebEval, cheb]; ring
    · rw [chebEval_rec]; simp [lap, chebEval, cheb]; ring
  | (c + 1) => by
    obtain ⟨_, h1⟩ := lap_eq_cheb_aux u c
    refine ⟨h1, ?_⟩
    obtain ⟨h0, _⟩ := lap_eq_cheb_aux u c
    show (u + 2) * lap u (c + 2) - lap u (c + 1) + 2 * u = _
    rw [h0, h1, chebEval_rec u (c + 1)]
    linear_combination (-1 : R) * chebEval_rec u c

theorem chebEval_sum (u : R) (c : ℕ) :
    chebEval u c = ∑ j ∈ range (c + 1), (((c + j).choose (2 * j) : ℕ) : R) * u ^ j := by
  have hdeg : (cheb c).natDegree < c + 1 := by
    rw [Nat.lt_succ_iff, natDegree_le_iff_coeff_eq_zero]
    intro N hN
    rw [coeff_cheb, Nat.choose_eq_zero_of_lt (by omega)]; simp
  rw [chebEval, eval₂_eq_sum_range' _ hdeg]
  refine sum_congr rfl fun j _ => ?_
  rw [coeff_cheb]; simp

/-- **Closed form of the exact error term, every `c`.** With `u = (q − q⁻¹)²`, the
Jucys–Murphy Laplacian eigenvalue of content `c + 1` is
`Σ_{j ≤ c+1} C(c+1+j, 2j) u^j + Σ_{j ≤ c} C(c+j, 2j) u^j − 2`. The two constant terms cancel
the `−2`, and the coefficient of `u^k`, `k ≥ 1`, is `C(c+1+k, 2k) + C(c+k, 2k)`, which equals
`((c+1)/k) · C(c+k, 2k−1)` (the form checked by the probe, T7b). -/
theorem eigen_closed_form (a b : R) (hab : a * b = 1) (c : ℕ) :
    (a ^ (c + 1) - b ^ (c + 1)) ^ 2
      = ∑ j ∈ range (c + 2), (((c + 1 + j).choose (2 * j) : ℕ) : R) * ((a - b) ^ 2) ^ j
        + ∑ j ∈ range (c + 1), (((c + j).choose (2 * j) : ℕ) : R) * ((a - b) ^ 2) ^ j - 2 := by
  rw [lap_eq a b hab, (lap_eq_cheb_aux _ c).1, chebEval_sum, chebEval_sum]

/-- The coefficient of `u^(k+1)` in the closed form is `C(c+k+2, 2k+2) + C(c+k+1, 2k+2)`;
times `k + 1` it is `(c+1) · C(c+k+1, 2k+1)`, i.e. the probe's `(c/k)·C(c+k−1, 2k−1)` at
content `c + 1`. Division-free. -/
theorem coeff_form (c k : ℕ) :
    ((k + 1) * ((c + 1 + (k + 1)).choose (2 * (k + 1)) + (c + (k + 1)).choose (2 * (k + 1))) : ℤ)
      = (c + 1) * ((c + 1 + k).choose (2 * k + 1)) := by
  have e1 : c + 1 + (k + 1) = c + k + 1 + 1 := by ring
  have e2 : 2 * (k + 1) = 2 * k + 1 + 1 := by ring
  have e3 : c + (k + 1) = c + k + 1 := by ring
  have e4 : c + 1 + k = c + k + 1 := by ring
  rw [e1, e2, e3, e4, Nat.choose_succ_succ']
  rcases le_or_gt k c with hkc | hkc
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hkc
    have key := Nat.choose_succ_right_eq (k + d + k + 1) (2 * k + 1)
    have hsub : k + d + k + 1 - (2 * k + 1) = d := by omega
    rw [hsub] at key
    have key' : (((k + d + k + 1).choose (2 * k + 1 + 1) : ℕ) : ℤ) * (2 * k + 1 + 1)
        = (((k + d + k + 1).choose (2 * k + 1) : ℕ) : ℤ) * d := by exact_mod_cast key
    push_cast
    linear_combination key'
  · rw [Nat.choose_eq_zero_of_lt (by omega : c + k + 1 < 2 * k + 1),
      Nat.choose_eq_zero_of_lt (by omega : c + k + 1 < 2 * k + 1 + 1)]
    simp

end ErrorClosedForm


/-! ## Bar symmetry is not forced by positivity (T10)

The rate of `(J − 1)²` is `f(z) = (z − 1)²` with `z = q^{2c}`: a square, zero at the vacuum,
and not bar-symmetric. At `z = 2`, clearing the denominator of `f(1/2)` by `4`:
`4·f(2) = 4` while `4·f(1/2) = (1 − 2)² = 1`. -/
theorem unsym_example : (4 : ℤ) * (2 - 1) ^ 2 ≠ (1 - 2) ^ 2 := by norm_num

end QOU.Units.HeckeLongWavelength
