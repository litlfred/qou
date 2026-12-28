import QCalculus.RegularRepresentationDimension
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# The quantum dimension of the regular representation

For real `q > 1` the series `∑ [m]²` diverges. Its generating function `F(t) = ∑ [m]² t^m` converges for `|t| < q⁻²` to the
rational function `t (1 + t) / ((1 - q² t)(1 - t)(1 - q⁻² t))`. The zeta value is `0`, with `ζ(0) = -1/2` for the constant
term. The algebra, over every commutative ring, is `QCalculus.RegularRepresentation.regular_representation_algebra`.

Archimedean step: T1 riemannZeta_zero
-/

namespace QOU.BringsSurface.RegularRepresentationDimension

open QCalculus.RegularRepresentation PowerSeries

universe v

/-- **The regular representation: divergence, generating function, finite part in every coordinate, zeta value.** -/
theorem regular_representation_every_item :
    -- real `q > 1`: the series diverges
    (∀ q : ℝ, 1 < q → ¬ Summable fun m => qn q q⁻¹ m ^ 2) ∧
    -- the generating function converges up to its first pole `q⁻² < 1`
    (∀ q : ℝ, 1 < q → (0 < (q⁻¹) ^ 2 ∧ (q⁻¹) ^ 2 < 1) ∧ ∀ t : ℝ, |t| < (q⁻¹) ^ 2 →
      HasSum (fun m => qn q q⁻¹ m ^ 2 * t ^ m) (t * (1 + t) / ((1 - q ^ 2 * t) * (1 - t) * (1 - (q⁻¹) ^ 2 * t)))) ∧
    -- real `q > 1`: the poles are exactly `q⁻² < 1 < q²`, and simple because the numerator is not zero there
    (∀ q : ℝ, 1 < q → 1 < q ^ 2 ∧ ∀ t : ℝ, (1 - q ^ 2 * t) * (1 - t) * (1 - (q⁻¹) ^ 2 * t) = 0 ↔
      (t = (q⁻¹) ^ 2 ∨ t = 1 ∨ t = q ^ 2) ∧ t * (1 + t) ≠ 0) ∧
    -- the finite part `-1/u²` is `-6` exactly when `u² = 1/6`, and `1/u²` is positive
    (∀ q : ℝ, 1 < q → 0 < 1 / (q - q⁻¹) ^ 2 ∧ (-1 / (q - q⁻¹) ^ 2 = -6 ↔ (q - q⁻¹) ^ 2 = 1 / 6)) ∧
    -- the algebra over every commutative ring
    (∀ (R : Type v) [CommRing R] (q qi : R), q * qi = 1 →
      (∀ m, (q - qi) * qn q qi m = q ^ m - qi ^ m) ∧
      (mk fun m => qn q qi m ^ 2) * ((1 - C (q ^ 2) * X) * (1 - X) * (1 - C (qi ^ 2) * X)) = X * (1 + X) ∧
      (1 - q ^ 2 * qi ^ 2) * (1 - qi ^ 2) * (1 - qi ^ 2 * qi ^ 2) = 0 ∧
      (IsUnit ((q - qi) ^ 2) → ∃ P : R⟦X⟧, P * ((1 - C (q ^ 2) * (1 - X)) * (1 - C (qi ^ 2) * (1 - X))) = (1 - X) * (1 + (1 - X))) ∧
      (∀ P : R⟦X⟧, P * ((1 - C (q ^ 2) * (1 - X)) * (1 - C (qi ^ 2) * (1 - X))) = (1 - X) * (1 + (1 - X)) →
        (∀ e : R⟦X⟧, constantCoeff e = 1 → (∃ a b, IsLaurent P e a b) ∧ ∀ a b, IsLaurent P e a b →
          (q - qi) ^ 2 * a = -2 ∧ (q - qi) ^ 2 * b = 1 - 2 * coeff 1 e) ∧
        (∀ a b, IsLaurent P 1 a b → (q - qi) ^ 2 * b = 1) ∧
        (∀ e a b, (1 - X) * e = 1 → IsLaurent P e a b → (q - qi) ^ 2 * b = -1) ∧
        (∀ e a b, constantCoeff e = 1 → (1 - X) * d⁄dX R (X * e) = 1 → IsLaurent P e a b → (q - qi) ^ 2 * b = 0) ∧
        (IsUnit ((q - qi) ^ 2) → ∀ half : R, 2 * half = 1 → ∀ r : R, ∃ e : R⟦X⟧, constantCoeff e = 1 ∧
          ∀ a b, IsLaurent P e a b → b = r)) ∧
      (IsUnit ((q - qi) ^ 2) → ∀ a b Z : R, a * (1 - q ^ 2) = q ^ 2 → b * (1 - qi ^ 2) = qi ^ 2 → a + b = -1 ∧
        (2 * Z = -1 → a + b - 2 * Z = 0))) ∧
    -- the zeta value over the complex numbers, and the classical one
    (∀ q : ℂ, q ≠ 0 → q ^ 2 ≠ 1 → q ^ 2 / (1 - q ^ 2) + (q⁻¹) ^ 2 / (1 - (q⁻¹) ^ 2) - 2 * riemannZeta 0 = 0) ∧
    riemannZeta (-2) = 0 := by
  have qpos : ∀ q : ℝ, 1 < q → ((0 < (q⁻¹) ^ 2 ∧ (q⁻¹) ^ 2 < 1) ∧ q * q⁻¹ = 1 ∧ 0 < q - q⁻¹) := fun q hq => by
    have h0 : 0 < q := by linarith
    have h1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    have h2 : 0 < q⁻¹ := inv_pos.2 h0
    exact ⟨⟨by positivity, by nlinarith⟩, mul_inv_cancel₀ h0.ne', by linarith⟩
  refine ⟨fun q hq hs => ?_, fun q hq => ⟨(qpos q hq).1, fun t ht => ?_⟩,
    fun q hq => ⟨by nlinarith, fun t => ?_⟩, fun q hq => ?_, fun R _ q qi h => regular_representation_algebra h, fun q h0 h2 => ?_, ?_⟩
  · obtain ⟨-, hi, -⟩ := qpos q hq
    have h1 : q⁻¹ ≤ 1 := inv_le_one_of_one_le₀ hq.le
    have mono : ∀ m, 0 ≤ qn q q⁻¹ m ∧ qn q q⁻¹ m + 1 ≤ qn q q⁻¹ (m + 1) := fun m => by
      induction m with
      | zero => simp [qn]
      | succ m ih =>
        refine ⟨by linarith [ih.1, ih.2], ?_⟩
        have hp : (q - q⁻¹) * qn q q⁻¹ (m + 1) = q ^ (m + 1) - q⁻¹ ^ (m + 1) := (regular_representation_algebra hi).1 _
        have two : 2 ≤ q + q⁻¹ := by
          have : 0 < q⁻¹ := inv_pos.2 (by linarith)
          nlinarith [mul_pos (show 0 < q - 1 by linarith) this, sq_nonneg (q - 1)]
        rw [show qn q q⁻¹ (m + 1 + 1) = (q + q⁻¹) * qn q q⁻¹ (m + 1) - qn q q⁻¹ m from rfl]
        nlinarith [ih.1, ih.2]
    have one : ∀ m, 1 ≤ qn q q⁻¹ (m + 1) := fun m => by linarith [mono m]
    have z := (hs.tendsto_atTop_zero.comp (Filter.tendsto_add_atTop_nat 1))
    have : (1 : ℝ) ≤ 0 := ge_of_tendsto' z fun m => by
      have := one m
      change 1 ≤ qn q q⁻¹ (m + 1) ^ 2
      nlinarith
    linarith
  · obtain ⟨⟨p0, p1⟩, hi, hu⟩ := qpos q hq
    have hi2 : q ^ 2 * (q⁻¹) ^ 2 = 1 := by rw [← mul_pow, hi, one_pow]
    have q2 : 0 < q ^ 2 := by positivity
    have n1 : |q ^ 2 * t| < 1 := by rw [abs_mul, abs_of_pos q2, ← hi2]; exact mul_lt_mul_of_pos_left ht q2
    have n2 : |t| < 1 := ht.trans p1
    have n3 : |(q⁻¹) ^ 2 * t| < 1 := by rw [abs_mul, abs_of_pos p0]; nlinarith [abs_nonneg t]
    have d1 : 1 - q ^ 2 * t ≠ 0 := by have := (abs_lt.1 n1).2; linarith
    have d2 : 1 - t ≠ 0 := by have := (abs_lt.1 n2).2; linarith
    have d3 : 1 - (q⁻¹) ^ 2 * t ≠ 0 := by have := (abs_lt.1 n3).2; linarith
    have S := ((hasSum_geometric_of_abs_lt_one n1).add (hasSum_geometric_of_abs_lt_one n3)).sub
      ((hasSum_geometric_of_abs_lt_one n2).mul_left 2)
    have S' := S.mul_left ((q - q⁻¹) ^ 2)⁻¹
    have hu2 : (q - q⁻¹) ^ 2 ≠ 0 := by positivity
    convert S' using 1
    · funext m
      have hp : (q - q⁻¹) * qn q q⁻¹ m = q ^ m - q⁻¹ ^ m := (regular_representation_algebra hi).1 _
      have hm : q ^ m * q⁻¹ ^ m = 1 := by rw [← mul_pow, hi, one_pow]
      rw [eq_inv_mul_iff_mul_eq₀ hu2, mul_pow, mul_pow, ← pow_mul, ← pow_mul, mul_comm 2 m, pow_mul, pow_mul]
      linear_combination (((q - q⁻¹) * qn q q⁻¹ m + (q ^ m - q⁻¹ ^ m)) * hp - 2 * hm) * t ^ m
    · rw [eq_inv_mul_iff_mul_eq₀ hu2]
      set j := q⁻¹
      field_simp
      linear_combination (t * (1 + t) * (-2) + 2 * t) * hi - 2 * t * hi + 2 * t ^ 2 * hi2
  · have q0 : q ≠ 0 := by positivity
    have key : (1 - q ^ 2 * t) * (1 - t) * (1 - (q⁻¹) ^ 2 * t) = 0 ↔ (t = (q⁻¹) ^ 2 ∨ t = 1 ∨ t = q ^ 2) := by
      simp only [mul_eq_zero, sub_eq_zero, or_assoc]
      refine or_congr ?_ (or_congr eq_comm ?_) <;> constructor <;> intro h
      · field_simp; linarith
      · rw [h]; field_simp
      · field_simp at h; linarith
      · rw [h]; field_simp
    refine key.trans ⟨fun h => ⟨h, ?_⟩, fun h => h.1⟩
    have : 0 < t := by rcases h with h | h | h <;> rw [h] <;> positivity
    positivity
  · have h2 : 0 < (q - q⁻¹) ^ 2 := pow_pos (qpos q hq).2.2 2
    refine ⟨by positivity, ?_⟩
    rw [div_eq_iff h2.ne']
    constructor <;> intro h <;> linarith
  · have hi2 : q ^ 2 * (q⁻¹) ^ 2 = 1 := by rw [← mul_pow, mul_inv_cancel₀ h0, one_pow]
    have a : 1 - q ^ 2 ≠ 0 := fun h => h2 (by linear_combination -h)
    have b : 1 - (q⁻¹) ^ 2 ≠ 0 := fun h => h2 (by linear_combination q ^ 2 * h + hi2)
    rw [riemannZeta_zero]
    set j := q⁻¹
    field_simp
    linear_combination -hi2
  · have := riemannZeta_neg_two_mul_nat_add_one 0
    norm_num at this
    exact this

end QOU.BringsSurface.RegularRepresentationDimension
