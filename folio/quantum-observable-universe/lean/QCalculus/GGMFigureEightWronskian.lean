import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases

/-!
# Garoufalidis–Gu–Mariño, Theorem 9: the Wronskian `W_m(q)` of the `4₁` knot over `R⟦q⟧`

Garoufalidis–Gu–Mariño, *Peacock patterns and resurgence in complex Chern–Simons theory*,
§3.1, Theorem 9, eqs. (49)–(55), pp. 14–15. Over any commutative ring `[CommRing R]`, put in
`PowerSeries R` (`R⟦q⟧`):

  `G⁰_m = Σ_n (-1)ⁿ q^{n(n+1)/2+mn}/(q;q)_n²`,
  `G¹_m = Σ_n (-1)ⁿ q^{n(n+1)/2+mn}/(q;q)_n² (2m + E₁(q) + 2 Σ_{j≤n} (1+q^j)/(1-q^j))`,

and `W_m = [[G⁰_m, G¹_m], [G⁰_{m+1}, G¹_{m+1}]]`. Theorem 9 states that the columns of `W_m`
solve `y_{m+1} - (2 - q^m) y_m + y_{m-1} = 0` (49), that `det W_m = 2` (52), that
`½ W_m J W_mᵀ = J` (54), and that `½ W_m J W_ℓᵀ ∈ SL(2, R[q^{±1}])` (55).

## Constructive Divided/Formal-Series Translation (§7c / `qou-dk7p`)

Previously built using `PiTopology`, `ENat`, `InfiniteSum`, `Summable`, `HasSum`, `tsum`, and
`Ring.inverse` over `ℤ⟦q⟧`. Here everything is proved over **any `[CommRing R]`** with **zero**
topology, **zero** `HasSum` / `tsum`, and **zero** `Ring.inverse`:
* `invOneSubPow R j` constructs `(1 - q^{j+1})⁻¹ = ∑_{m≥0} q^{m(j+1)} ∈ R⟦q⟧` directly via
  `(j + 1) ∣ k` (`invOneSubPow_mul`);
* `formalSum` sums any `q^n`-divisible family `f : ℕ → R⟦q⟧` via the finite coefficientwise sum
  `∑_{n ≤ k} [q^k](f n)`, with algebraic `formalSum_mul_left` and finite telescoping
  `formalSum_shift_zero`.
* Specialisations to `S = PowerSeries ℤ` preserve all original Theorem 9 signatures.

All integer indices `m, ℓ` and the symmetry (53) are in `QCalculus.GGMFigureEightAllIndices`.

-- Ref: [garoufalidis-gu-marino2023peacock] Theorem 9, eqs. (49)–(55), §3.1, pp. 14–15
-/

set_option autoImplicit false

namespace QCalculus.GGMFigureEight

open PowerSeries

section CommRingFormal

variable {R : Type*} [CommRing R]

/-- The formal variable `q = X ∈ R⟦q⟧`. -/
noncomputable abbrev qR (R : Type*) [CommRing R] : PowerSeries R := PowerSeries.X

/-- Coefficient extraction for multiplication on the right by `X ^ m`. -/
theorem coeff_mul_X_pow_eq (g : PowerSeries R) (m k : ℕ) :
    PowerSeries.coeff k (g * (qR R) ^ m) =
      if m ≤ k then PowerSeries.coeff (k - m) g else 0 := by
  rw [PowerSeries.coeff_mul]
  simp_rw [PowerSeries.coeff_X_pow, mul_ite, mul_one, mul_zero]
  split_ifs with hmk
  · rw [Finset.sum_eq_single (k - m, m)]
    · simp
    · rintro ⟨a, b⟩ hab hne
      rw [Finset.mem_antidiagonal] at hab
      split_ifs with hb
      · exfalso; apply hne; ext <;> dsimp <;> omega
      · rfl
    · intro hnot
      exfalso; apply hnot; rw [Finset.mem_antidiagonal]; omega
  · refine Finset.sum_eq_zero fun ⟨a, b⟩ hab => ?_
    rw [Finset.mem_antidiagonal] at hab
    rw [if_neg (by omega : b ≠ m)]

/-- Explicit geometric inverse `(1 - q^{j+1})⁻¹ ∈ R⟦q⟧` without `Ring.inverse`. -/
def invOneSubPow (R : Type*) [CommRing R] (j : ℕ) : PowerSeries R :=
  PowerSeries.mk fun k => if (j + 1) ∣ k then 1 else 0

theorem invOneSubPow_mul (j : ℕ) :
    invOneSubPow R j * (1 - (qR R) ^ (j + 1)) = 1 := by
  ext k
  rw [mul_sub, mul_one, map_sub, coeff_mul_X_pow_eq, invOneSubPow, PowerSeries.coeff_mk,
    PowerSeries.coeff_one]
  rcases eq_or_ne k 0 with rfl | hk0
  · rw [if_pos (dvd_zero _), if_neg (by omega : ¬ j + 1 ≤ 0), if_pos rfl, sub_zero]
  · rw [if_neg hk0]
    by_cases hjk : j + 1 ≤ k
    · rw [if_pos hjk, PowerSeries.coeff_mk]
      have hdvd : (j + 1) ∣ k ↔ (j + 1) ∣ (k - (j + 1)) := by
        conv_lhs => rw [← Nat.sub_add_cancel hjk]
        exact Nat.dvd_add_self_right
      simp only [hdvd, sub_self]
    · rw [if_neg hjk, sub_zero, if_neg (Nat.not_dvd_of_pos_of_lt (by omega) (by omega))]

/-- `(q;q)_n = ∏_{i<n} (1 - q^{i+1})` in `R⟦q⟧`. -/
noncomputable def pochR (R : Type*) [CommRing R] (n : ℕ) : PowerSeries R :=
  ∏ i ∈ Finset.range n, (1 - (qR R) ^ (i + 1))

/-- Explicit inverse `1 / (q;q)_n = ∏_{i<n} (1 - q^{i+1})⁻¹` in `R⟦q⟧`. -/
noncomputable def invPochR (R : Type*) [CommRing R] (n : ℕ) : PowerSeries R :=
  ∏ i ∈ Finset.range n, invOneSubPow R i

/-- `a_n = (-1)^n q^{n(n+1)/2} / (q;q)_n²` in `R⟦q⟧`. -/
noncomputable def coefAR (R : Type*) [CommRing R] (n : ℕ) : PowerSeries R :=
  (-1) ^ n * (qR R) ^ ((n + 1).choose 2) * (invPochR R n) ^ 2

theorem coefAR_zero : coefAR R 0 = 1 := by simp [coefAR, invPochR]

theorem coefAR_succ (n : ℕ) :
    coefAR R (n + 1) * (1 - (qR R) ^ (n + 1)) ^ 2 = -((qR R) ^ (n + 1) * coefAR R n) := by
  have hip : invPochR R (n + 1) = invPochR R n * invOneSubPow R n := Finset.prod_range_succ _ _
  have hc : (n + 2).choose 2 = (n + 1).choose 2 + (n + 1) := by
    rw [Nat.choose_succ_succ', Nat.choose_one_right]; ring
  have hu : invOneSubPow R n * (1 - (qR R) ^ (n + 1)) = 1 := invOneSubPow_mul n
  rw [coefAR, coefAR, hip, hc, pow_add (qR R)]
  generalize invOneSubPow R n = B at hu ⊢
  generalize (1 - (qR R) ^ (n + 1)) = u at hu ⊢
  linear_combination
    (-(-1) ^ n * (qR R) ^ ((n + 1).choose 2) * (qR R) ^ (n + 1) * (invPochR R n) ^ 2 *
      (B * u + 1)) * hu

theorem choose_two_ge (n : ℕ) : n ≤ (n + 1).choose 2 := by
  induction n with
  | zero => simp
  | succ k ih => rw [Nat.choose_succ_succ', Nat.choose_one_right]; omega

theorem pow_dvd_coefAR (n : ℕ) : (qR R) ^ ((n + 1).choose 2) ∣ coefAR R n :=
  ⟨(-1) ^ n * (invPochR R n) ^ 2, by unfold coefAR; ring⟩

/-- Topology-free formal sum of a sequence `f : ℕ → R⟦q⟧`: `[q^k](formalSum f) = ∑_{n≤k} [q^k](f n)`. -/
noncomputable def formalSum (f : ℕ → PowerSeries R) : PowerSeries R :=
  PowerSeries.mk fun k => ∑ n ∈ Finset.range (k + 1), PowerSeries.coeff k (f n)

@[simp]
theorem coeff_formalSum (f : ℕ → PowerSeries R) (k : ℕ) :
    PowerSeries.coeff k (formalSum f) = ∑ n ∈ Finset.range (k + 1), PowerSeries.coeff k (f n) :=
  PowerSeries.coeff_mk k _

theorem coeff_formalSum_of_lt {f : ℕ → PowerSeries R} (hf : ∀ n, (qR R) ^ n ∣ f n)
    {k N : ℕ} (hk : k < N) :
    PowerSeries.coeff k (formalSum f) = ∑ n ∈ Finset.range N, PowerSeries.coeff k (f n) := by
  rw [coeff_formalSum]
  refine Finset.sum_subset (Finset.range_mono (by omega : k + 1 ≤ N)) fun n _ hn => ?_
  rw [Finset.mem_range] at hn
  exact (PowerSeries.X_pow_dvd_iff.mp (hf n)) k (by omega : k < n)

theorem formalSum_congr {f g : ℕ → PowerSeries R} (h : ∀ n, f n = g n) :
    formalSum f = formalSum g := by
  ext k; simp [h]

theorem formalSum_add (f g : ℕ → PowerSeries R) :
    formalSum (fun n => f n + g n) = formalSum f + formalSum g := by
  ext k; simp [Finset.sum_add_distrib]

theorem formalSum_sub (f g : ℕ → PowerSeries R) :
    formalSum (fun n => f n - g n) = formalSum f - formalSum g := by
  ext k; simp [Finset.sum_sub_distrib]

theorem formalSum_mul_left {f : ℕ → PowerSeries R} (hf : ∀ n, (qR R) ^ n ∣ f n)
    (c : PowerSeries R) :
    formalSum (fun n => c * f n) = c * formalSum f := by
  ext k
  rw [coeff_formalSum, PowerSeries.coeff_mul]
  have hinner : ∀ p ∈ Finset.antidiagonal k,
      PowerSeries.coeff p.1 c * PowerSeries.coeff p.2 (formalSum f) =
        ∑ n ∈ Finset.range (k + 1), PowerSeries.coeff p.1 c * PowerSeries.coeff p.2 (f n) := by
    intro p hp
    rw [Finset.mem_antidiagonal] at hp
    rw [coeff_formalSum_of_lt hf (by omega : p.2 < k + 1), Finset.mul_sum]
  rw [Finset.sum_congr rfl hinner, Finset.sum_comm]
  refine Finset.sum_congr rfl fun n _ => ?_
  rw [PowerSeries.coeff_mul]

/-- Finite telescoping shift for `formalSum`: if `E 0 = 0` and `E (n+1) = -(c · g n)`, then
`formalSum (E + c · g) = 0`. -/
theorem formalSum_shift_zero {E g : ℕ → PowerSeries R} (c : PowerSeries R)
    (hE : ∀ n, (qR R) ^ n ∣ E n) (hg : ∀ n, (qR R) ^ n ∣ g n)
    (h0 : E 0 = 0) (hs : ∀ m, E (m + 1) = -(c * g m)) :
    formalSum (fun n => E n + c * g n) = 0 := by
  have hsum : formalSum E = -(c * formalSum g) := by
    ext k
    rw [coeff_formalSum_of_lt hE (by omega : k < k + 2), Finset.sum_range_succ', h0, map_zero,
      add_zero, map_neg, ← formalSum_mul_left hg c, coeff_formalSum, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun m _ => ?_
    rw [hs m, map_neg]
  rw [formalSum_add, formalSum_mul_left hg c, hsum, neg_add_cancel]

theorem dvd_formalSum {f : ℕ → PowerSeries R} (k : ℕ) (h : ∀ n, (qR R) ^ k ∣ f n) :
    (qR R) ^ k ∣ formalSum f := by
  rw [PowerSeries.X_pow_dvd_iff]
  intro i hi
  rw [coeff_formalSum]
  exact Finset.sum_eq_zero fun n _ => (PowerSeries.X_pow_dvd_iff.mp (h n)) i hi

theorem dvd_formalSum_sub_zero {f : ℕ → PowerSeries R} (k : ℕ)
    (h : ∀ n, (qR R) ^ k ∣ f (n + 1)) :
    (qR R) ^ k ∣ formalSum f - f 0 := by
  rw [PowerSeries.X_pow_dvd_iff]
  intro i hi
  rw [map_sub, coeff_formalSum, Finset.sum_range_succ', add_sub_cancel_right]
  exact Finset.sum_eq_zero fun n _ => (PowerSeries.X_pow_dvd_iff.mp (h n)) i hi

/-- The terms `a_n q^{mn}` of `G⁰_m` in `R⟦q⟧`. -/
noncomputable def t0R (R : Type*) [CommRing R] (m n : ℕ) : PowerSeries R :=
  coefAR R n * (qR R) ^ (m * n)

theorem dvd_t0R (m n : ℕ) : (qR R) ^ n ∣ t0R R m n :=
  (pow_dvd_pow (qR R) (choose_two_ge n)).trans ((pow_dvd_coefAR n).mul_right _)

/-- `H_n = Σ_{j=1}^n (1+q^j)/(1-q^j)` in `R⟦q⟧`. -/
noncomputable def harmR (R : Type*) [CommRing R] (n : ℕ) : PowerSeries R :=
  ∑ j ∈ Finset.range n, (1 + (qR R) ^ (j + 1)) * invOneSubPow R j

/-- The formal Eisenstein series `E₁(q) = 1 - 4 Σ_{n≥1} qⁿ/(1-qⁿ)` in `R⟦q⟧`. -/
noncomputable def E1R (R : Type*) [CommRing R] : PowerSeries R :=
  1 - 4 * formalSum fun n => (qR R) ^ (n + 1) * invOneSubPow R n

/-- `G⁰_m(q) = Σ_n (-1)^n q^{n(n+1)/2+mn}/(q;q)_n²` in `R⟦q⟧` (eq. (51a)). -/
noncomputable def G0R (R : Type*) [CommRing R] (m : ℕ) : PowerSeries R := formalSum (t0R R m)

/-- `G¹_m(q) = Σ_n (-1)^n q^{n(n+1)/2+mn}/(q;q)_n² (2m + E₁(q) + 2 H_n)` in `R⟦q⟧` (eq. (51b)). -/
noncomputable def G1R (R : Type*) [CommRing R] (m : ℕ) : PowerSeries R :=
  formalSum fun n => t0R R m n * (2 * (m : PowerSeries R) + E1R R + 2 * harmR R n)

/-- The harmonic part `L_m = Σ_n a_n q^{mn} · 2H_n` in `R⟦q⟧`. -/
noncomputable def LhR (R : Type*) [CommRing R] (m : ℕ) : PowerSeries R :=
  formalSum fun n => t0R R m n * (2 * harmR R n)

theorem dvd_t1R (m n : ℕ) : (qR R) ^ n ∣ t0R R m n * (2 * harmR R n) :=
  (dvd_t0R m n).mul_right _

theorem G1R_eq (m : ℕ) : G1R R m = (2 * (m : PowerSeries R) + E1R R) * G0R R m + LhR R m := by
  unfold G1R G0R LhR
  rw [← formalSum_mul_left (dvd_t0R m), ← formalSum_add]
  exact formalSum_congr fun n => by ring

theorem t0R_succ_shift (m k : ℕ) :
    t0R R m (k + 1) * (1 - (qR R) ^ (k + 1)) ^ 2 = -((qR R) ^ (m + 1) * t0R R (m + 1) k) := by
  have hexp : (qR R) ^ (k + 1) * (qR R) ^ (m * (k + 1)) =
      (qR R) ^ (m + 1) * (qR R) ^ ((m + 1) * k) := by
    rw [← pow_add, ← pow_add]; congr 1; ring
  unfold t0R
  linear_combination (qR R) ^ (m * (k + 1)) * coefAR_succ (R := R) k - coefAR R k * hexp

theorem t0R_split (m n : ℕ) :
    t0R R (m + 2) n = t0R R m n * (qR R) ^ n * (qR R) ^ n ∧
      t0R R (m + 1) n = t0R R m n * (qR R) ^ n := by
  unfold t0R
  constructor
  · rw [show (m + 2) * n = m * n + n + n by ring, pow_add, pow_add]; ring
  · rw [show (m + 1) * n = m * n + n by ring, pow_add]; ring

/-- **Eq. (49)** for `G⁰` over `[CommRing R]`: `G⁰_{m+2} - (2 - q^{m+1}) G⁰_{m+1} + G⁰_m = 0`. -/
theorem G0R_rec (m : ℕ) :
    G0R R (m + 2) - (2 - (qR R) ^ (m + 1)) * G0R R (m + 1) + G0R R m = 0 := by
  unfold G0R
  rw [← formalSum_mul_left (dvd_t0R (m + 1)), ← formalSum_sub, ← formalSum_add]
  have hB := formalSum_shift_zero ((qR R) ^ (m + 1))
    (E := fun n => t0R R m n * (1 - (qR R) ^ n) ^ 2)
    (fun n => (dvd_t0R m n).mul_right _) (dvd_t0R (m + 1)) (by simp) (t0R_succ_shift m)
  rw [← hB]
  refine formalSum_congr fun n => ?_
  obtain ⟨h2, h1⟩ := t0R_split (R := R) m n
  simp only [h2, h1]; ring

theorem harmR_succ (k : ℕ) :
    harmR R (k + 1) = harmR R k + (1 + (qR R) ^ (k + 1)) * invOneSubPow R k :=
  Finset.sum_range_succ _ _

/-- The recursion satisfied by the harmonic part over `[CommRing R]`. -/
theorem LhR_rec (m : ℕ) :
    LhR R (m + 2) - (2 - (qR R) ^ (m + 1)) * LhR R (m + 1) + LhR R m +
      2 * (G0R R (m + 2) - G0R R m) = 0 := by
  unfold LhR G0R
  rw [← formalSum_mul_left (dvd_t1R (m + 1)), ← formalSum_sub, ← formalSum_add,
    ← formalSum_sub, ← formalSum_mul_left (fun n => dvd_sub (dvd_t0R (m + 2) n) (dvd_t0R m n)),
    ← formalSum_add]
  have hB := formalSum_shift_zero ((qR R) ^ (m + 1))
    (E := fun n => t0R R m n * (1 - (qR R) ^ n) *
      ((1 - (qR R) ^ n) * (2 * harmR R n) - 2 * (1 + (qR R) ^ n)))
    (fun n => ((dvd_t0R m n).mul_right _).mul_right _) (dvd_t1R (m + 1)) (by simp)
    (fun k => by
      have hu : invOneSubPow R k * (1 - (qR R) ^ (k + 1)) = 1 := invOneSubPow_mul k
      have hs := t0R_succ_shift (R := R) m k
      simp only [harmR_succ]
      generalize invOneSubPow R k = B at hu ⊢
      linear_combination (2 * harmR R k) * hs +
        2 * t0R R m (k + 1) * (1 - (qR R) ^ (k + 1)) * (1 + (qR R) ^ (k + 1)) * hu)
  rw [← hB]
  refine formalSum_congr fun n => ?_
  obtain ⟨h2, h1⟩ := t0R_split (R := R) m n
  simp only [h2, h1]; ring

/-- **Eq. (49)** for `G¹` over `[CommRing R]`. -/
theorem G1R_rec (m : ℕ) :
    G1R R (m + 2) - (2 - (qR R) ^ (m + 1)) * G1R R (m + 1) + G1R R m = 0 := by
  rw [G1R_eq, G1R_eq, G1R_eq]
  push_cast
  linear_combination (2 * ((m : PowerSeries R) + 1) + E1R R) * G0R_rec (R := R) m + LhR_rec (R := R) m

/-- The Casoratian `D_m = G⁰_m G¹_{m+1} - G¹_m G⁰_{m+1}` in `R⟦q⟧`. -/
noncomputable def DR (R : Type*) [CommRing R] (m : ℕ) : PowerSeries R :=
  G0R R m * G1R R (m + 1) - G1R R m * G0R R (m + 1)

theorem DR_succ (m : ℕ) : DR R (m + 1) = DR R m := by
  unfold DR
  linear_combination G0R R (m + 1) * G1R_rec (R := R) m - G1R R (m + 1) * G0R_rec (R := R) m

theorem DR_const (m : ℕ) : DR R m = DR R 0 := by
  induction m with
  | zero => rfl
  | succ k ih => rw [DR_succ, ih]

theorem dvd_t0R_succ (m k : ℕ) : (qR R) ^ (m + 1) ∣ t0R R m (k + 1) := by
  have h1 := choose_two_ge (k + 1)
  have h2 : m ≤ m * (k + 1) := Nat.le_mul_of_pos_right m (by omega)
  refine (pow_dvd_pow (qR R) (by omega : m + 1 ≤ (k + 1 + 1).choose 2 + m * (k + 1))).trans ?_
  rw [pow_add]
  exact mul_dvd_mul (pow_dvd_coefAR _) dvd_rfl

theorem G0R_sub_one_dvd (m : ℕ) : (qR R) ^ (m + 1) ∣ G0R R m - 1 := by
  have := dvd_formalSum_sub_zero (f := t0R R m) (m + 1) (dvd_t0R_succ m)
  simpa [G0R, t0R, coefAR_zero] using this

theorem LhR_dvd (m : ℕ) : (qR R) ^ (m + 1) ∣ LhR R m := by
  have := dvd_formalSum_sub_zero (f := fun n => t0R R m n * (2 * harmR R n)) (m + 1)
    (fun n => (dvd_t0R_succ m n).mul_right _)
  simpa [LhR, harmR] using this

theorem DR_sub_two_dvd (m : ℕ) : (qR R) ^ (m + 1) ∣ DR R m - 2 := by
  have hD : DR R m - 2 = 2 * ((G0R R m - 1) + (G0R R (m + 1) - 1) +
      (G0R R m - 1) * (G0R R (m + 1) - 1)) +
      G0R R m * LhR R (m + 1) - LhR R m * G0R R (m + 1) := by
    unfold DR; rw [G1R_eq, G1R_eq]; push_cast; ring
  have e := G0R_sub_one_dvd (R := R) m
  have e' := (pow_dvd_pow (qR R) (Nat.le_succ (m + 1))).trans (G0R_sub_one_dvd (R := R) (m + 1))
  have l := LhR_dvd (R := R) m
  have l' := (pow_dvd_pow (qR R) (Nat.le_succ (m + 1))).trans (LhR_dvd (R := R) (m + 1))
  rw [hD]
  exact dvd_sub (dvd_add ((dvd_add (dvd_add e e') (e.mul_right _)).mul_left _) (l'.mul_left _))
    (l.mul_right _)

/-- **Eq. (52) over `[CommRing R]`.** The Casoratian is identically `2` in `R⟦q⟧`. -/
theorem DR_eq_two (m : ℕ) : DR R m = 2 := by
  rw [DR_const, ← sub_eq_zero]
  ext i
  rw [map_zero]
  exact PowerSeries.X_pow_dvd_iff.mp ((DR_const (R := R) i ▸ DR_sub_two_dvd (R := R) i)) i
    (Nat.lt_succ_self i)

/-- The Wronskian `W_m(q)` in `M₂(R⟦q⟧)` (eq. (50)). -/
noncomputable def WR (R : Type*) [CommRing R] (m : ℕ) : Matrix (Fin 2) (Fin 2) (PowerSeries R) :=
  !![G0R R m, G1R R m; G0R R (m + 1), G1R R (m + 1)]

/-- The symplectic form `J = [[0,1],[-1,0]]`. -/
def J {A : Type*} [Ring A] : Matrix (Fin 2) (Fin 2) A := !![0, 1; -1, 0]

/-- **Garoufalidis–Gu–Mariño, Theorem 9, eq. (52) over `[CommRing R]`:** `det W_m(q) = 2`. -/
theorem det_WR (m : ℕ) : (WR R m).det = 2 := by
  rw [WR, Matrix.det_fin_two_of]; exact DR_eq_two m

/-- **Garoufalidis–Gu–Mariño, Theorem 9, eq. (54) over `[CommRing R]`:** `W_m J W_mᵀ = 2 J`. -/
theorem WR_J_WR_transpose (m : ℕ) : WR R m * J * (WR R m).transpose = 2 • J := by
  have hD := DR_eq_two (R := R) m
  unfold DR at hD
  refine Matrix.ext fun i j => ?_
  fin_cases i <;> fin_cases j <;>
    simp [WR, J, Matrix.mul_apply, Fin.sum_univ_two] <;>
    first | ring1 | linear_combination hD | linear_combination -hD

end CommRingFormal

/-! ### Specialisation to `S = ℤ⟦q⟧` (preserving original signatures) -/

/-- The `q`-series ring `ℤ⟦q⟧`. -/
abbrev S := PowerSeries ℤ

/-- The variable `q ∈ ℤ⟦q⟧`. -/
noncomputable abbrev q : S := qR ℤ

/-- `(q;q)_n = ∏_{i<n} (1 - q^{i+1})`. -/
noncomputable abbrev poch (n : ℕ) : S := pochR ℤ n

/-- `a_n = (-1)^n q^{n(n+1)/2} / (q;q)_n²`. -/
noncomputable abbrev coefA (n : ℕ) : S := coefAR ℤ n

theorem coefA_zero : coefA 0 = 1 := coefAR_zero
theorem coefA_succ (n : ℕ) :
    coefA (n + 1) * (1 - q ^ (n + 1)) ^ 2 = -(q ^ (n + 1) * coefA n) := coefAR_succ n

/-- The terms `a_n q^{mn}` of `G⁰_m`. -/
noncomputable abbrev t0 (m n : ℕ) : S := t0R ℤ m n

/-- `H_n = Σ_{j=1}^n (1+q^j)/(1-q^j)`. -/
noncomputable abbrev harm (n : ℕ) : S := harmR ℤ n

/-- The Eisenstein series `E₁(q) = 1 - 4 Σ_{n≥1} qⁿ/(1-qⁿ)`. -/
noncomputable abbrev E1 : S := E1R ℤ

/-- `G⁰_m(q)` in `ℤ⟦q⟧` (eq. (51a)). -/
noncomputable abbrev G0 (m : ℕ) : S := G0R ℤ m

/-- `G¹_m(q)` in `ℤ⟦q⟧` (eq. (51b)). -/
noncomputable abbrev G1 (m : ℕ) : S := G1R ℤ m

/-- The harmonic part `L_m` in `ℤ⟦q⟧`. -/
noncomputable abbrev Lh (m : ℕ) : S := LhR ℤ m

theorem G0_rec (m : ℕ) : G0 (m + 2) - (2 - q ^ (m + 1)) * G0 (m + 1) + G0 m = 0 := G0R_rec m
theorem Lh_rec (m : ℕ) :
    Lh (m + 2) - (2 - q ^ (m + 1)) * Lh (m + 1) + Lh m + 2 * (G0 (m + 2) - G0 m) = 0 :=
  LhR_rec m
theorem G1_rec (m : ℕ) : G1 (m + 2) - (2 - q ^ (m + 1)) * G1 (m + 1) + G1 m = 0 := G1R_rec m

/-- The Casoratian `D_m` in `ℤ⟦q⟧`. -/
noncomputable abbrev D (m : ℕ) : S := DR ℤ m

theorem D_eq_two (m : ℕ) : D m = 2 := DR_eq_two m

/-- The Wronskian `W_m(q)` in `M₂(ℤ⟦q⟧)` (eq. (50)). -/
noncomputable abbrev W (m : ℕ) : Matrix (Fin 2) (Fin 2) S := WR ℤ m

/-- **Garoufalidis–Gu–Mariño, Theorem 9, eq. (52):** `det W_m(q) = 2`.
Cited result: arxiv-2012.00062v3#theorem:9 (part; missing:
the symmetry in eq. 53, and negative indices) -/
theorem det_W (m : ℕ) : (W m).det = 2 := det_WR m

/-- **Garoufalidis–Gu–Mariño, Theorem 9, eq. (54)**, cleared of `1/2`: `W_m J W_mᵀ = 2 J`.
Cited result: arxiv-2012.00062v3#theorem:9 (part; missing:
the symmetry in eq. 53, and negative indices) -/
theorem W_J_W_transpose (m : ℕ) : W m * J * (W m).transpose = 2 • J := WR_J_WR_transpose m

/-- The transfer matrix of (49), with polynomial entries: `W_{m+1} = T_m W_m`. -/
noncomputable def T (m : ℕ) : Matrix (Fin 2) (Fin 2) (Polynomial ℤ) :=
  !![0, 1; -1, 2 - Polynomial.X ^ (m + 1)]

/-- The coercion `ℤ[q] → ℤ⟦q⟧`. -/
abbrev φ : Polynomial ℤ →+* S := Polynomial.coeToPowerSeries.ringHom

theorem det_T (m : ℕ) : (T m).det = 1 := by
  rw [T, Matrix.det_fin_two_of]; ring

theorem W_succ (m : ℕ) : W (m + 1) = (T m).map φ * W m := by
  have h : G0 (m + 1 + 1) - (2 - q ^ (m + 1)) * G0 (m + 1) + G0 m = 0 := G0_rec m
  have h' : G1 (m + 1 + 1) - (2 - q ^ (m + 1)) * G1 (m + 1) + G1 m = 0 := G1_rec m
  have h2 : ((2 : Polynomial ℤ) : S) = 2 := map_ofNat φ 2
  refine Matrix.ext fun i j => ?_
  fin_cases i <;> fin_cases j <;>
    simp [W, WR, T, Matrix.mul_apply, Fin.sum_univ_two, h2] <;>
    first | rfl | linear_combination h | linear_combination h'

/-- The product `T_{l+d-1} ⋯ T_l`. -/
noncomputable def Q (l : ℕ) : ℕ → Matrix (Fin 2) (Fin 2) (Polynomial ℤ)
  | 0 => 1
  | d + 1 => T (l + d) * Q l d

theorem det_Q (l d : ℕ) : (Q l d).det = 1 := by
  induction d with
  | zero => simp [Q]
  | succ d ih => rw [Q, Matrix.det_mul, det_T, ih, one_mul]

theorem W_add (l d : ℕ) : W (l + d) = (Q l d).map φ * W l := by
  induction d with
  | zero => simp [Q]
  | succ d ih =>
    rw [← add_assoc, W_succ, ih, Q, Matrix.map_mul, Matrix.mul_assoc]

/-- **Garoufalidis–Gu–Mariño, Theorem 9, eq. (55)**, for `m, ℓ ≥ 0`: `W_m J W_ℓᵀ = 2 P` for a
polynomial matrix `P ∈ SL(2, ℤ[q])`.
Cited result: arxiv-2012.00062v3#theorem:9 (part; missing:
the symmetry in eq. 53, and negative indices) -/
theorem W_J_W_transpose_SL (m l : ℕ) :
    ∃ P : Matrix (Fin 2) (Fin 2) (Polynomial ℤ),
      P.det = 1 ∧ W m * J * (W l).transpose = 2 • P.map φ := by
  rcases le_total l m with h | h
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
    refine ⟨Q l d * J, by rw [Matrix.det_mul, det_Q, J, Matrix.det_fin_two_of]; ring, ?_⟩
    rw [W_add, Matrix.mul_assoc, Matrix.mul_assoc, ← Matrix.mul_assoc (W l),
      W_J_W_transpose, Matrix.mul_smul, Matrix.map_mul]
    congr 2
    refine Matrix.ext fun i j => ?_; fin_cases i <;> fin_cases j <;> simp [J]
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
    refine ⟨J * (Q m d).transpose, by
      rw [Matrix.det_mul, Matrix.det_transpose, det_Q, J, Matrix.det_fin_two_of]; ring, ?_⟩
    rw [W_add, Matrix.transpose_mul, ← Matrix.mul_assoc, W_J_W_transpose, Matrix.smul_mul,
      Matrix.map_mul, Matrix.transpose_map]
    congr 2
    refine Matrix.ext fun i j => ?_; fin_cases i <;> fin_cases j <;> simp [J]

end QCalculus.GGMFigureEight
