import QOU.Transcendental.ExpSum.EulerMaclaurin
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds

/-!
# The row lemma for the profile `R − √(c² + t²)`

For `0 < c < R`, step `s > 0` and offset `ε`, with `X = √(R² − c²)`, the sum of `R − √(c² + t²)` over
the points `t = s n + ε` of `[−X, X]` is `(1/s)` times its integral, minus the boundary term
`(sX/2R)(P₂((X−ε)/s) + P₂((−X−ε)/s))`, up to `s²/(3R) + s²/(3c)`.

Euler–Maclaurin to order 3: the profile vanishes at both ends, its second derivative there is
`−s²c²/R³`, and its third derivative has one sign on each side of `t = 0`, so `∫|g'''| = 2s²(1/c − c²/R³)`
by the fundamental theorem of calculus.

Archimedean step: T3 row_em
-/

open Real Finset MeasureTheory intervalIntegral QOU.EulerMaclaurin

namespace QOU.RowLemma



set_option maxHeartbeats 4000000 in
/-- **Row lemma.** For `0 < c < R`, step `s > 0`, offset `ε`, the lattice sum of the row profile
`R − √(c² + t²)` over `t = s n + ε ∈ [−X, X]` equals `(1/s)` times its integral, minus the
`P₂` boundary term, up to `s²/(3R) + s²/(3c)`. -/
theorem row_em (R c s ε : ℝ) (hc : 0 < c) (hcR : c < R) (hs : 0 < s) :
    |∑ n ∈ Finset.Ioc ⌊(-Real.sqrt (R ^ 2 - c ^ 2) - ε) / s⌋ ⌊(Real.sqrt (R ^ 2 - c ^ 2) - ε) / s⌋,
        (R - Real.sqrt (c ^ 2 + (s * n + ε) ^ 2)) -
      (1 / s) * (∫ t in -Real.sqrt (R ^ 2 - c ^ 2)..Real.sqrt (R ^ 2 - c ^ 2),
        (R - Real.sqrt (c ^ 2 + t ^ 2))) +
      s * Real.sqrt (R ^ 2 - c ^ 2) / (2 * R) *
        (Pk 2 ((Real.sqrt (R ^ 2 - c ^ 2) - ε) / s) + Pk 2 ((-Real.sqrt (R ^ 2 - c ^ 2) - ε) / s))| ≤
      s ^ 2 / (3 * R) + s ^ 2 / (3 * c) := by
  have abs_Pk3_le : ∀ (x : ℝ), |Pk 3 x| ≤ 1 := by
    intro x
    have h0 := Int.fract_nonneg x; have h1 := Int.fract_lt_one x
    have : bernoulliFun 3 (Int.fract x) = Int.fract x ^ 3 - 3 / 2 * Int.fract x ^ 2 +
        1 / 2 * Int.fract x := by
      simp [bernoulliFun, Polynomial.bernoulli, Finset.sum_range_succ, bernoulli]; ring
    rw [Pk, this, abs_le]; constructor <;> nlinarith [mul_nonneg h0 h0, mul_nonneg (mul_nonneg h0 h0) h0]
  have row_derivs : ∀ (R c s ε : ℝ) (hc : 0 < c) (Q : ℝ → ℝ) (hqdef : Q = fun w => c ^ 2 + (s * w + ε) ^ 2) (w : ℝ), HasDerivAt (fun w => R - Real.sqrt (Q w)) (-(s * (s * w + ε)) / Real.sqrt (Q w)) w ∧ HasDerivAt (fun w => -(s * (s * w + ε)) / Real.sqrt (Q w)) (-(s ^ 2 * c ^ 2) / (Q w * Real.sqrt (Q w))) w ∧ HasDerivAt (fun w => -(s ^ 2 * c ^ 2) / (Q w * Real.sqrt (Q w))) (3 * s ^ 3 * c ^ 2 * (s * w + ε) / (Q w ^ 2 * Real.sqrt (Q w))) w := by
    intro R c s ε hc Q hqdef w
    have hq : ∀ w, 0 < Q w := fun w => by rw [hqdef]; positivity
    have hsq : ∀ w, 0 < Real.sqrt (Q w) := fun w => Real.sqrt_pos.2 (hq w)
    have hqd : ∀ w, HasDerivAt Q (2 * s * (s * w + ε)) w := fun w => by
      rw [hqdef]
      have := (((hasDerivAt_id w).const_mul s).add_const ε).pow 2
      have h2 := this.const_add (c ^ 2)
      convert h2 using 1
      all_goals try (funext xx; rfl)
      simp [id]; ring
    have hsd : ∀ w, HasDerivAt (fun w => Real.sqrt (Q w)) (s * (s * w + ε) / Real.sqrt (Q w)) w :=
      fun w => by
        have := (hqd w).sqrt (hq w).ne'
        convert this using 1
        all_goals try (funext xx; rfl)
        field_simp
    have hsqq : ∀ w, Real.sqrt (Q w) * Real.sqrt (Q w) = Q w := fun w =>
      Real.mul_self_sqrt (hq w).le
    refine ⟨?_, ?_, ?_⟩
    · have := (hsd w).const_sub R
      convert this using 1
      all_goals try (funext xx; rfl)
      ring
    · have hn : HasDerivAt (fun w => -(s * (s * w + ε))) (-(s * s)) w := by
        have := (((hasDerivAt_id w).const_mul s).add_const ε).const_mul s
        convert this.neg using 1
        all_goals try (funext xx; rfl)
        simp
      have := hn.div (hsd w) (hsq w).ne'
      convert this using 1
      all_goals try (funext xx; rfl)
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
    have hb : ∀ᵐ x ∂(volume : MeasureTheory.Measure ℝ), ‖Pk k x‖ ≤ C :=
      Filter.Eventually.of_forall fun x => by rw [Real.norm_eq_abs]; exact hC x
    have h := hc.intervalIntegrable (μ := volume) a b
    exact ⟨h.1.bdd_mul (measurable_Pk k).aestronglyMeasurable (ae_restrict_of_ae hb),
      h.2.bdd_mul (measurable_Pk k).aestronglyMeasurable (ae_restrict_of_ae hb)⟩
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
  have hem := em3 g g1 g2 g3 hg hg1 hg2 hg3c a b hab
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
  have hrem : |∫ x in a..b, Pk 3 x * g3 x| ≤ 2 * (s ^ 2 / c) := by
    have hii : ∀ u v, IntervalIntegrable (fun x => Pk 3 x * g3 x) volume u v :=
      fun u v => ii_Pk_mul 3 g3 hg3c u v
    rw [← integral_add_adjacent_intervals (hii a w0) (hii w0 b)]
    have hs3 : 0 ≤ 3 * s ^ 3 * c ^ 2 := by positivity
    have hsgn : ∀ x, (0 ≤ s * x + ε ↔ w0 ≤ x) := by
      intro x; rw [hw0, div_le_iff₀ hs]; constructor <;> intro h <;> linarith
    have h1 : |∫ x in a..w0, Pk 3 x * g3 x| ≤ ∫ x in a..w0, -g3 x := by
      rw [← Real.norm_eq_abs]
      refine norm_integral_le_of_norm_le haw (Filter.Eventually.of_forall fun x hx => ?_)
        ((hg3c.neg).intervalIntegrable _ _)
      have hxn : s * x + ε ≤ 0 := by
        have := hx.2; rw [hw0, le_div_iff₀ hs] at this; linarith
      have hg3n : g3 x ≤ 0 := by
        simp only [g3]
        apply div_nonpos_of_nonpos_of_nonneg
        · exact mul_nonpos_of_nonneg_of_nonpos hs3 hxn
        · have := hq x; positivity
      rw [Real.norm_eq_abs, abs_mul]
      have := abs_Pk3_le x
      rw [abs_of_nonpos hg3n]; exact mul_le_of_le_one_left (neg_nonneg.2 hg3n) this
    have h2 : |∫ x in w0..b, Pk 3 x * g3 x| ≤ ∫ x in w0..b, g3 x := by
      rw [← Real.norm_eq_abs]
      refine norm_integral_le_of_norm_le hwb (Filter.Eventually.of_forall fun x hx => ?_)
        (hg3c.intervalIntegrable _ _)
      have hxp : 0 ≤ s * x + ε := (hsgn x).2 hx.1.le
      have hg3p : 0 ≤ g3 x := by
        simp only [g3]; have := hq x; positivity
      rw [Real.norm_eq_abs, abs_mul]
      have := abs_Pk3_le x
      rw [abs_of_nonneg hg3p]; exact mul_le_of_le_one_left hg3p this
    have e1 : ∫ x in a..w0, -g3 x = g2 a - g2 w0 := by
      rw [intervalIntegral.integral_neg, integral_eq_sub_of_hasDerivAt (fun x _ => hg2 x)
        (hg3c.intervalIntegrable _ _)]; ring
    have e2 : ∫ x in w0..b, g3 x = g2 b - g2 w0 := integral_eq_sub_of_hasDerivAt
      (fun x _ => hg2 x) (hg3c.intervalIntegrable _ _)
    rw [e1, hg2a, hg2w0] at h1; rw [e2, hg2b, hg2w0] at h2
    have hpos : 0 ≤ s ^ 2 * c ^ 2 / R ^ 3 := by positivity
    calc |(∫ x in a..w0, Pk 3 x * g3 x) + ∫ x in w0..b, Pk 3 x * g3 x|
        ≤ |∫ x in a..w0, Pk 3 x * g3 x| + |∫ x in w0..b, Pk 3 x * g3 x| := abs_add_le _ _
      _ ≤ 2 * (s ^ 2 / c) := by
          have : -(s ^ 2 * c ^ 2) / R ^ 3 = -(s ^ 2 * c ^ 2 / R ^ 3) := by ring
          rw [this] at h1 h2; linarith
  -- assemble
  have hsum : ∑ n ∈ Finset.Ioc ⌊a⌋ ⌊b⌋, (R - Real.sqrt (c ^ 2 + (s * n + ε) ^ 2)) =
      ∑ n ∈ Finset.Ioc ⌊a⌋ ⌊b⌋, g n := rfl
  rw [hsum, hem, hint, hga, hgb, hg1a, hg1b, hg2a, hg2b]
  have hP3 : |Pk 3 b - Pk 3 a| ≤ 2 := by
    have := abs_Pk3_le a; have := abs_Pk3_le b
    rw [abs_le] at *; constructor <;> linarith
  have hcR2 : c ^ 2 ≤ R ^ 2 := by nlinarith
  have hT : |(Pk 3 b * (-(s ^ 2 * c ^ 2) / R ^ 3) - Pk 3 a * (-(s ^ 2 * c ^ 2) / R ^ 3)) / 6| ≤
      s ^ 2 / (3 * R) := by
    rw [show (Pk 3 b * (-(s ^ 2 * c ^ 2) / R ^ 3) - Pk 3 a * (-(s ^ 2 * c ^ 2) / R ^ 3)) / 6 =
      -(Pk 3 b - Pk 3 a) * (s ^ 2 * c ^ 2 / R ^ 3) / 6 by ring]
    rw [abs_div, abs_mul, abs_neg, abs_of_nonneg (by positivity : 0 ≤ s ^ 2 * c ^ 2 / R ^ 3),
      abs_of_pos (by norm_num : (0 : ℝ) < 6)]
    have : s ^ 2 * c ^ 2 / R ^ 3 ≤ s ^ 2 / R := by
      rw [div_le_div_iff₀ (by positivity) hR]
      have h := mul_le_mul_of_nonneg_left hcR2 (sq_nonneg s)
      nlinarith [mul_nonneg (sub_nonneg.2 h) hR.le]
    have h0 : 0 ≤ s ^ 2 * c ^ 2 / R ^ 3 := by positivity
    calc |Pk 3 b - Pk 3 a| * (s ^ 2 * c ^ 2 / R ^ 3) / 6 ≤ 2 * (s ^ 2 / R) / 6 := by gcongr
      _ = s ^ 2 / (3 * R) := by field_simp; ring
  have hT2 : |(1 / 6) * ∫ x in a..b, Pk 3 x * g3 x| ≤ s ^ 2 / (3 * c) := by
    rw [abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 1 / 6)]
    calc 1 / 6 * |∫ x in a..b, Pk 3 x * g3 x| ≤ 1 / 6 * (2 * (s ^ 2 / c)) := by gcongr
      _ = s ^ 2 / (3 * c) := by field_simp; ring
  set I3 := ∫ x in a..b, Pk 3 x * g3 x with hI3
  set I0 := ∫ t in -X..X, (R - Real.sqrt (c ^ 2 + t ^ 2)) with hI0
  set T1 := (Pk 3 b * (-(s ^ 2 * c ^ 2) / R ^ 3) - Pk 3 a * (-(s ^ 2 * c ^ 2) / R ^ 3)) / 6 with hT1
  calc |_| = |-T1 + (1 / 6) * I3| := by congr 1; rw [hT1]; field_simp; ring
    _ ≤ |T1| + |(1 / 6) * I3| := by
        refine (abs_add_le _ _).trans ?_; rw [abs_neg]
    _ ≤ s ^ 2 / (3 * R) + s ^ 2 / (3 * c) := add_le_add hT hT2

end QOU.RowLemma
