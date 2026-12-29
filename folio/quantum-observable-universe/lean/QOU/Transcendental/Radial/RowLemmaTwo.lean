import QOU.Transcendental.ExpSum.EulerMaclaurinTwo
import QOU.Transcendental.ExpSum.RowLemma
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Calculus.Deriv.Inv

/-!
# Row lemma at order two

For `0 < c < R` and step `s > 0`, the row sum `∑ (R − √(c² + (s n + ε)²))` over the chord
`|s n + ε| ≤ √(R² − c²)` equals `(1/s)·∫(R − √(c² + t²))` minus the `P₂` boundary term, with
remainder at most `s`. This is the companion of `row_em` (remainder `s²/(3R) + s²/(3c)`) for
small `c`, where `1/c` is large. Proof: Euler–Maclaurin to order two (`em2`); the remainder `(1/2)∫P₂ g''` is bounded with
`|P₂| ≤ 1`, and since `g''` has one sign `∫|g''|` telescopes to a difference of values of `g'`.

Archimedean step: T3 row_em2
-/

open Real Finset MeasureTheory intervalIntegral QOU.EulerMaclaurin

namespace QOU.Radial



set_option maxHeartbeats 4000000 in
/-- **Row lemma, order 2.** For `0 < c < R`: the same statement as `row_em` with the remainder
bounded by `s`, uniformly in `c`. -/
theorem row_em2 (R c s ε : ℝ) (hc : 0 < c) (hcR : c < R) (hs : 0 < s) :
    |∑ n ∈ Finset.Ioc ⌊(-Real.sqrt (R ^ 2 - c ^ 2) - ε) / s⌋ ⌊(Real.sqrt (R ^ 2 - c ^ 2) - ε) / s⌋,
        (R - Real.sqrt (c ^ 2 + (s * n + ε) ^ 2)) -
      (1 / s) * (∫ t in -Real.sqrt (R ^ 2 - c ^ 2)..Real.sqrt (R ^ 2 - c ^ 2),
        (R - Real.sqrt (c ^ 2 + t ^ 2))) +
      s * Real.sqrt (R ^ 2 - c ^ 2) / (2 * R) *
        (Pk 2 ((Real.sqrt (R ^ 2 - c ^ 2) - ε) / s) + Pk 2 ((-Real.sqrt (R ^ 2 - c ^ 2) - ε) / s))| ≤
      s := by
  have bernoulliFun_two : ∀ (x : ℝ), bernoulliFun 2 x = x ^ 2 - x + 1 / 6 := by
    intro x
    simp [bernoulliFun, Polynomial.bernoulli, Finset.sum_range_succ, bernoulli]
    ring
  have abs_Pk2_le : ∀ (x : ℝ), |Pk 2 x| ≤ 1 := by
    intro x
    have h0 := Int.fract_nonneg x; have h1 := Int.fract_lt_one x
    rw [Pk, bernoulliFun_two, abs_le]; constructor <;> nlinarith
  have row_derivs : ∀ (R c s ε : ℝ) (hc : 0 < c) (Q : ℝ → ℝ) (hqdef : Q = fun w => c ^ 2 + (s * w + ε) ^ 2) (w : ℝ), HasDerivAt (fun w => R - Real.sqrt (Q w)) (-(s * (s * w + ε)) / Real.sqrt (Q w)) w ∧ HasDerivAt (fun w => -(s * (s * w + ε)) / Real.sqrt (Q w)) (-(s ^ 2 * c ^ 2) / (Q w * Real.sqrt (Q w))) w ∧ HasDerivAt (fun w => -(s ^ 2 * c ^ 2) / (Q w * Real.sqrt (Q w))) (3 * s ^ 3 * c ^ 2 * (s * w + ε) / (Q w ^ 2 * Real.sqrt (Q w))) w := by
    intro R c s ε hc Q hqdef w
    have hq : ∀ w, 0 < Q w := fun w => by rw [hqdef]; positivity
    have hsq : ∀ w, 0 < Real.sqrt (Q w) := fun w => Real.sqrt_pos.2 (hq w)
    have hqd : ∀ w, HasDerivAt Q (2 * s * (s * w + ε)) w := fun w => by
      rw [hqdef]
      have := (((hasDerivAt_id w).const_mul s).add_const ε).pow 2
      have h2 := this.const_add (c ^ 2)
      convert h2 using 1
      all_goals try (funext xx; (try simp only [Pi.div_apply, Pi.neg_apply, Pi.add_apply, Pi.sub_apply, Pi.mul_apply, id_eq, Function.comp_apply]) <;> first | rfl | ring1)
      all_goals (try simp) <;> ring
    have hsd : ∀ w, HasDerivAt (fun w => Real.sqrt (Q w)) (s * (s * w + ε) / Real.sqrt (Q w)) w :=
      fun w => by
        have := (hqd w).sqrt (hq w).ne'
        convert this using 1; field_simp
    have hsqq : ∀ w, Real.sqrt (Q w) * Real.sqrt (Q w) = Q w := fun w =>
      Real.mul_self_sqrt (hq w).le
    refine ⟨?_, ?_, ?_⟩
    · have := (hsd w).const_sub R
      convert this using 1; ring
    · have hn : HasDerivAt (fun w => -(s * (s * w + ε))) (-(s * s)) w := by
        have := (((hasDerivAt_id w).const_mul s).add_const ε).const_mul s
        convert this.neg using 1
        all_goals try (funext xx; (try simp only [Pi.div_apply, Pi.neg_apply, Pi.add_apply, Pi.sub_apply, Pi.mul_apply, id_eq, Function.comp_apply]) <;> first | rfl | ring1)
        all_goals try simp
      have := hn.div (hsd w) (hsq w).ne'
      convert this using 1
      have hpos := hsq w
      have h2 : Q w = Real.sqrt (Q w) ^ 2 := (Real.sq_sqrt (hq w).le).symm
      generalize Real.sqrt (Q w) = S at hpos h2 ⊢
      simp only [hqdef] at h2 ⊢
      rw [h2]; field_simp
      rw [show c ^ 2 = S ^ 2 - (s * w + ε) ^ 2 by linarith]; ring
    · have hden : HasDerivAt (fun w => Q w * Real.sqrt (Q w))
          (2 * s * (s * w + ε) * Real.sqrt (Q w) + Q w * (s * (s * w + ε) / Real.sqrt (Q w))) w :=
        (hqd w).mul (hsd w)
      have := (hasDerivAt_const w (-(s ^ 2 * c ^ 2))).div hden (mul_pos (hq w) (hsq w)).ne'
      convert this using 1
      have hpos := hsq w
      have h2 : Q w = Real.sqrt (Q w) ^ 2 := (Real.sq_sqrt (hq w).le).symm
      generalize Real.sqrt (Q w) = S at hpos h2 ⊢
      simp only [hqdef] at h2 ⊢
      rw [h2]; field_simp
      rw [show c ^ 2 = S ^ 2 - (s * w + ε) ^ 2 by linarith]; ring
  have abs_Pk_le : ∀ (k : ℕ), ∃ C, ∀ x, |Pk k x| ≤ C := by
    intro k
    obtain ⟨C, hC⟩ := (isCompact_Icc (a := (0 : ℝ)) (b := 1)).exists_bound_of_continuousOn
      ((Polynomial.continuous _).continuousOn : ContinuousOn (bernoulliFun k) (Set.Icc 0 1))
    refine ⟨C, fun x => ?_⟩
    have := hC (Int.fract x) ⟨Int.fract_nonneg x, (Int.fract_lt_one x).le⟩
    rwa [Real.norm_eq_abs] at this
  have measurable_Pk : ∀ (k : ℕ), Measurable (Pk k) := by
    intro k
    exact (Polynomial.continuous _).measurable.comp (measurable_fract (R := ℝ))
  have ii_Pk_mul : ∀ (k : ℕ) (G : ℝ → ℝ) (hc : Continuous G) (a b : ℝ), IntervalIntegrable (fun x => Pk k x * G x) volume a b := by
    intro k G hc a b
    obtain ⟨C, hC⟩ := abs_Pk_le k
    have hb : ∀ x, ‖Pk k x‖ ≤ C := fun x => by rw [Real.norm_eq_abs]; exact hC x
    have h := hc.intervalIntegrable (μ := volume) a b
    exact ⟨h.1.bdd_mul (measurable_Pk k).aestronglyMeasurable (Filter.Eventually.of_forall hb),
      h.2.bdd_mul (measurable_Pk k).aestronglyMeasurable (Filter.Eventually.of_forall hb)⟩
  set X := Real.sqrt (R ^ 2 - c ^ 2) with hX
  have hR : 0 < R := hc.trans hcR
  have hX0 : 0 ≤ X := Real.sqrt_nonneg _
  have hX2 : X ^ 2 = R ^ 2 - c ^ 2 := Real.sq_sqrt (by nlinarith)
  set a := (-X - ε) / s with ha
  set b := (X - ε) / s with hb
  set w0 := -ε / s with hw0
  have hsa : s * a + ε = -X := by rw [ha]; field_simp; ring
  have hsb : s * b + ε = X := by rw [hb]; field_simp; ring
  have hsw0 : s * w0 + ε = 0 := by rw [hw0]; field_simp; ring
  have haw : a ≤ w0 := by rw [ha, hw0]; apply div_le_div_of_nonneg_right _ hs.le; linarith
  have hwb : w0 ≤ b := by rw [hb, hw0]; apply div_le_div_of_nonneg_right _ hs.le; linarith
  have hab : a ≤ b := haw.trans hwb
  set Q := fun w : ℝ => c ^ 2 + (s * w + ε) ^ 2 with hqdef
  have hq : ∀ w, 0 < Q w := fun w => by simp only [hqdef]; positivity
  have hqR : ∀ w, s * w + ε = X ∨ s * w + ε = -X → Real.sqrt (Q w) = R := by
    intro w hw
    have : Q w = R ^ 2 := by
      simp only [hqdef]; rcases hw with h | h <;> rw [h] <;> nlinarith
    rw [this, Real.sqrt_sq hR.le]
  set g := fun w => R - Real.sqrt (Q w)
  set g1 := fun w => -(s * (s * w + ε)) / Real.sqrt (Q w)
  set g2 := fun w => -(s ^ 2 * c ^ 2) / (Q w * Real.sqrt (Q w))
  set g3 := fun w => 3 * s ^ 3 * c ^ 2 * (s * w + ε) / (Q w ^ 2 * Real.sqrt (Q w))
  have hd := fun w => row_derivs R c s ε hc Q hqdef w
  have hg : ∀ w, HasDerivAt g (g1 w) w := fun w => (hd w).1
  have hg1 : ∀ w, HasDerivAt g1 (g2 w) w := fun w => (hd w).2.1
  have hg2 : ∀ w, HasDerivAt g2 (g3 w) w := fun w => (hd w).2.2
  have hsqc : Continuous fun w => Real.sqrt (Q w) := by
    simp only [hqdef]; fun_prop
  have hg3c : Continuous g3 := by
    refine Continuous.div (by fun_prop) ((by simp only [hqdef]; fun_prop : Continuous fun w => Q w ^ 2).mul hsqc)
      (fun w => by have := hq w; have := Real.sqrt_pos.2 this; positivity)
  -- endpoint values
  have hga : g a = 0 := by simp only [g]; rw [hqR a (Or.inr hsa)]; ring
  have hgb : g b = 0 := by simp only [g]; rw [hqR b (Or.inl hsb)]; ring
  have hg1a : g1 a = s * X / R := by simp only [g1]; rw [hqR a (Or.inr hsa), hsa]; ring
  have hg1b : g1 b = -(s * X / R) := by simp only [g1]; rw [hqR b (Or.inl hsb), hsb]; ring
  have hg2a : g2 a = -(s ^ 2 * c ^ 2) / R ^ 3 := by
    simp only [g2]; rw [hqR a (Or.inr hsa)]
    have : Q a = R ^ 2 := by rw [← Real.sq_sqrt (hq a).le, hqR a (Or.inr hsa)]
    rw [this]; ring
  have hg2b : g2 b = -(s ^ 2 * c ^ 2) / R ^ 3 := by
    simp only [g2]; rw [hqR b (Or.inl hsb)]
    have : Q b = R ^ 2 := by rw [← Real.sq_sqrt (hq b).le, hqR b (Or.inl hsb)]
    rw [this]; ring
  have hg2w0 : g2 w0 = -(s ^ 2 / c) := by
    simp only [g2]
    have : Q w0 = c ^ 2 := by simp only [hqdef]; rw [hsw0]; ring
    rw [this, Real.sqrt_sq hc.le]; field_simp
  -- the integral, by substitution
  have hint : ∫ x in a..b, g x = (1 / s) * ∫ t in -X..X, (R - Real.sqrt (c ^ 2 + t ^ 2)) := by
    have := intervalIntegral.integral_comp_mul_add (fun t => R - Real.sqrt (c ^ 2 + t ^ 2))
      hs.ne' (a := a) (b := b) ε
    simp only [g, hqdef]
    rw [this, hsa, hsb, smul_eq_mul, one_div]
  -- the remainder
  have hg2c : Continuous g2 := continuous_iff_continuousAt.2 fun w => (hg2 w).continuousAt
  have hem := em2 g g1 g2 hg hg1 hg2c a b hab
  have hrem : |∫ x in a..b, Pk 2 x * g2 x| ≤ 2 * (s * X / R) := by
    have hle : |∫ x in a..b, Pk 2 x * g2 x| ≤ ∫ x in a..b, -g2 x := by
      rw [← Real.norm_eq_abs]
      refine norm_integral_le_of_norm_le hab (Filter.Eventually.of_forall fun x _ => ?_)
        (hg2c.neg.intervalIntegrable _ _)
      have hg2n : g2 x ≤ 0 := by
        simp only [g2]
        apply div_nonpos_of_nonpos_of_nonneg
        · have : 0 ≤ s ^ 2 * c ^ 2 := by positivity
          linarith
        · have := hq x; positivity
      rw [Real.norm_eq_abs, abs_mul, abs_of_nonpos hg2n]
      exact mul_le_of_le_one_left (neg_nonneg.2 hg2n) (abs_Pk2_le x)
    have e1 : ∫ x in a..b, -g2 x = g1 a - g1 b := by
      rw [intervalIntegral.integral_neg, integral_eq_sub_of_hasDerivAt (fun x _ => hg1 x)
        (hg2c.intervalIntegrable _ _)]; ring
    rw [e1, hg1a, hg1b] at hle; linarith
  have hsum : ∑ n ∈ Finset.Ioc ⌊a⌋ ⌊b⌋, (R - Real.sqrt (c ^ 2 + (s * n + ε) ^ 2)) =
      ∑ n ∈ Finset.Ioc ⌊a⌋ ⌊b⌋, g n := rfl
  rw [hsum, hem, hint, hga, hgb, hg1a, hg1b]
  set I2 := ∫ x in a..b, Pk 2 x * g2 x with hI2
  set I0 := ∫ t in -X..X, (R - Real.sqrt (c ^ 2 + t ^ 2)) with hI0
  have hXR : X ≤ R := by
    rw [hX]; calc Real.sqrt (R ^ 2 - c ^ 2) ≤ Real.sqrt (R ^ 2) := Real.sqrt_le_sqrt (by nlinarith)
      _ = R := Real.sqrt_sq hR.le
  have hsXR : s * X / R ≤ s := by rw [div_le_iff₀ hR]; nlinarith
  calc |_| = |-(1 / 2) * I2| := by congr 1; field_simp; ring
    _ = (1 / 2) * |I2| := by rw [abs_mul]; norm_num
    _ ≤ s := by linarith

end QOU.Radial
