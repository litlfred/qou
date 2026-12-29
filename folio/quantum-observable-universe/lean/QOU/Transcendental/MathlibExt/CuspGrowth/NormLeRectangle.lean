import Mathlib.Analysis.Complex.AbsMax
import Mathlib.Analysis.Complex.Convex

/-!
# A bound on a rectangle that touches the real axis

One step of the chain in `CuspGrowth.lean`.

On the vertical sides the bound `e^{C/Im z}` is infinite at the two corners on the real axis. The factors
`exp(−C(1+i)/(z−x₁))` and `exp(C(1−i)/(z−x₂))` have absolute value at most `1` and cancel it.

Archimedean step: T3 norm_le_rectangle
-/

set_option autoImplicit false

namespace Complex.CuspGrowth

open Set Filter Topology Metric

/-- **From the real axis into the upper half plane.** If `|f| ≤ M` on the real side of a rectangle and
`|f| ≤ e^{C/Im z}` inside, then `f` is bounded on the middle line up to the real axis. -/
theorem norm_le_rectangle {f : ℂ → ℂ} {x l h C M : ℝ} (hl : 0 < l) (hh : 0 < h) (hC : 0 < C)
    (df : ∀ z : ℂ, x - l ≤ z.re → z.re ≤ x + l → 0 ≤ z.im → z.im ≤ h → DifferentiableAt ℂ f z)
    (h0 : ∀ z : ℂ, x - l ≤ z.re → z.re ≤ x + l → z.im = 0 → ‖f z‖ ≤ M)
    (h1 : ∀ z : ℂ, x - l ≤ z.re → z.re ≤ x + l → 0 < z.im → z.im ≤ h → ‖f z‖ ≤ Real.exp (C / z.im))
    (hM : Real.exp (C / h) ≤ M) (hM1 : 1 ≤ M) {y : ℝ} (y0 : 0 ≤ y) (y1 : y ≤ h) :
    ‖f (x + y * I)‖ ≤ M * Real.exp (4 * C / l) := by
  obtain ⟨a, ha⟩ : ∃ a : ℂ, a = ((x - l : ℝ) : ℂ) := ⟨_, rfl⟩
  obtain ⟨b, hb⟩ : ∃ b : ℂ, b = ((x + l : ℝ) : ℂ) := ⟨_, rfl⟩
  have are : a.re = x - l := by rw [ha, ofReal_re]
  have aim : a.im = 0 := by rw [ha, ofReal_im]
  have bre : b.re = x + l := by rw [hb, ofReal_re]
  have bim : b.im = 0 := by rw [hb, ofReal_im]
  let p : ℂ → ℂ := fun z => C * (-(1 + I) / (z - a) + (1 - I) / (z - b))
  -- the two real parts
  have ra : ∀ z : ℂ, (-(1 + I) / (z - a)).re = -((z.re - (x - l)) + z.im) / ‖z - a‖ ^ 2 := by
    intro z
    rw [div_re, ← normSq_eq_norm_sq, sub_re z a, sub_im z a, are, aim]
    simp; ring
  have rb : ∀ z : ℂ, ((1 - I) / (z - b)).re = -((x + l - z.re) + z.im) / ‖z - b‖ ^ 2 := by
    intro z
    rw [div_re, ← normSq_eq_norm_sq, sub_re z b, sub_im z b, bre, bim]
    simp; ring
  have rp : ∀ z : ℂ, (p z).re = C * (-((z.re - (x - l)) + z.im) / ‖z - a‖ ^ 2 + -((x + l - z.re) + z.im) / ‖z - b‖ ^ 2) := by
    intro z; simp only [p]; rw [re_ofReal_mul, add_re, ra, rb]
  have sq : ∀ u v ρ : ℝ, 0 ≤ u → 0 ≤ v → 0 < ρ → ρ ^ 2 = u ^ 2 + v ^ 2 → 1 / ρ ≤ (u + v) / ρ ^ 2 := by
    intro u v ρ hu hv hρ e
    rw [div_le_div_iff₀ hρ (by positivity), one_mul, _root_.sq]
    refine mul_le_mul_of_nonneg_right ?_ hρ.le
    refine (pow_le_pow_iff_left₀ hρ.le (by positivity) two_ne_zero).1 ?_
    nlinarith [mul_nonneg hu hv]
  have na : ∀ z : ℂ, ‖z - a‖ ^ 2 = (z.re - (x - l)) ^ 2 + z.im ^ 2 := fun z => by
    rw [← normSq_eq_norm_sq, normSq_apply, sub_re, sub_im, are, aim]; ring
  have nb : ∀ z : ℂ, ‖z - b‖ ^ 2 = (x + l - z.re) ^ 2 + z.im ^ 2 := fun z => by
    rw [← normSq_eq_norm_sq, normSq_apply, sub_re, sub_im, bre, bim]; ring
  have A1 : ∀ z : ℂ, x - l ≤ z.re → 0 ≤ z.im → z ≠ a → -((z.re - (x - l)) + z.im) / ‖z - a‖ ^ 2 ≤ -(1 / ‖z - a‖) :=
    fun z s1 s2 s3 => by
      rw [neg_div]
      exact neg_le_neg (sq _ _ _ (by linarith) s2 (norm_pos_iff.2 (sub_ne_zero.2 s3)) (na z))
  have B1 : ∀ z : ℂ, z.re ≤ x + l → 0 ≤ z.im → z ≠ b → -((x + l - z.re) + z.im) / ‖z - b‖ ^ 2 ≤ -(1 / ‖z - b‖) :=
    fun z s1 s2 s3 => by
      rw [neg_div]
      exact neg_le_neg (sq _ _ _ (by linarith) s2 (norm_pos_iff.2 (sub_ne_zero.2 s3)) (nb z))
  let F : ℂ → ℂ := fun z => if z = a ∨ z = b then 0 else f z * exp (p z)
  have F1 : ∀ z, z ≠ a → z ≠ b → F z = f z * exp (p z) := fun z s1 s2 => if_neg (by tauto)
  have dF : ∀ z : ℂ, x - l ≤ z.re → z.re ≤ x + l → 0 ≤ z.im → z.im ≤ h → z ≠ a → z ≠ b → DifferentiableAt ℂ F z := by
    intro z s1 s2 s3 s4 s5 s6
    have : F =ᶠ[𝓝 z] fun z => f z * exp (p z) := by
      filter_upwards [isOpen_ne.mem_nhds s5, isOpen_ne.mem_nhds s6] with w w1 w2 using F1 w w1 w2
    refine DifferentiableAt.congr_of_eventuallyEq ?_ this
    refine (df z s1 s2 s3 s4).mul (DifferentiableAt.cexp ?_)
    have q1 := sub_ne_zero.2 s5
    have q2 := sub_ne_zero.2 s6
    simp only [p]
    fun_prop (disch := assumption)
  let U : Set ℂ := Ioo (x - l) (x + l) ×ℂ Ioo 0 h
  have cU : closure U = Icc (x - l) (x + l) ×ℂ Icc 0 h := by
    rw [closure_reProdIm, closure_Ioo (by linarith), closure_Ioo hh.ne]
  have wa : ∀ z : ℂ, x - l ≤ z.re → z.re ≤ x + l → 0 ≤ z.im → z ≠ a → z ≠ b →
      ‖F z‖ ≤ ‖f z‖ * Real.exp (-(C / ‖z - a‖) - C / ‖z - b‖) := by
    intro z s1 s2 s3 s5 s6
    rw [F1 z s5 s6, norm_mul, norm_exp, rp]
    have := A1 z s1 s3 s5
    have := B1 z s2 s3 s6
    gcongr
    calc _ ≤ C * (-(1 / ‖z - a‖) + -(1 / ‖z - b‖)) := by gcongr
      _ = _ := by ring
  have corner : ∀ c : ℂ, (c = a ∨ c = b) → x - l ≤ c.re → c.re ≤ x + l → c.im = 0 →
      ContinuousWithinAt F (closure U) c := by
    intro c hc c1 c2 c3
    have Fc : F c = 0 := if_pos hc
    have fb := (df c c1 c2 c3.ge (by linarith)).continuousAt.norm.eventually (gt_mem_nhds (lt_add_one _))
    have t : Tendsto (fun z : ℂ => (‖f c‖ + 1) * Real.exp (-(C / ‖z - c‖))) (𝓝[≠] c) (𝓝 0) := by
      have t1 : Tendsto (fun z : ℂ => ‖z - c‖) (𝓝[≠] c) (𝓝[>] 0) := tendsto_norm_sub_self_nhdsNE c
      have t2 := (tendsto_inv_nhdsGT_zero.comp t1).const_mul_atTop hC
      simpa [div_eq_mul_inv, Function.comp_def] using (Real.tendsto_exp_neg_atTop_nhds_zero.comp t2).const_mul (‖f c‖ + 1)
    rw [ContinuousWithinAt, Fc]
    refine squeeze_zero_norm' (a := fun z => if z = c then 0 else (‖f c‖ + 1) * Real.exp (-(C / ‖z - c‖))) ?_ ?_
    · filter_upwards [mem_nhdsWithin_of_mem_nhds fb, self_mem_nhdsWithin] with z z1 z2
      rw [cU] at z2
      split_ifs with e
      · rw [e, Fc, norm_zero]
      · by_cases e2 : z = a ∨ z = b
        · have : F z = 0 := if_pos e2
          rw [this, norm_zero]; positivity
        · push_neg at e2
          refine (wa z z2.1.1 z2.1.2 z2.2.1 e2.1 e2.2).trans ?_
          have q1 : 0 ≤ C / ‖z - a‖ := by positivity
          have q2 : 0 ≤ C / ‖z - b‖ := by positivity
          refine mul_le_mul z1.le (Real.exp_le_exp.2 ?_) (Real.exp_pos _).le (by positivity)
          rcases hc with rfl | rfl <;> linarith
    · refine Tendsto.mono_left ?_ nhdsWithin_le_nhds
      rw [← nhdsNE_sup_pure, tendsto_sup]
      refine ⟨t.congr' ?_, ?_⟩
      · filter_upwards [self_mem_nhdsWithin] with z hz using (if_neg hz).symm
      · rw [tendsto_pure_left]; intro s hs; simpa using mem_of_mem_nhds hs
  have dc : DiffContOnCl ℂ F U := by
    constructor
    · intro z hz
      refine (dF z hz.1.1.le hz.1.2.le hz.2.1.le hz.2.2.le ?_ ?_).differentiableWithinAt
      · rintro rfl; have := hz.1.1; rw [are] at this; exact lt_irrefl _ this
      · rintro rfl; have := hz.1.2; rw [bre] at this; exact lt_irrefl _ this
    · intro z hz
      have hz' := hz
      rw [cU] at hz'
      by_cases s5 : z = a
      · exact corner z (Or.inl s5) hz'.1.1 hz'.1.2 (by rw [s5, aim])
      by_cases s6 : z = b
      · exact corner z (Or.inr s6) hz'.1.1 hz'.1.2 (by rw [s6, bim])
      exact (dF z hz'.1.1 hz'.1.2 hz'.2.1 hz'.2.2 s5 s6).continuousAt.continuousWithinAt
  have bU : Bornology.IsBounded U := (isBounded_Ioo _ _).reProdIm (isBounded_Ioo _ _)
  have fr : ∀ z ∈ frontier U, ‖F z‖ ≤ M := by
    intro z hz
    have z1 := frontier_subset_closure hz
    rw [cU] at z1
    have oU : IsOpen U := isOpen_Ioo.reProdIm isOpen_Ioo
    have z2 : z ∉ U := by rw [frontier, oU.interior_eq] at hz; exact hz.2
    obtain ⟨⟨s1, s2⟩, s3, s4⟩ := z1
    by_cases e2 : z = a ∨ z = b
    · have : F z = 0 := if_pos e2
      rw [this, norm_zero]; linarith
    push_neg at e2
    refine (wa z s1 s2 s3 e2.1 e2.2).trans ?_
    have q1 : 0 ≤ C / ‖z - a‖ := by positivity
    have q2 : 0 ≤ C / ‖z - b‖ := by positivity
    have w1 : Real.exp (-(C / ‖z - a‖) - C / ‖z - b‖) ≤ 1 := Real.exp_le_one_iff.2 (by linarith)
    rcases s3.eq_or_lt with e | s3'
    · calc _ ≤ M * 1 := mul_le_mul (h0 z s1 s2 e.symm) w1 (Real.exp_pos _).le (by linarith)
        _ = M := mul_one M
    have side : ∀ c : ℂ, ‖z - c‖ ^ 2 = z.im ^ 2 → C / z.im = C / ‖z - c‖ := by
      intro c hc
      rw [(pow_left_inj₀ (norm_nonneg _) s3 two_ne_zero).1 hc]
    by_cases t1 : z.re = x - l
    · calc _ ≤ Real.exp (C / z.im) * Real.exp (-(C / ‖z - a‖) - C / ‖z - b‖) := by gcongr; exact h1 z s1 s2 s3' s4
        _ ≤ 1 := by
          rw [← Real.exp_add, side a (by rw [na, t1]; ring)]; exact Real.exp_le_one_iff.2 (by linarith)
        _ ≤ M := hM1
    by_cases t2 : z.re = x + l
    · calc _ ≤ Real.exp (C / z.im) * Real.exp (-(C / ‖z - a‖) - C / ‖z - b‖) := by gcongr; exact h1 z s1 s2 s3' s4
        _ ≤ 1 := by
          rw [← Real.exp_add, side b (by rw [nb, t2]; ring)]; exact Real.exp_le_one_iff.2 (by linarith)
        _ ≤ M := hM1
    have t3 : z.im = h := by
      by_contra t3
      exact z2 ⟨⟨lt_of_le_of_ne s1 (Ne.symm t1), lt_of_le_of_ne s2 t2⟩, s3', lt_of_le_of_ne s4 t3⟩
    calc _ ≤ M * 1 := mul_le_mul ((h1 z s1 s2 s3' s4).trans (by rw [t3]; exact hM)) w1 (Real.exp_pos _).le (by linarith)
      _ = M := mul_one M
  have zr : (x + y * I : ℂ).re = x := by simp
  have zi : (x + y * I : ℂ).im = y := by simp
  have key := norm_le_of_forall_mem_frontier_norm_le bU dc fr (z := x + y * I) (by
    rw [cU]; exact ⟨by rw [mem_preimage, zr]; constructor <;> linarith, by rw [mem_preimage, zi]; exact ⟨y0, y1⟩⟩)
  have n1 : (x + y * I : ℂ) ≠ a := fun e => by have := congrArg re e; rw [zr, are] at this; linarith
  have n2 : (x + y * I : ℂ) ≠ b := fun e => by have := congrArg re e; rw [zr, bre] at this; linarith
  rw [F1 _ n1 n2, norm_mul, norm_exp, rp, na, nb, zr, zi] at key
  have q : (l + y) / (l ^ 2 + y ^ 2) ≤ 2 / l := by
    rw [div_le_div_iff₀ (by positivity) hl]; nlinarith [sq_nonneg y, mul_pos hl hl, sq_nonneg (l - y)]
  have e : -(4 * C / l) ≤ C * (-(x - (x - l) + y) / ((x - (x - l)) ^ 2 + y ^ 2) + -(x + l - x + y) / ((x + l - x) ^ 2 + y ^ 2)) := by
    have : C * (-(x - (x - l) + y) / ((x - (x - l)) ^ 2 + y ^ 2) + -(x + l - x + y) / ((x + l - x) ^ 2 + y ^ 2)) =
      -(2 * C * ((l + y) / (l ^ 2 + y ^ 2))) := by ring_nf
    rw [this, show 4 * C / l = 2 * C * (2 / l) by ring]
    gcongr
  have e2 := (mul_le_mul_of_nonneg_left (Real.exp_le_exp.2 e) (norm_nonneg (f (x + y * I)))).trans key
  rw [Real.exp_neg, ← div_eq_mul_inv, div_le_iff₀ (Real.exp_pos _)] at e2
  exact e2

end Complex.CuspGrowth
