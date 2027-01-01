import QOU.Transcendental.QCalculus.FigureEightResurgence.RealSeriesLe
import QOU.Transcendental.QCalculus.FigureEightResurgence.GBOne

/-!
# The two solutions at `x = 1` for real `q`

One step of the chain in `FigureEightResurgence.lean`.

The recursion in `x` moves the bounds from `x = q, q²` to `x = 1`, and `gB_one` turns the
logarithmic solution into the Euler derivative.

Archimedean step: T3 real_bound
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- Bounds at the symmetric point for real `0 < q < 1`. -/
theorem real_bound {q : ℝ} (h0 : 0 < q) (h1 : q < 1) :
    ‖gA q 1‖ ≤ 4 ∧ ‖gB q 1 + E1 q / 2 * gA q 1‖ ≤ 17 / (1 - q) ^ 2 := by
  let gD : ℂ → ℂ → ℂ := fun q x => ∑' k : ℕ, (k : ℂ) * (gCoef q k * x ^ k)
  have nq : ‖(q : ℂ)‖ = q := by rw [norm_real, Real.norm_of_nonneg h0.le]
  have hq : ‖(q : ℂ)‖ < 1 := by rwa [nq]
  have hq0 : (q : ℂ) ≠ 0 := by exact_mod_cast h0.ne'
  obtain ⟨a1, d1⟩ := real_series_le h0 h1 0
  obtain ⟨a2, d2⟩ := real_series_le h0 h1 1
  rw [zero_add, pow_one, pow_zero] at a1 d1
  rw [show (q : ℂ) ^ (1 + 1) = q * q by ring, pow_one] at a2 d2
  have p1 : 0 < 1 - q := by linarith
  have rA := gA_rec hq0 hq 1
  rw [mul_one] at rA
  have eA : gA q 1 = (2 - q) * gA q q - gA q (q * q) := by linear_combination rA
  have n2 : ‖(2 : ℂ) - q‖ ≤ 2 := by
    rw [show (2 : ℂ) - q = ((2 - q : ℝ) : ℂ) by push_cast; ring, norm_real,
      Real.norm_of_nonneg (by linarith)]; linarith
  have bA : ‖gA q 1‖ ≤ 4 := by
    rw [eA]
    refine (norm_sub_le _ _).trans ?_
    rw [norm_mul]
    nlinarith [norm_nonneg (gA (q : ℂ) q)]
  have rD : gD q 1 = (2 - q) * gD q q - gD q (q * q) - q * gA q q := by
    have sA : ∀ x : ℂ, Summable fun k => gCoef (q : ℂ) k * x ^ k := fun x => (summable_g hq0 hq x).1
    have sD : ∀ x : ℂ, ‖x‖ ≤ 1 → Summable fun k : ℕ => (k : ℂ) * (gCoef (q : ℂ) k * x ^ k) := by
      intro x hx
      obtain ⟨K, hK1, hK⟩ := QOU.QCalculus.GaroufalidisWheelerConnection.exists_inv_bound hq
      have hp : ∀ m, qPochFin (q : ℂ) q m = QOU.Core.QGammaTower.qPoch (q : ℂ) m := fun m =>
        Finset.prod_congr rfl fun i _ => by rw [pow_succ']
      refine Summable.of_norm_bounded ((summable_eul hq).mul_left K) fun k => ?_
      have e : gCoef (q : ℂ) k = eul q k * (QOU.Core.QGammaTower.qPoch (q : ℂ) k)⁻¹ := by
        rw [← hp]; simp only [gCoef, eul]; ring
      rw [norm_mul, norm_mul, e, norm_mul, Complex.norm_natCast, norm_pow]
      have := pow_le_one₀ (n := k) (norm_nonneg _) hx
      calc _ ≤ (k : ℝ) * (‖eul q k‖ * K * 1) := by gcongr; exact hK k
        _ ≤ _ := by nlinarith [mul_nonneg (norm_nonneg (eul (q : ℂ) k)) (zero_le_one.trans hK1)]
    have q2 : ‖(q : ℂ) * q‖ ≤ 1 := by rw [norm_mul, nq]; nlinarith
    have s1 := sD 1 (by simp)
    have s2 := sD q hq.le
    have s3 := sD (q * q) q2
    have key : ∑' k : ℕ, ((k : ℂ) * (gCoef (q : ℂ) k * 1 ^ k) - 2 * ((k : ℂ) * (gCoef (q : ℂ) k * q ^ k)) +
        (k : ℂ) * (gCoef (q : ℂ) k * (q * q) ^ k)) =
        ∑' k : ℕ, -(q : ℂ) * ((k : ℂ) * (gCoef (q : ℂ) k * q ^ k) + gCoef (q : ℂ) k * q ^ k) := by
      rw [((s1.sub (s2.mul_left 2)).add s3).tsum_eq_zero_add]
      simp only [Nat.cast_zero, zero_mul, mul_zero, sub_self, add_zero, zero_add]
      refine tsum_congr fun k => ?_
      have := gCoef_succ hq k
      rw [one_pow, mul_pow]
      push_cast
      linear_combination ((k : ℂ) + 1) * this
    rw [(s1.sub (s2.mul_left 2)).tsum_add s3, s1.tsum_sub (s2.mul_left 2), tsum_mul_left, tsum_mul_left,
      s2.tsum_add (sA q)] at key
    simp only [gD, gA]
    linear_combination key
  have one : 1 ≤ 1 / (1 - q) ^ 2 := by
    rw [le_div_iff₀ (by positivity)]; nlinarith
  have bD : ‖gD q 1‖ ≤ 5 * (1 / (1 - q) ^ 2) := by
    rw [rD]
    have h1' : ‖(2 - (q : ℂ)) * gD q q‖ ≤ 2 * (1 / (1 - q) ^ 2) := by rw [norm_mul]; gcongr
    have h2' : ‖(q : ℂ) * gA q q‖ ≤ 1 := by
      rw [norm_mul, nq]; nlinarith [norm_nonneg (gA (q : ℂ) q)]
    have h3' : ‖gD q ((q : ℂ) * q)‖ ≤ 2 * (1 / (1 - q) ^ 2) := by rw [mul_one_div]; exact d2
    have := norm_sub_le ((2 - (q : ℂ)) * gD q q - gD q (q * q)) (q * gA q q)
    have := norm_sub_le ((2 - (q : ℂ)) * gD q q) (gD q (q * q))
    linarith
  refine ⟨bA, ?_⟩
  rw [gB_one hq0 hq]
  refine (norm_add_le _ _).trans ?_
  rw [norm_div, norm_mul, Complex.norm_ofNat, Complex.norm_ofNat, show 17 / (1 - q) ^ 2 = 17 * (1 / (1 - q) ^ 2) by ring]
  linarith

end QOU.QCalculus.FigureEightResurgence
