/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Duality for `q`-difference equations with a `q`-exponential potential

Let `A` be a commutative ring and let `χ = Σ_{i ≤ d} χ_i Sⁱ`, `v = Σ_{i < d} v_i Sⁱ` with `d ≥ 2`,
where `S` shifts the index of a sequence. We study the equation of order `d`

  `χ(S) y = q^{μ+1} v(S) y`,

and its adjoint, over the formal power series ring `A⟦q⟧`.

* `solution`: for `t` with `χ(t) = 0` the Frobenius series
  `y_μ = Σ_n p_n q^{n(μ+1)} t^μ`, `p_{n+1} χ(q^{n+1} t) = p_n v(qⁿ t)`, solves the equation.
* `adjoint_solution`: for `w` with `Σ χ_i w^{d-i} = 0` (so `w = 1/s` for a unit root `s`) the
  series `z_k = Σ_n g_n q^{nk} w^k` solves the adjoint equation.
* `concomitant_succ`: the bilinear concomitant of a solution and an adjoint solution does not
  depend on the index. This holds for any coefficients.
* `duality`: for the two Frobenius series the concomitant is the constant
  `Σ_{i ≤ d} Σ_{j < i} χ_i t^{d-2+j} w^{d+j-i}`, to all orders in `q`. Its value is read off from
  the first terms, since `y_μ - t^μ` and `z_k - w^k` tend to zero in the `q`-adic topology.

The coefficients `t` and `w` live in one ring `A`, so a tensor square, a ring of truncated
polynomials or a pair of distinct roots are all allowed. No root needs to be simple.
-/

namespace QDifferenceDuality

open PowerSeries Finset

variable {A : Type*} [CommRing A]

/-! ### `q`-adic sums -/

/-- The `q`-adic sum of a sequence whose `n`-th term is divisible by `q^{n-1}`. -/
noncomputable def qSum (f : ℕ → A⟦X⟧) : A⟦X⟧ :=
  PowerSeries.mk fun i => coeff i (∑ n ∈ range (i + 2), f n)

/-- The `n`-th term is divisible by `q^{n-1}`. -/
def Admissible (f : ℕ → A⟦X⟧) : Prop := ∀ n, (X : A⟦X⟧) ^ (n - 1) ∣ f n

lemma coeff_qSum {f : ℕ → A⟦X⟧} (hf : Admissible f) {i M : ℕ} (hM : i + 2 ≤ M) :
    coeff i (qSum f) = coeff i (∑ n ∈ range M, f n) := by
  obtain ⟨c, rfl⟩ := Nat.exists_eq_add_of_le hM
  induction c with
  | zero => simp [qSum]
  | succ c ih =>
    rw [← add_assoc, sum_range_succ, map_add, ← ih (by omega),
      X_pow_dvd_iff.1 (hf (i + 2 + c)) i (by omega), add_zero]

lemma Admissible.mul_left {f : ℕ → A⟦X⟧} (hf : Admissible f) (c : A⟦X⟧) :
    Admissible fun n => c * f n := fun n => (hf n).mul_left c

lemma Admissible.sum {ι : Type*} {s : Finset ι} {f : ι → ℕ → A⟦X⟧}
    (hf : ∀ i ∈ s, Admissible (f i)) : Admissible fun n => ∑ i ∈ s, f i n :=
  fun n => dvd_sum fun i hi => hf i hi n

lemma qSum_mul_left {f : ℕ → A⟦X⟧} (hf : Admissible f) (c : A⟦X⟧) :
    qSum (fun n => c * f n) = c * qSum f := by
  ext i
  rw [coeff_qSum (hf.mul_left c) le_rfl, ← mul_sum, coeff_mul, coeff_mul]
  refine sum_congr rfl fun p hp => ?_
  have := mem_antidiagonal.1 hp
  rw [coeff_qSum hf (show p.2 + 2 ≤ i + 2 by omega)]

lemma qSum_sum {ι : Type*} {s : Finset ι} {f : ι → ℕ → A⟦X⟧} :
    qSum (fun n => ∑ i ∈ s, f i n) = ∑ i ∈ s, qSum (f i) := by
  ext i
  simp only [qSum, coeff_mk, map_sum]
  rw [sum_comm]

/-- A linear relation between five sequences passes to their sums. -/
lemma qSum_relation {a b c d f : ℕ → A⟦X⟧} (ha : Admissible a) (hb : Admissible b)
    (hc : Admissible c) (hd : Admissible d) (hf : Admissible f) (r s t u : A⟦X⟧)
    (h : ∀ n, a n = r * b n + s * c n + t * d n + u * f n) :
    qSum a = r * qSum b + s * qSum c + t * qSum d + u * qSum f := by
  rw [← qSum_mul_left hb, ← qSum_mul_left hc, ← qSum_mul_left hd, ← qSum_mul_left hf]
  ext i
  rw [coeff_qSum ha le_rfl]
  simp only [map_add, qSum, coeff_mk]
  rw [← map_add, ← map_add, ← map_add, ← sum_add_distrib, ← sum_add_distrib, ← sum_add_distrib]
  exact congrArg _ (sum_congr rfl fun n _ => h n)

lemma qSum_succ {f : ℕ → A⟦X⟧} (hf : Admissible f) :
    qSum f = f 0 + qSum fun n => f (n + 1) := by
  have h : Admissible fun n => f (n + 1) := fun n =>
    (pow_dvd_pow X (by omega)).trans (hf (n + 1))
  ext i
  rw [coeff_qSum hf (show i + 2 ≤ i + 3 by omega), sum_range_succ', map_add, map_add,
    coeff_qSum h le_rfl, add_comm]

lemma dvd_qSum {f : ℕ → A⟦X⟧} {m : ℕ} (h : ∀ n, (X : A⟦X⟧) ^ m ∣ f n) : X ^ m ∣ qSum f := by
  rw [X_pow_dvd_iff]
  intro i hi
  rw [qSum, coeff_mk]
  exact X_pow_dvd_iff.1 (dvd_sum fun n _ => h n) i hi

/-! ### The bilinear concomitant -/

/-- The bilinear concomitant of order `e + 2` of two sequences, with coefficients `a i k`. -/
def concomitant {S : Type*} [CommRing S] (e : ℕ) (a : ℕ → ℕ → S) (y z : ℕ → S) (κ : ℕ) : S :=
  ∑ i ∈ range (e + 3), ∑ j ∈ range i,
    a i (κ + e + 2 + j - i) * y (κ + e + j) * z (κ + e + 2 + j - i)

/-- The concomitant of a solution and an adjoint solution does not depend on the index. -/
theorem concomitant_succ {S : Type*} [CommRing S] (e : ℕ) (a : ℕ → ℕ → S) (y z : ℕ → S)
    (hy : ∀ κ, ∑ i ∈ range (e + 3), a i (κ + e + 2) * y (κ + e + i) = 0)
    (hz : ∀ κ, ∑ i ∈ range (e + 3), a i (κ + e + 2 - i) * z (κ + e + 2 - i) = 0) (κ : ℕ) :
    concomitant e a y z (κ + 1) = concomitant e a y z κ := by
  rw [← sub_eq_zero, concomitant, concomitant, ← sum_sub_distrib]
  have key : ∀ i ∈ range (e + 3),
      (∑ j ∈ range i, a i (κ + 1 + e + 2 + j - i) * y (κ + 1 + e + j) *
          z (κ + 1 + e + 2 + j - i)) -
        ∑ j ∈ range i, a i (κ + e + 2 + j - i) * y (κ + e + j) * z (κ + e + 2 + j - i) =
      z (κ + e + 2) * (a i (κ + e + 2) * y (κ + e + i)) -
        y (κ + e) * (a i (κ + e + 2 - i) * z (κ + e + 2 - i)) := by
    intro i _
    have h := sum_range_sub
      (fun j => a i (κ + e + 2 + j - i) * y (κ + e + j) * z (κ + e + 2 + j - i)) i
    rw [sum_sub_distrib] at h
    have e : ∀ j ∈ range i, a i (κ + 1 + e + 2 + j - i) * y (κ + 1 + e + j) *
        z (κ + 1 + e + 2 + j - i) = a i (κ + e + 2 + (j + 1) - i) * y (κ + e + (j + 1)) *
          z (κ + e + 2 + (j + 1) - i) := fun j _ => by
      rw [show κ + 1 + e + 2 + j - i = κ + e + 2 + (j + 1) - i by omega,
        show κ + 1 + e + j = κ + e + (j + 1) by omega]
    rw [sum_congr rfl e]
    rw [h, Nat.add_sub_cancel, add_zero, add_zero]
    ring
  rw [sum_congr rfl key, sum_sub_distrib, ← mul_sum, ← mul_sum, hy, hz, mul_zero, mul_zero,
    sub_zero]

theorem concomitant_eq_zero_index {S : Type*} [CommRing S] (e : ℕ) (a : ℕ → ℕ → S) (y z : ℕ → S)
    (hy : ∀ κ, ∑ i ∈ range (e + 3), a i (κ + e + 2) * y (κ + e + i) = 0)
    (hz : ∀ κ, ∑ i ∈ range (e + 3), a i (κ + e + 2 - i) * z (κ + e + 2 - i) = 0) (κ : ℕ) :
    concomitant e a y z κ = concomitant e a y z 0 := by
  induction κ with
  | zero => rfl
  | succ κ ih => rw [concomitant_succ e a y z hy hz, ih]

/-- If two solution pairs, for coefficients that agree in the limit, agree in the limit, then
the concomitants agree exactly. -/
theorem concomitant_eq_of_limit (e : ℕ) (a a' : ℕ → ℕ → A⟦X⟧) (y z y' z' : ℕ → A⟦X⟧)
    (hy : ∀ κ, ∑ i ∈ range (e + 3), a i (κ + e + 2) * y (κ + e + i) = 0)
    (hz : ∀ κ, ∑ i ∈ range (e + 3), a i (κ + e + 2 - i) * z (κ + e + 2 - i) = 0)
    (hy' : ∀ κ, ∑ i ∈ range (e + 3), a' i (κ + e + 2) * y' (κ + e + i) = 0)
    (hz' : ∀ κ, ∑ i ∈ range (e + 3), a' i (κ + e + 2 - i) * z' (κ + e + 2 - i) = 0)
    (ha : ∀ i k, (X : A⟦X⟧) ^ (k - 1) ∣ a i k - a' i k)
    (hyy : ∀ k, (X : A⟦X⟧) ^ (k - 1) ∣ y k - y' k)
    (hzz : ∀ k, (X : A⟦X⟧) ^ (k - 1) ∣ z k - z' k) (κ : ℕ) :
    concomitant e a y z κ = concomitant e a' y' z' 0 := by
  rw [concomitant_eq_zero_index e a y z hy hz, ← sub_eq_zero]
  ext m
  have h : (X : A⟦X⟧) ^ (m + 1) ∣
      concomitant e a y z (m + 2) - concomitant e a' y' z' (m + 2) := by
    rw [concomitant, concomitant, ← sum_sub_distrib]
    refine dvd_sum fun i hi => ?_
    rw [← sum_sub_distrib]
    refine dvd_sum fun j _ => ?_
    have hi := mem_range.1 hi
    have h1 := (pow_dvd_pow (X : A⟦X⟧) (show m + 1 ≤ m + 2 + e + 2 + j - i - 1 by omega)).trans
      (ha i (m + 2 + e + 2 + j - i))
    have h2 := (pow_dvd_pow (X : A⟦X⟧) (show m + 1 ≤ m + 2 + e + j - 1 by omega)).trans
      (hyy (m + 2 + e + j))
    have h3 := (pow_dvd_pow (X : A⟦X⟧) (show m + 1 ≤ m + 2 + e + 2 + j - i - 1 by omega)).trans
      (hzz (m + 2 + e + 2 + j - i))
    generalize m + 2 + e + 2 + j - i = k at *
    generalize m + 2 + e + j = l at *
    have : a i k * y l * z k - a' i k * y' l * z' k =
        (a i k - a' i k) * (y l * z k) + (y l - y' l) * (a' i k * z k) +
          (z k - z' k) * (a' i k * y' l) := by ring
    rw [this]
    exact dvd_add (dvd_add (h1.mul_right _) (h2.mul_right _)) (h3.mul_right _)
  rw [concomitant_eq_zero_index e a y z hy hz, concomitant_eq_zero_index e a' y' z' hy' hz'] at h
  simpa using X_pow_dvd_iff.1 h m (by omega)

/-! ### The Frobenius series -/

/-- The Frobenius series `Σ_n p_n q^{n(μ+1)} t^μ`. -/
noncomputable def frobenius (p : ℕ → A⟦X⟧) (t : A) (μ : ℕ) : A⟦X⟧ :=
  qSum fun n => p n * X ^ (n * (μ + 1)) * C t ^ μ

/-- The adjoint Frobenius series `Σ_n g_n q^{nk} w^k`. -/
noncomputable def adjointFrobenius (g : ℕ → A⟦X⟧) (w : A) (k : ℕ) : A⟦X⟧ :=
  qSum fun n => g n * X ^ (n * k) * C w ^ k

lemma admissible_frobenius (p : ℕ → A⟦X⟧) (t : A) (μ : ℕ) :
    Admissible fun n => p n * X ^ (n * (μ + 1)) * C t ^ μ := fun n =>
  Dvd.dvd.mul_right (Dvd.dvd.mul_left (pow_dvd_pow X (by nlinarith [Nat.sub_le n 1])) _) _

lemma admissible_adjointFrobenius {g : ℕ → A⟦X⟧} (hg : Admissible g) (w : A) (k : ℕ) :
    Admissible fun n => g n * X ^ (n * k) * C w ^ k := fun n =>
  Dvd.dvd.mul_right (Dvd.dvd.mul_right (hg n) _) _

variable (e : ℕ) (χ : ℕ → A) (v : ℕ → A⟦X⟧)

/-- The coefficients `χ_i - q^{k-1} v_i` of the equation. -/
noncomputable def coeffs (i k : ℕ) : A⟦X⟧ := C (χ i) - X ^ (k - 1) * v i

/-- The Frobenius series solves `χ(S) y = q^{μ+1} v(S) y`. -/
theorem solution {p : ℕ → A⟦X⟧} {t : A} (ht : ∑ i ∈ range (e + 3), χ i * t ^ i = 0)
    (hp : ∀ n, p (n + 1) * ∑ i ∈ range (e + 3), C (χ i) * (X ^ (n + 1) * C t) ^ i =
      p n * ∑ i ∈ range (e + 3), v i * (X ^ n * C t) ^ i) (μ : ℕ) :
    ∑ i ∈ range (e + 3), C (χ i) * frobenius p t (μ + i) =
      X ^ (μ + 1) * ∑ i ∈ range (e + 3), v i * frobenius p t (μ + i) := by
  have adm := fun k => admissible_frobenius p t k
  have lhs : ∑ i ∈ range (e + 3), C (χ i) * frobenius p t (μ + i) =
      qSum fun n => ∑ i ∈ range (e + 3),
        C (χ i) * (p n * X ^ (n * (μ + i + 1)) * C t ^ (μ + i)) := by
    rw [qSum_sum]
    exact sum_congr rfl fun i _ => (qSum_mul_left (adm _) _).symm
  have rhs : X ^ (μ + 1) * ∑ i ∈ range (e + 3), v i * frobenius p t (μ + i) =
      qSum fun n => X ^ (μ + 1) * ∑ i ∈ range (e + 3),
        v i * (p n * X ^ (n * (μ + i + 1)) * C t ^ (μ + i)) := by
    rw [qSum_mul_left (Admissible.sum fun i _ => (adm _).mul_left _), qSum_sum]
    exact congrArg _ (sum_congr rfl fun i _ => (qSum_mul_left (adm _) _).symm)
  rw [lhs, rhs, qSum_succ (Admissible.sum fun i _ => (adm _).mul_left _)]
  have h0 : ∑ i ∈ range (e + 3), C (χ i) * (p 0 * X ^ (0 * (μ + i + 1)) * C t ^ (μ + i)) =
      p 0 * C t ^ μ * C (∑ i ∈ range (e + 3), χ i * t ^ i) := by
    rw [map_sum, mul_sum]
    refine sum_congr rfl fun i _ => ?_
    rw [map_mul, map_pow, pow_add]; ring
  rw [h0, ht, map_zero, mul_zero, zero_add]
  congr 1
  funext n
  calc _ = (p (n + 1) * ∑ i ∈ range (e + 3), C (χ i) * (X ^ (n + 1) * C t) ^ i) *
        (X ^ ((n + 1) * (μ + 1)) * C t ^ μ) := by
        rw [mul_sum, sum_mul]
        refine sum_congr rfl fun i _ => ?_
        rw [mul_pow, ← pow_mul,
          show (n + 1) * (μ + i + 1) = (n + 1) * i + (n + 1) * (μ + 1) by ring, pow_add, pow_add]
        ring
    _ = _ := by
        rw [hp, mul_sum, mul_sum, sum_mul]
        refine sum_congr rfl fun i _ => ?_
        rw [mul_pow, ← pow_mul, show (n + 1) * (μ + 1) = μ + 1 + n * (μ + 1) by ring,
          show n * (μ + i + 1) = n * i + n * (μ + 1) by ring, pow_add, pow_add, pow_add]
        ring

/-- The adjoint Frobenius series solves the adjoint equation. -/
theorem adjoint_solution {g : ℕ → A⟦X⟧} {w : A} (hv : v (e + 2) = 0) (hg : Admissible g)
    (hw : ∑ i ∈ range (e + 3), χ i * w ^ (e + 2 - i) = 0)
    (hrec : ∀ n, g (n + 1) *
        ∑ i ∈ range (e + 3), C (χ i) * (X ^ (n + 1) * C w) ^ (e + 2 - i) =
      g n * ∑ i ∈ range (e + 3),
        v i * (X ^ ((n + 1) * (e + 2 - i) - 1) * C w ^ (e + 2 - i))) (κ : ℕ) :
    ∑ i ∈ range (e + 3), C (χ i) * adjointFrobenius g w (κ + e + 2 - i) =
      ∑ i ∈ range (e + 3),
        X ^ (κ + e + 2 - i - 1) * v i * adjointFrobenius g w (κ + e + 2 - i) := by
  have adm := fun k => admissible_adjointFrobenius hg w k
  have lhs : ∑ i ∈ range (e + 3), C (χ i) * adjointFrobenius g w (κ + e + 2 - i) =
      qSum fun n => ∑ i ∈ range (e + 3), C (χ i) *
        (g n * X ^ (n * (κ + e + 2 - i)) * C w ^ (κ + e + 2 - i)) := by
    rw [qSum_sum]
    exact sum_congr rfl fun i _ => (qSum_mul_left (adm _) _).symm
  have rhs : ∑ i ∈ range (e + 3),
        X ^ (κ + e + 2 - i - 1) * v i * adjointFrobenius g w (κ + e + 2 - i) =
      qSum fun n => ∑ i ∈ range (e + 3), X ^ (κ + e + 2 - i - 1) * v i *
        (g n * X ^ (n * (κ + e + 2 - i)) * C w ^ (κ + e + 2 - i)) := by
    rw [qSum_sum]
    exact sum_congr rfl fun i _ => (qSum_mul_left (adm _) _).symm
  rw [lhs, rhs, qSum_succ (Admissible.sum fun i _ => (adm _).mul_left _)]
  have h0 : ∑ i ∈ range (e + 3),
        C (χ i) * (g 0 * X ^ (0 * (κ + e + 2 - i)) * C w ^ (κ + e + 2 - i)) =
      g 0 * C w ^ κ * C (∑ i ∈ range (e + 3), χ i * w ^ (e + 2 - i)) := by
    rw [map_sum, mul_sum]
    refine sum_congr rfl fun i hi => ?_
    have hi := mem_range.1 hi
    rw [map_mul, map_pow, show κ + e + 2 - i = κ + (e + 2 - i) by omega, pow_add]; ring
  rw [h0, hw, map_zero, mul_zero, zero_add]
  congr 1
  funext n
  calc _ = (g (n + 1) * ∑ i ∈ range (e + 3), C (χ i) * (X ^ (n + 1) * C w) ^ (e + 2 - i)) *
        (X ^ ((n + 1) * κ) * C w ^ κ) := by
        rw [mul_sum, sum_mul]
        refine sum_congr rfl fun i hi => ?_
        have hi := mem_range.1 hi
        rw [mul_pow, ← pow_mul, show κ + e + 2 - i = κ + (e + 2 - i) by omega, mul_add,
          pow_add, pow_add]
        ring
    _ = _ := by
        rw [hrec, mul_sum, sum_mul]
        refine sum_congr rfl fun i hi => ?_
        have hi := mem_range.1 hi
        rcases Nat.lt_or_ge i (e + 2) with h | h
        · obtain ⟨r, hr⟩ : ∃ r, e + 2 - i = r + 1 := ⟨e + 1 - i, by omega⟩
          rw [show κ + e + 2 - i = κ + (r + 1) by omega, hr,
            show (n + 1) * (r + 1) - 1 = n * (r + 1) + r by
              rw [show (n + 1) * (r + 1) = n * (r + 1) + r + 1 by ring]; rfl,
            show κ + (r + 1) - 1 = κ + r by omega]
          ring
        · obtain rfl : i = e + 2 := by omega
          rw [hv]; ring

lemma frobenius_sub_dvd {p : ℕ → A⟦X⟧} (hp0 : p 0 = 1) (t : A) (μ : ℕ) :
    (X : A⟦X⟧) ^ (μ - 1) ∣ frobenius p t μ - C (t ^ μ) := by
  rw [frobenius, qSum_succ (admissible_frobenius p t μ), hp0, zero_mul, pow_zero, one_mul,
    one_mul, map_pow, add_sub_cancel_left]
  exact dvd_qSum fun n => Dvd.dvd.mul_right (Dvd.dvd.mul_left
    (pow_dvd_pow X (by nlinarith [Nat.sub_le μ 1, Nat.zero_le (n * (μ + 1))])) _) _

lemma adjointFrobenius_sub_dvd {g : ℕ → A⟦X⟧} (hg : Admissible g) (hg0 : g 0 = 1) (w : A)
    (k : ℕ) : (X : A⟦X⟧) ^ (k - 1) ∣ adjointFrobenius g w k - C (w ^ k) := by
  rw [adjointFrobenius, qSum_succ (admissible_adjointFrobenius hg w k), hg0, zero_mul, pow_zero,
    one_mul, one_mul, map_pow, add_sub_cancel_left]
  exact dvd_qSum fun n => Dvd.dvd.mul_right (Dvd.dvd.mul_left
    (pow_dvd_pow X (by nlinarith [Nat.sub_le k 1, Nat.zero_le (n * k)])) _) _

/-- **Duality.** The concomitant of the Frobenius series at a root `t` and of the adjoint
Frobenius series at an inverse root `w` is constant: it does not depend on the index and has no
positive power of `q`. -/
theorem duality {p g : ℕ → A⟦X⟧} {t w : A} (hv : v (e + 2) = 0)
    (ht : ∑ i ∈ range (e + 3), χ i * t ^ i = 0)
    (hw : ∑ i ∈ range (e + 3), χ i * w ^ (e + 2 - i) = 0)
    (hp0 : p 0 = 1)
    (hp : ∀ n, p (n + 1) * ∑ i ∈ range (e + 3), C (χ i) * (X ^ (n + 1) * C t) ^ i =
      p n * ∑ i ∈ range (e + 3), v i * (X ^ n * C t) ^ i)
    (hg0 : g 0 = 1) (hg : Admissible g)
    (hrec : ∀ n, g (n + 1) *
        ∑ i ∈ range (e + 3), C (χ i) * (X ^ (n + 1) * C w) ^ (e + 2 - i) =
      g n * ∑ i ∈ range (e + 3),
        v i * (X ^ ((n + 1) * (e + 2 - i) - 1) * C w ^ (e + 2 - i))) (κ : ℕ) :
    concomitant e (coeffs χ v) (frobenius p t) (adjointFrobenius g w) κ =
      C (∑ i ∈ range (e + 3), ∑ j ∈ range i, χ i * t ^ (e + j) * w ^ (e + 2 + j - i)) := by
  rw [concomitant_eq_of_limit e (coeffs χ v) (fun i _ => C (χ i)) (frobenius p t)
    (adjointFrobenius g w) (fun k => C (t ^ k)) (fun k => C (w ^ k)) ?_ ?_ ?_ ?_ ?_
    (frobenius_sub_dvd hp0 t) (adjointFrobenius_sub_dvd hg hg0 w) κ]
  · simp [concomitant, map_sum]
  · intro κ
    have h := solution e χ v ht hp (κ + e)
    simp only [coeffs, sub_mul, sum_sub_distrib]
    rw [h, mul_sum, sub_eq_zero]
    exact sum_congr rfl fun i _ => by rw [show κ + e + 2 - 1 = κ + e + 1 by omega]; ring
  · intro κ
    simp only [coeffs, sub_mul, sum_sub_distrib]
    rw [adjoint_solution e χ v hv hg hw hrec κ, sub_self]
  · intro κ
    have : ∑ i ∈ range (e + 3), C (χ i) * C (t ^ (κ + e + i)) =
        C (t ^ (κ + e) * ∑ i ∈ range (e + 3), χ i * t ^ i) := by
      rw [mul_sum, map_sum]
      exact sum_congr rfl fun i _ => by rw [← map_mul, pow_add]; congr 1; ring
    rw [this, ht, mul_zero, map_zero]
  · intro κ
    have : ∑ i ∈ range (e + 3), C (χ i) * C (w ^ (κ + e + 2 - i)) =
        C (w ^ κ * ∑ i ∈ range (e + 3), χ i * w ^ (e + 2 - i)) := by
      rw [mul_sum, map_sum]
      refine sum_congr rfl fun i hi => ?_
      have hi := mem_range.1 hi
      rw [← map_mul, show κ + e + 2 - i = κ + (e + 2 - i) by omega, pow_add]; congr 1; ring
    rw [this, hw, mul_zero, map_zero]
  · intro i k
    exact ⟨-v i, by simp only [coeffs]; ring⟩

end QDifferenceDuality
