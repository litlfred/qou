import QOU.Transcendental.QCalculus.FigureEightResurgence.NormDiagonalLe
import QOU.Transcendental.QCalculus.FigureEightResurgence.NormLogSeriesLe

/-!
# The series at `x = q^{n+1}` for real `q`

One step of the chain in `FigureEightResurgence.lean`.

On the unit circle `|(qx; q)_∞| = |(q x̄; q)_∞|` for real `q`, so `(qx; q)_∞ / (q^{n+1} x̄; q)_∞` is at most
`2ⁿ` there. Its constant term is `A(q^{n+1})`.

Archimedean step: T3 real_series_le
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- The two series at `x = q^{n+1}`, for real `0 < q < 1`. -/
theorem real_series_le {q : ℝ} (h0 : 0 < q) (h1 : q < 1) (n : ℕ) :
    ‖gA q ((q : ℂ) ^ (n + 1))‖ ≤ 2 ^ n ∧
      ‖∑' k : ℕ, (k : ℂ) * (gCoef q k * ((q : ℂ) ^ (n + 1)) ^ k)‖ ≤ 2 ^ n / (1 - q) ^ 2 := by
  have nq : ‖(q : ℂ)‖ = q := by rw [norm_real, Real.norm_of_nonneg h0.le]
  have hq : ‖(q : ℂ)‖ < 1 := by rwa [nq]
  have hp : ∀ m, qPochFin (q : ℂ) q m = QOU.Core.QGammaTower.qPoch (q : ℂ) m := fun m =>
    Finset.prod_congr rfl fun i _ => by rw [pow_succ']
  let U : ℂ → ℂ := fun x => ∑' k, eul q k * x ^ k
  let R : ℂ → ℂ := fun y => ∑' m : ℕ, y ^ m / qPochFin (q : ℂ) q m
  have hU : ∀ x, U x = MathlibExt.QEulerSeries.pochInf (q : ℂ) (q * x) := fun x => by
    rw [MathlibExt.QEulerSeries.pochInf_eq_tsum_eulerTerm hq]
    refine tsum_congr fun m => ?_
    have h1 : m * (m + 1) / 2 = QOU.Core.QRothe.tri m + m := by
      rw [← QOU.Core.QRothe.tri_succ, QOU.Core.QRothe.tri, Finset.sum_range_id, Nat.add_sub_cancel, mul_comm]
    unfold eul MathlibExt.QEulerSeries.eulerTerm
    rw [Ring.inverse_eq_inv', h1, pow_add, ← hp, mul_pow, div_eq_mul_inv]
    ring
  have hR : ∀ y : ℂ, ‖y‖ < 1 → R y = (MathlibExt.QEulerSeries.pochInf (q : ℂ) y)⁻¹ := fun y hy => by
    rw [MathlibExt.QEulerSeries.inv_pochInf hq hy]
    exact tsum_congr fun m => by
      rw [MathlibExt.QEulerSeries.recTerm, Ring.inverse_eq_inv', ← hp, div_eq_mul_inv]
  have cU : ∀ x, (starRingEnd ℂ) (U x) = U ((starRingEnd ℂ) x) := fun x => by
    simp only [U]
    rw [conj_tsum]
    refine tsum_congr fun k => ?_
    have : (starRingEnd ℂ) (eul q k) = eul q k := by
      unfold eul qPochFin
      simp [map_div₀, map_mul, map_pow, map_prod, map_sub]
    rw [map_mul, this, map_pow]
  -- the product on the unit circle
  have pr : ∀ x : ℂ, ‖x‖ = 1 → ∀ n : ℕ, ‖U x * R ((q : ℂ) ^ (n + 1) * (starRingEnd ℂ) x)‖ ≤ 2 ^ n := by
    intro x hx n
    have nx : ‖(starRingEnd ℂ) x‖ = 1 := by rw [Complex.norm_conj, hx]
    have small : ∀ n : ℕ, ‖(q : ℂ) ^ (n + 1) * (starRingEnd ℂ) x‖ ≤ q := fun n => by
      rw [norm_mul, nx, mul_one, norm_pow, nq]
      exact pow_le_of_le_one h0.le h1.le (Nat.succ_ne_zero n)
    induction n with
    | zero =>
      have e : ‖U x‖ = ‖U ((starRingEnd ℂ) x)‖ := by rw [← cU, Complex.norm_conj]
      have s := (small 0).trans_lt h1
      rw [zero_add, pow_one] at s ⊢
      have ne := MathlibExt.QEulerSeries.pochInf_ne_zero hq s
      rw [hR _ s, norm_mul, e, hU, norm_inv, mul_inv_cancel₀ (norm_ne_zero_iff.2 ne), pow_zero]
    | succ n ih =>
      have s := (small n).trans_lt h1
      have s' := (small (n + 1)).trans_lt h1
      set z := (q : ℂ) ^ (n + 1) * (starRingEnd ℂ) x with hz
      have ez : (q : ℂ) ^ (n + 1 + 1) * (starRingEnd ℂ) x = z * q := by rw [hz]; ring
      have e : R (z * q) = (1 - z) * R z := by
        have a := MathlibExt.QEulerSeries.pochInf_shift hq z
        have n1 := MathlibExt.QEulerSeries.pochInf_ne_zero hq s
        rw [hR _ s, hR _ (ez ▸ s'), a]
        rw [a] at n1
        have n2 := left_ne_zero_of_mul n1
        have n3 := right_ne_zero_of_mul n1
        field_simp
      rw [ez, e, show U x * ((1 - z) * R z) = (1 - z) * (U x * R z) by ring, norm_mul, pow_succ']
      have : ‖1 - z‖ ≤ 2 := (norm_sub_le _ _).trans (by rw [norm_one]; linarith)
      gcongr
  have su : Summable fun k => ‖eul q k‖ := (summable_eul hq).of_nonneg_of_le (fun k => norm_nonneg _)
    fun k => by nlinarith [norm_nonneg (eul q k), (Nat.cast_nonneg k : (0 : ℝ) ≤ k)]
  obtain ⟨K, hK1, hK⟩ := QOU.QCalculus.GaroufalidisWheelerConnection.exists_inv_bound hq
  have hc : ∀ m, ‖(qPochFin (q : ℂ) q m)⁻¹‖ ≤ K := fun m => by rw [hp]; exact hK m
  have qn : ∀ m : ℕ, ‖((q : ℂ) ^ (n + 1)) ^ m‖ ≤ q ^ m := fun m => by
    rw [norm_pow, norm_pow, nq]
    exact pow_le_pow_left₀ (by positivity) (pow_le_of_le_one h0.le h1.le (Nat.succ_ne_zero n)) m
  let v : ℕ → ℂ := fun m => ((q : ℂ) ^ (n + 1)) ^ m / qPochFin (q : ℂ) q m
  have bv : ∀ m, ‖v m‖ ≤ K * q ^ m := fun m => by
    simp only [v]
    rw [div_eq_mul_inv, norm_mul, mul_comm]
    exact mul_le_mul (hc m) (qn m) (norm_nonneg _) (by linarith)
  have sv : Summable fun m => ‖v m‖ :=
    ((summable_geometric_of_lt_one h0.le h1).mul_left K).of_nonneg_of_le (fun _ => norm_nonneg _) bv
  have sw : Summable fun m : ℕ => ‖(m : ℂ) * v m‖ := by
    have s := (summable_pow_mul_geometric_of_norm_lt_one 1
      (by rwa [Real.norm_of_nonneg h0.le] : ‖q‖ < 1)).mul_left K
    refine s.of_nonneg_of_le (fun _ => norm_nonneg _) fun m => ?_
    rw [norm_mul, Complex.norm_natCast, pow_one]
    calc _ ≤ (m : ℝ) * (K * q ^ m) := by gcongr; exact bv m
      _ = _ := by ring
  have cj : ∀ θ : ℝ, exp (-(θ * I)) = (starRingEnd ℂ) (exp (θ * I)) := fun θ => by
    rw [← exp_conj]; congr 1; simp
  have eR : ∀ x : ℂ, ∑' m, v m * x ^ m = R ((q : ℂ) ^ (n + 1) * x) := fun x =>
    tsum_congr fun m => by simp only [v]; rw [mul_pow]; ring
  have p1 : 0 < 1 - q := by linarith
  have a1 := norm_diagonal_le su sv (M := 2 ^ n) fun θ => by
    rw [eR, cj]; exact pr _ (norm_exp_ofReal_mul_I θ) n
  have a2 := norm_diagonal_le su sw (M := 2 ^ n / (1 - q) ^ 2) fun θ => by
    have nx : ‖(starRingEnd ℂ) (exp (θ * I))‖ = 1 := by rw [Complex.norm_conj, norm_exp_ofReal_mul_I]
    set z := (q : ℂ) ^ (n + 1) * (starRingEnd ℂ) (exp (θ * I)) with hz
    have nz : ‖z‖ ≤ q := by
      rw [hz, norm_mul, nx, mul_one, norm_pow, nq]
      exact pow_le_of_le_one h0.le h1.le (Nat.succ_ne_zero n)
    have e : ∑' m : ℕ, (m : ℂ) * v m * exp (-(θ * I)) ^ m =
        ∑' m : ℕ, (m : ℂ) * (z ^ m / qPochFin (q : ℂ) q m) := tsum_congr fun m => by
      rw [cj, hz, mul_pow]; simp only [v]; ring
    rw [e, norm_mul]
    have b1 := norm_logSeries_le hq (nz.trans_lt h1)
    have b2 := pr _ (norm_exp_ofReal_mul_I θ) n
    rw [← hz, norm_mul] at b2
    rw [nq] at b1
    have b3 : ‖z‖ / ((1 - ‖z‖) * (1 - q)) ≤ 1 / (1 - q) ^ 2 := by
      rw [sq]
      exact div_le_div₀ zero_le_one (nz.trans h1.le) (by positivity) (by gcongr)
    calc _ ≤ ‖U (exp (θ * I))‖ * (‖R z‖ * (‖z‖ / ((1 - ‖z‖) * (1 - q)))) := by gcongr
      _ = (‖U (exp (θ * I))‖ * ‖R z‖) * (‖z‖ / ((1 - ‖z‖) * (1 - q))) := by ring
      _ ≤ 2 ^ n * (1 / (1 - q) ^ 2) := mul_le_mul b2 b3
        (div_nonneg (norm_nonneg _) (mul_nonneg (by linarith) p1.le)) (by positivity)
      _ = _ := by ring
  constructor
  · convert a1 using 2
    exact tsum_congr fun k => by simp only [gCoef, eul, v]; ring
  · convert a2 using 2
    exact tsum_congr fun k => by simp only [gCoef, eul, v]; ring

end QOU.QCalculus.FigureEightResurgence
