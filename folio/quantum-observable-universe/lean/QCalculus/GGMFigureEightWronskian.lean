import Mathlib.RingTheory.PowerSeries.PiTopology
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Topology.Instances.ENat
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Topology.Algebra.InfiniteSum.NatInt

/-!
# Garoufalidis–Gu–Mariño, Theorem 9: the Wronskian `W_m(q)` of the `4₁` knot

Garoufalidis–Gu–Mariño, *Peacock patterns and resurgence in complex Chern–Simons theory*,
§3.1, Theorem 9, eqs. (49)–(55), pp. 14–15. For `|q| < 1` put

  `G⁰_m = Σ_n (-1)ⁿ q^{n(n+1)/2+mn}/(q;q)_n²`,
  `G¹_m = Σ_n (-1)ⁿ q^{n(n+1)/2+mn}/(q;q)_n² (2m + E₁(q) + 2 Σ_{j≤n} (1+q^j)/(1-q^j))`,

and `W_m = [[G⁰_m, G¹_m], [G⁰_{m+1}, G¹_{m+1}]]`. Theorem 9 states that the columns of `W_m`
solve `y_{m+1} - (2 - q^m) y_m + y_{m-1} = 0` (49), that `det W_m = 2` (52), that
`½ W_m J W_mᵀ = J` (54), and that `½ W_m J W_ℓᵀ ∈ SL(2, ℤ[q^{±1}])` (55).

## How it is formalised

The series live in `ℤ[[q]]` with the coefficientwise (`Pi`) topology, so `|q| < 1` is the
formal setting and no analytic input is used. Every term `a_n q^{mn}` is divisible by `qⁿ`,
which gives summability (`summable_of_dvd`).

* (49) for `G⁰`, `G¹` and `m ≥ 0`: `G0_rec`, `G1_rec`, proved by a termwise shift using
  `a_{n+1}(1-q^{n+1})² = -q^{n+1} a_n` (`coefA_succ`).
* (52): `det_W`. The Casoratian `D_m` is constant by (49), and `D_m ≡ 2 mod q^{m+1}` because
  `G⁰_m ≡ 1` and the harmonic part `≡ 0` modulo `q^{m+1}`. So `D_m - 2` has every coefficient
  zero.
* (54): `W_J_W_transpose`, with the `½` cleared.
* (55): `W_J_W_transpose_SL`, with the `½` cleared, via the polynomial transfer matrix
  `T_m = [[0,1],[-1,2-q^{m+1}]]`, `W_{m+1} = T_m W_m`.

**Scope.** `m, ℓ ∈ ℕ`. Negative `m` and the region `|q| > 1` need Laurent series in `q`, and
are not modelled. The symmetry (53), `W_m(q⁻¹) = W_{-m}(q) diag(1,-1)`, is not formalised: it
lives entirely in that region.

-- Ref: [garoufalidis-gu-marino2023peacock] Theorem 9, eqs. (49)–(55), §3.1, pp. 14–15
-/

namespace QCalculus.GGMFigureEight

open PowerSeries Filter
open scoped PowerSeries.WithPiTopology Topology

/-- The `q`-series ring `ℤ[[q]]`. -/
abbrev S := PowerSeries ℤ

/-- The variable `q`. -/
noncomputable abbrev q : S := PowerSeries.X

/-- `(q;q)_n = ∏_{i<n} (1 - q^{i+1})`. -/
noncomputable def poch (n : ℕ) : S := ∏ i ∈ Finset.range n, (1 - q ^ (i + 1))

theorem isUnit_one_sub (j : ℕ) : IsUnit (1 - q ^ (j + 1)) := by
  rw [PowerSeries.isUnit_iff_constantCoeff]; simp

theorem isUnit_poch (n : ℕ) : IsUnit (poch n) := by
  rw [PowerSeries.isUnit_iff_constantCoeff, poch, map_prod]; simp

/-- `a_n = (-1)^n q^{n(n+1)/2} / (q;q)_n²`. -/
noncomputable def coefA (n : ℕ) : S :=
  (-1) ^ n * q ^ ((n + 1).choose 2) * Ring.inverse (poch n) ^ 2

theorem coefA_zero : coefA 0 = 1 := by simp [coefA, poch]

theorem coefA_succ (n : ℕ) :
    coefA (n + 1) * (1 - q ^ (n + 1)) ^ 2 = -(q ^ (n + 1) * coefA n) := by
  have hp : poch (n + 1) = poch n * (1 - q ^ (n + 1)) := Finset.prod_range_succ _ _
  have hc : (n + 2).choose 2 = (n + 1).choose 2 + (n + 1) := by
    rw [Nat.choose_succ_succ', Nat.choose_one_right]; ring
  have hu : Ring.inverse (1 - q ^ (n + 1)) * (1 - q ^ (n + 1)) = 1 :=
    Ring.inverse_mul_cancel _ (isUnit_one_sub n)
  rw [coefA, coefA, hp, hc, Ring.mul_inverse_rev, pow_add q]
  generalize Ring.inverse (1 - q ^ (n + 1)) = B at hu ⊢
  generalize (1 - q ^ (n + 1)) = u at hu ⊢
  linear_combination
    (-(-1) ^ n * q ^ ((n + 1).choose 2) * q ^ (n + 1) * Ring.inverse (poch n) ^ 2 *
      (B * u + 1)) * hu

theorem choose_two_ge (n : ℕ) : n ≤ (n + 1).choose 2 := by
  induction n with
  | zero => simp
  | succ k ih => rw [Nat.choose_succ_succ', Nat.choose_one_right]; omega

theorem pow_dvd_coefA (n : ℕ) : q ^ ((n + 1).choose 2) ∣ coefA n :=
  ⟨(-1) ^ n * Ring.inverse (poch n) ^ 2, by unfold coefA; ring⟩

/-- A family whose `n`-th term is divisible by `q^n` is summable. -/
theorem summable_of_dvd {f : ℕ → S} (h : ∀ n, q ^ n ∣ f n) : Summable f := by
  apply PowerSeries.WithPiTopology.summable_of_tendsto_order_atTop_nhds_top
  rw [ENat.tendsto_nhds_top_iff_natCast_lt]
  intro N
  filter_upwards [eventually_ge_atTop (N + 1)] with n hn
  exact (ENat.coe_lt_coe.mpr (by omega : N < n)).trans_le
    (PowerSeries.nat_le_order _ _ (fun i hi => (PowerSeries.X_pow_dvd_iff.mp (h n)) i hi))

/-- If every term is divisible by `q^k`, so is the sum. -/
theorem dvd_tsum {f : ℕ → S} (hf : Summable f) (k : ℕ) (h : ∀ n, q ^ k ∣ f n) :
    q ^ k ∣ ∑' n, f n := by
  rw [PowerSeries.X_pow_dvd_iff]
  intro i hi
  have := ((PowerSeries.WithPiTopology.hasSum_iff_hasSum_coeff ℤ).mp hf.hasSum) i
  rw [← this.tsum_eq]
  simp [fun n => (PowerSeries.X_pow_dvd_iff.mp (h n)) i hi]

/-- The terms `a_n q^{mn}` of `G⁰_m`. -/
noncomputable def t0 (m n : ℕ) : S := coefA n * q ^ (m * n)

theorem dvd_t0 (m n : ℕ) : q ^ n ∣ t0 m n :=
  (pow_dvd_pow q (choose_two_ge n)).trans ((pow_dvd_coefA n).mul_right _)

theorem summable_t0 (m : ℕ) : Summable (t0 m) := summable_of_dvd (dvd_t0 m)

/-- `H_n = Σ_{j=1}^n (1+q^j)/(1-q^j)`. -/
noncomputable def harm (n : ℕ) : S :=
  ∑ j ∈ Finset.range n, (1 + q ^ (j + 1)) * Ring.inverse (1 - q ^ (j + 1))

/-- The Eisenstein series `E₁(q) = 1 - 4 Σ_{n≥1} qⁿ/(1-qⁿ)`. -/
noncomputable def E1 : S := 1 - 4 * ∑' n : ℕ, q ^ (n + 1) * Ring.inverse (1 - q ^ (n + 1))

/-- `G⁰_m(q) = Σ_n (-1)^n q^{n(n+1)/2+mn}/(q;q)_n²` (eq. (51a)). -/
noncomputable def G0 (m : ℕ) : S := ∑' n, t0 m n

/-- `G¹_m(q) = Σ_n (-1)^n q^{n(n+1)/2+mn}/(q;q)_n² (2m + E₁(q) + 2 H_n)` (eq. (51b)). -/
noncomputable def G1 (m : ℕ) : S := ∑' n, t0 m n * (2 * m + E1 + 2 * harm n)

/-- The harmonic part `L_m = Σ_n a_n q^{mn} · 2H_n`. -/
noncomputable def Lh (m : ℕ) : S := ∑' n, t0 m n * (2 * harm n)

theorem summable_t1 (m : ℕ) : Summable (fun n => t0 m n * (2 * harm n)) :=
  summable_of_dvd (fun n => (dvd_t0 m n).mul_right _)

theorem G1_eq (m : ℕ) : G1 m = (2 * m + E1) * G0 m + Lh m := by
  unfold G1 G0 Lh
  rw [← (summable_t0 m).tsum_mul_left, ← (summable_t0 m |>.mul_left (2 * (m : S) + E1)).tsum_add
    (summable_t1 m)]
  exact tsum_congr fun n => by ring


/-! ### The three-term recursion (49) -/

/-- A telescoping lemma: if `E 0 = 0` and `E (k+1) = -(c · g k)`, then `Σ (E n + c · g n) = 0`. -/
theorem hasSum_shift {E g : ℕ → S} (c : S) (hE : Summable E) (h0 : E 0 = 0)
    (hs : ∀ k, E (k + 1) = -(c * g k)) (hg : Summable g) :
    HasSum (fun n => E n + c * g n) 0 := by
  have hsum : ∑' n, E n = -(c * ∑' n, g n) := by
    rw [hE.tsum_eq_zero_add, h0, zero_add]
    simp_rw [hs]
    rw [tsum_neg, hg.tsum_mul_left]
  have := hE.hasSum.add (hg.hasSum.mul_left c)
  rwa [hsum, neg_add_cancel] at this

theorem t0_succ_shift (m k : ℕ) :
    t0 m (k + 1) * (1 - q ^ (k + 1)) ^ 2 = -(q ^ (m + 1) * t0 (m + 1) k) := by
  have hexp : q ^ (k + 1) * q ^ (m * (k + 1)) = q ^ (m + 1) * q ^ ((m + 1) * k) := by
    rw [← pow_add, ← pow_add]; congr 1; ring
  unfold t0
  linear_combination q ^ (m * (k + 1)) * coefA_succ k - coefA k * hexp

theorem t0_split (m n : ℕ) :
    t0 (m + 2) n = t0 m n * q ^ n * q ^ n ∧ t0 (m + 1) n = t0 m n * q ^ n := by
  unfold t0
  constructor
  · rw [show (m + 2) * n = m * n + n + n by ring, pow_add, pow_add]; ring
  · rw [show (m + 1) * n = m * n + n by ring, pow_add]; ring

/-- **Eq. (49)** for `G⁰`: `G⁰_{m+2} - (2 - q^{m+1}) G⁰_{m+1} + G⁰_m = 0`. -/
theorem G0_rec (m : ℕ) : G0 (m + 2) - (2 - q ^ (m + 1)) * G0 (m + 1) + G0 m = 0 := by
  have hA := (((summable_t0 (m + 2)).hasSum.sub
    ((summable_t0 (m + 1)).hasSum.mul_left (2 - q ^ (m + 1)))).add (summable_t0 m).hasSum)
  have hB := hasSum_shift (q ^ (m + 1)) (E := fun n => t0 m n * (1 - q ^ n) ^ 2)
    (summable_of_dvd fun n => (dvd_t0 m n).mul_right _) (by simp) (t0_succ_shift m)
    (summable_t0 (m + 1))
  refine hA.unique (hB.congr_fun fun n => ?_)
  obtain ⟨h2, h1⟩ := t0_split m n
  simp only [h2, h1]; ring

theorem harm_succ (k : ℕ) :
    harm (k + 1) = harm k + (1 + q ^ (k + 1)) * Ring.inverse (1 - q ^ (k + 1)) :=
  Finset.sum_range_succ _ _

/-- The recursion satisfied by the harmonic part:
`L_{m+2} - (2 - q^{m+1}) L_{m+1} + L_m = -2 (G⁰_{m+2} - G⁰_m)`. -/
theorem Lh_rec (m : ℕ) :
    Lh (m + 2) - (2 - q ^ (m + 1)) * Lh (m + 1) + Lh m + 2 * (G0 (m + 2) - G0 m) = 0 := by
  have hA := ((((summable_t1 (m + 2)).hasSum.sub
    ((summable_t1 (m + 1)).hasSum.mul_left (2 - q ^ (m + 1)))).add (summable_t1 m).hasSum).add
    ((((summable_t0 (m + 2)).hasSum.sub (summable_t0 m).hasSum)).mul_left 2))
  have hB := hasSum_shift (q ^ (m + 1))
    (E := fun n => t0 m n * (1 - q ^ n) * ((1 - q ^ n) * (2 * harm n) - 2 * (1 + q ^ n)))
    (summable_of_dvd fun n => ((dvd_t0 m n).mul_right _).mul_right _) (by simp)
    (fun k => by
      have hu : Ring.inverse (1 - q ^ (k + 1)) * (1 - q ^ (k + 1)) = 1 :=
        Ring.inverse_mul_cancel _ (isUnit_one_sub k)
      have hs := t0_succ_shift m k
      simp only [harm_succ]
      generalize Ring.inverse (1 - q ^ (k + 1)) = B at hu ⊢
      linear_combination (2 * harm k) * hs +
        2 * t0 m (k + 1) * (1 - q ^ (k + 1)) * (1 + q ^ (k + 1)) * hu)
    (summable_t1 (m + 1))
  refine hA.unique (hB.congr_fun fun n => ?_)
  obtain ⟨h2, h1⟩ := t0_split m n
  simp only [h2, h1]; ring

/-- **Eq. (49)** for `G¹`. -/
theorem G1_rec (m : ℕ) : G1 (m + 2) - (2 - q ^ (m + 1)) * G1 (m + 1) + G1 m = 0 := by
  rw [G1_eq, G1_eq, G1_eq]
  push_cast
  linear_combination (2 * ((m : S) + 1) + E1) * G0_rec m + Lh_rec m

/-! ### The determinant (52) -/

/-- The Casoratian `D_m = G⁰_m G¹_{m+1} - G¹_m G⁰_{m+1}`. -/
noncomputable def D (m : ℕ) : S := G0 m * G1 (m + 1) - G1 m * G0 (m + 1)

theorem D_succ (m : ℕ) : D (m + 1) = D m := by
  unfold D
  linear_combination G0 (m + 1) * G1_rec m - G1 (m + 1) * G0_rec m

theorem D_const (m : ℕ) : D m = D 0 := by
  induction m with
  | zero => rfl
  | succ k ih => rw [D_succ, ih]

theorem dvd_tsum_sub_zero {f : ℕ → S} (hf : Summable f) (k : ℕ) (h : ∀ n, q ^ k ∣ f (n + 1)) :
    q ^ k ∣ ∑' n, f n - f 0 := by
  rw [hf.tsum_eq_zero_add, add_sub_cancel_left]
  exact dvd_tsum ((summable_nat_add_iff 1).mpr hf) k h

theorem dvd_t0_succ (m k : ℕ) : q ^ (m + 1) ∣ t0 m (k + 1) := by
  have h1 := choose_two_ge (k + 1)
  have h2 : m ≤ m * (k + 1) := Nat.le_mul_of_pos_right m (by omega)
  refine (pow_dvd_pow q (by omega : m + 1 ≤ (k + 1 + 1).choose 2 + m * (k + 1))).trans ?_
  rw [pow_add]
  exact mul_dvd_mul (pow_dvd_coefA _) dvd_rfl

theorem G0_sub_one_dvd (m : ℕ) : q ^ (m + 1) ∣ G0 m - 1 := by
  have := dvd_tsum_sub_zero (summable_t0 m) (m + 1) (dvd_t0_succ m)
  simpa [t0, coefA_zero] using this

theorem Lh_dvd (m : ℕ) : q ^ (m + 1) ∣ Lh m := by
  have := dvd_tsum_sub_zero (summable_t1 m) (m + 1) (fun n => (dvd_t0_succ m n).mul_right _)
  simpa [harm] using this

theorem D_sub_two_dvd (m : ℕ) : q ^ (m + 1) ∣ D m - 2 := by
  have hD : D m - 2 = 2 * ((G0 m - 1) + (G0 (m + 1) - 1) + (G0 m - 1) * (G0 (m + 1) - 1)) +
      G0 m * Lh (m + 1) - Lh m * G0 (m + 1) := by
    unfold D; rw [G1_eq, G1_eq]; push_cast; ring
  have e := G0_sub_one_dvd m
  have e' := (pow_dvd_pow q (Nat.le_succ (m + 1))).trans (G0_sub_one_dvd (m + 1))
  have l := Lh_dvd m
  have l' := (pow_dvd_pow q (Nat.le_succ (m + 1))).trans (Lh_dvd (m + 1))
  rw [hD]
  exact dvd_sub (dvd_add ((dvd_add (dvd_add e e') (e.mul_right _)).mul_left _) (l'.mul_left _))
    (l.mul_right _)

/-- **Eq. (52).** The Casoratian is identically `2`. -/
theorem D_eq_two (m : ℕ) : D m = 2 := by
  rw [D_const]
  rw [← sub_eq_zero]
  ext i
  rw [map_zero]
  exact PowerSeries.X_pow_dvd_iff.mp ((D_const i ▸ D_sub_two_dvd i)) i (Nat.lt_succ_self i)

/-! ### The Wronskian and (52), (54), (55) -/

/-- The Wronskian `W_m(q)` (eq. (50)). -/
noncomputable def W (m : ℕ) : Matrix (Fin 2) (Fin 2) S :=
  !![G0 m, G1 m; G0 (m + 1), G1 (m + 1)]

/-- The symplectic form `J = [[0,1],[-1,0]]`. -/
def J {R : Type*} [Ring R] : Matrix (Fin 2) (Fin 2) R := !![0, 1; -1, 0]

/-- **Garoufalidis–Gu–Mariño, Theorem 9, eq. (52):** `det W_m(q) = 2`.
Cited result: arxiv-2012.00062v3#theorem:9 -/
theorem det_W (m : ℕ) : (W m).det = 2 := by
  rw [W, Matrix.det_fin_two_of]; exact D_eq_two m

/-- **Garoufalidis–Gu–Mariño, Theorem 9, eq. (54)**, cleared of the `1/2`:
`W_m J W_mᵀ = 2 J`.
Cited result: arxiv-2012.00062v3#theorem:9 -/
theorem W_J_W_transpose (m : ℕ) : W m * J * (W m).transpose = 2 • J := by
  have hD := D_eq_two m
  unfold D at hD
  refine Matrix.ext fun i j => ?_
  fin_cases i <;> fin_cases j <;>
    simp [W, J, Matrix.mul_apply, Fin.sum_univ_two] <;>
    first | ring1 | linear_combination hD | linear_combination -hD

/-- The transfer matrix of (49), with polynomial entries: `W_{m+1} = T_m W_m`. -/
noncomputable def T (m : ℕ) : Matrix (Fin 2) (Fin 2) (Polynomial ℤ) :=
  !![0, 1; -1, 2 - Polynomial.X ^ (m + 1)]

/-- The coercion `ℤ[q] → ℤ[[q]]`. -/
noncomputable abbrev φ : Polynomial ℤ →+* S := Polynomial.coeToPowerSeries.ringHom

theorem det_T (m : ℕ) : (T m).det = 1 := by
  rw [T, Matrix.det_fin_two_of]; ring

theorem W_succ (m : ℕ) : W (m + 1) = (T m).map φ * W m := by
  have h : G0 (m + 1 + 1) - (2 - q ^ (m + 1)) * G0 (m + 1) + G0 m = 0 := G0_rec m
  have h' : G1 (m + 1 + 1) - (2 - q ^ (m + 1)) * G1 (m + 1) + G1 m = 0 := G1_rec m
  have h2 : ((2 : Polynomial ℤ) : S) = 2 := map_ofNat φ 2
  refine Matrix.ext fun i j => ?_
  fin_cases i <;> fin_cases j <;>
    simp [W, T, Matrix.mul_apply, Fin.sum_univ_two, h2] <;>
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

/-- **Garoufalidis–Gu–Mariño, Theorem 9, eq. (55)**, for `m, ℓ ≥ 0`: `½ W_m J W_ℓᵀ` is a matrix
in `SL(2, ℤ[q])`. Stated cleared of the `½`: `W_m J W_ℓᵀ = 2 P` for a polynomial matrix
`P` of determinant `1`. (Polynomial entries are a sharpening of the source's `ℤ[q^{±1}]` in
this range.)
Cited result: arxiv-2012.00062v3#theorem:9 -/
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
