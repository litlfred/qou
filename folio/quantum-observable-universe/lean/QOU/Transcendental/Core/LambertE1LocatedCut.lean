import QOU.Transcendental.Core.GeometricSeriesLocatedCut.ConvergesToTsumOfAbsLeGeometric
import QOU.Transcendental.Core.GeometricSeriesLocatedCut.ConvergesToTsumOfAbsLeGeometric
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEight

/-!
# The Lambert series `E₁(q) = 1 − 4 ∑ q^{j+1}/(1 − q^{j+1})` as a located cut

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).
For `‖q‖ < 1` each Lambert term has norm at most `‖q‖^{j+1}/(1 − ‖q‖)`, so the real and
imaginary parts of the partial sums are dominated by a geometric series of ratio `‖q‖`
(`convergesTo_tsum_of_abs_le_geometric`), and so are those of `E₁(q)`.

Archimedean step: T2 E1_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.LambertE1LocatedCut

open QOU.Core.CutLimit QOU.Transcendental.GeometricSeriesLocatedCut

/-- **`E₁(q)` is a located cut in both coordinates for `‖q‖ < 1`, with the geometric rate
of ratio `‖q‖`.** -/
theorem E1_convergesTo {q : ℂ} (hq : ‖q‖ < 1) :
    ConvergesTo (fun n => (1 - 4 * ∑ j ∈ Finset.range n, q ^ (j + 1) / (1 - q ^ (j + 1))).re)
        (QOU.QCalculus.GaroufalidisWheelerFigureEight.E1 q).re ∧
      ConvergesTo (fun n => (1 - 4 * ∑ j ∈ Finset.range n, q ^ (j + 1) / (1 - q ^ (j + 1))).im)
        (QOU.QCalculus.GaroufalidisWheelerFigureEight.E1 q).im := by
  set r := ‖q‖ with hr
  have hr0 : 0 ≤ r := norm_nonneg q
  set a : ℕ → ℂ := fun j => q ^ (j + 1) / (1 - q ^ (j + 1)) with ha
  -- the Lambert terms are geometrically small
  have hbound : ∀ j : ℕ, ‖a j‖ ≤ (4 * (r / (1 - r))) / 4 * r ^ j := by
    intro j
    have h1r : 0 < 1 - r := by linarith
    have hpow : ‖q ^ (j + 1)‖ = r ^ (j + 1) := norm_pow q (j + 1)
    have hpr : r ^ (j + 1) ≤ r := by
      calc r ^ (j + 1) ≤ r ^ 1 := pow_le_pow_of_le_one hr0 hq.le (by omega)
        _ = r := pow_one r
    have hden : 1 - r ≤ ‖1 - q ^ (j + 1)‖ := by
      have := norm_sub_norm_le (1 : ℂ) (q ^ (j + 1))
      rw [norm_one, hpow] at this
      linarith
    simp only [ha]
    rw [norm_div, hpow, div_le_iff₀ (lt_of_lt_of_le h1r hden)]
    calc r ^ (j + 1) = r * r ^ j := by ring
      _ ≤ (4 * (r / (1 - r))) / 4 * r ^ j * (1 - r) := by
          exact le_of_eq (by field_simp)
      _ ≤ (4 * (r / (1 - r))) / 4 * r ^ j * ‖1 - q ^ (j + 1)‖ := by
          gcongr
  have hgeo : Summable (fun j : ℕ => (4 * (r / (1 - r))) / 4 * r ^ j) :=
    (summable_geometric_of_lt_one hr0 hq).mul_left _
  have hsum : Summable a := Summable.of_norm_bounded hgeo hbound
  -- the real and imaginary coordinates of `1 - 4 a`
  set b : ℕ → ℂ := fun j => -(4 * a j) with hb
  have hbb : ∀ j, ‖b j‖ ≤ 4 * (r / (1 - r)) * r ^ j := fun j => by
    simp only [hb, norm_neg, norm_mul, Complex.norm_ofNat]
    have := hbound j
    nlinarith [norm_nonneg (a j)]
  have hbS : Summable b := (hsum.mul_left 4).neg
  have hE : QOU.QCalculus.GaroufalidisWheelerFigureEight.E1 q = 1 + ∑' j, b j := by
    simp only [QOU.QCalculus.GaroufalidisWheelerFigureEight.E1, hb, tsum_neg, tsum_mul_left, ha]
    ring
  have hpart : ∀ n, (1 - 4 * ∑ j ∈ Finset.range n, q ^ (j + 1) / (1 - q ^ (j + 1))) =
      1 + ∑ j ∈ Finset.range n, b j := fun n => by
    simp only [hb, ha, Finset.sum_neg_distrib, Finset.mul_sum]; ring
  -- shift a located cut by the constant `1`
  have shift : ∀ {s : ℕ → ℝ} {L : ℝ}, ConvergesTo s L →
      ConvergesTo (fun n => 1 + s n) (1 + L) := fun h => by
    refine convergesTo_of_tendstoEps fun ε hε => ?_
    obtain ⟨N, hN⟩ := tendstoEps_of_convergesTo h ε hε
    exact ⟨N, fun n hn => by simpa [add_sub_add_left_eq_sub] using hN n hn⟩
  have hre := convergesTo_tsum_of_abs_le_geometric (f := fun j => (b j).re) hr0 hq
    (fun j => (Complex.abs_re_le_norm _).trans (hbb j))
  have him := convergesTo_tsum_of_abs_le_geometric (f := fun j => (b j).im) hr0 hq
    (fun j => (Complex.abs_im_le_norm _).trans (hbb j))
  rw [← Complex.re_tsum hbS] at hre
  rw [← Complex.im_tsum hbS] at him
  refine ⟨?_, ?_⟩
  · have hf : (fun n => (1 - 4 * ∑ j ∈ Finset.range n, q ^ (j + 1) / (1 - q ^ (j + 1))).re) =
        fun n => 1 + ∑ j ∈ Finset.range n, (b j).re := funext fun n => by
      rw [hpart, Complex.add_re, Complex.one_re, Complex.re_sum]
    rw [hf, hE, Complex.add_re, Complex.one_re]
    exact shift hre
  · have hf : (fun n => (1 - 4 * ∑ j ∈ Finset.range n, q ^ (j + 1) / (1 - q ^ (j + 1))).im) =
        fun n => ∑ j ∈ Finset.range n, (b j).im := funext fun n => by
      rw [hpart, Complex.add_im, Complex.one_im, zero_add, Complex.im_sum]
    rw [hf, hE, Complex.add_im, Complex.one_im, zero_add]
    exact him

end QOU.Transcendental.LambertE1LocatedCut
