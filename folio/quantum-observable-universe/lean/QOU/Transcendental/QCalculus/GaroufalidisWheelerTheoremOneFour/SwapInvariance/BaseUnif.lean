/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SwapInvariance.SplitIntegralEq

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `base_unif`

The state integral is compatible with the exchange of the periods.

Archimedean step: T3 `base_unif`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

/-- the parameters in the strip where the line of direction `i√τ` is good -/
theorem base_unif [Nonempty ι] {τ₀ : ℂ} (h0 : 0 < τ₀.re) (hi : τ₀.im = 0) :
    UnifDecay (P := StateParam ι) (fun _ => 0) (fun q => I * sqrtBranch q.2) (fun q => q.1.1) (fun q => q.1.2.1) (fun q => q.1.2.2) (fun q => q.2)
      (basePoint ι τ₀, τ₀) ∧ LineRegularTwo (I * sqrtBranch τ₀) ((basePoint ι τ₀, τ₀) : StateParam ι) := by
  have hs : τ₀ ∈ slitPlane := Or.inl h0
  have hτ0 := slitPlane_ne_zero hs
  have hb0 := sb_ne hs
  have hbp := sqrtBranch_re_pos hs
  have hbi := inv_sb_re_pos hs
  have hbb := sqrtBranch_mul_self τ₀
  obtain ⟨c1, c2⟩ := basePoint_card (ι := ι)
  set β := sqrtBranch τ₀ with hβ
  have hβa : ContinuousAt sqrtBranch τ₀ := (analyticAt_id.cpow analyticAt_const hs).continuousAt
  set H := β.re + (β⁻¹).re with hH
  have hH0 : 0 < H := by positivity
  have hdiv : ∀ x : ℝ, (((x : ℂ) * (1 + τ₀)) / β).re = x * H := fun x => by
    rw [show (x : ℂ) * (1 + τ₀) / β = (x : ℂ) * (β + β⁻¹) by rw [← hbb]; field_simp; ring, re_ofReal_mul, add_re]
  -- `Re √τ₀` is `√τ₀`, so `β` is real
  have hβim : β.im = 0 := by
    have h2 : (β * β).im = 0 := by rw [hbb, hi]
    rw [mul_im] at h2
    have : 2 * β.re * β.im = 0 := by linarith
    exact (mul_eq_zero.1 this).resolve_left (by positivity)
  have hβr : β = (β.re : ℂ) := Complex.ext rfl (by simpa using hβim)
  have hIdiv : ∀ x : ℂ, (I * β * x / τ₀).im = (x / β).re := fun x => by
    rw [show I * β * x / τ₀ = I * (x / β) by rw [← hbb]; field_simp, I_mul_im]
  have hlev : ∀ x : ℂ, (I * β * (starRingEnd ℂ) x).im = β.re * x.re := fun x => by
    rw [mul_assoc, I_mul_im, hβr, re_ofReal_mul, conj_re, ofReal_re]
  have hτr : (1 + τ₀).re = 1 + τ₀.re := by simp
  have ht : 0 < 1 + τ₀.re := by linarith
  -- numbers in the strip
  set ε := H / 16
  have hε : 0 < ε := by positivity
  obtain ⟨Y, hY⟩ := top_strip hs hε
  have key : ∀ x : StateParam ι → ℂ, ContinuousAt x (basePoint ι τ₀, τ₀) → 2 * ε < (x (basePoint ι τ₀, τ₀) / β).re → (x (basePoint ι τ₀, τ₀) / β).re + 2 * ε < H →
      ∃ S : ℝ, ∀ᶠ q : StateParam ι in 𝓝 (basePoint ι τ₀, τ₀), ∀ s : ℝ, S ≤ s → TopOK q.2 (s * (I * sqrtBranch q.2) + x q) := fun x hx h1 h2 => by
    have cτ : ContinuousAt (fun q : StateParam ι => sqrtBranch q.2) (basePoint ι τ₀, τ₀) := ContinuousAt.comp (g := sqrtBranch) hβa continuousAt_snd
    have c1 : ContinuousAt (fun q : StateParam ι => x q / sqrtBranch q.2) (basePoint ι τ₀, τ₀) := hx.div cτ hb0
    have c2 : ContinuousAt (fun q : StateParam ι => (sqrtBranch q.2).re + ((sqrtBranch q.2)⁻¹).re - (x q / sqrtBranch q.2).re) (basePoint ι τ₀, τ₀) :=
      ((continuous_re.continuousAt.comp cτ).add (continuous_re.continuousAt.comp (cτ.inv₀ hb0))).sub (continuous_re.continuousAt.comp c1)
    refine ⟨Y - (x (basePoint ι τ₀, τ₀) / β).im + 1, ?_⟩
    have e4 : ∀ᶠ q : StateParam ι in 𝓝 (basePoint ι τ₀, τ₀), sqrtBranch q.2 ≠ 0 := cτ.eventually_ne hb0
    filter_upwards [continuousAt_snd.eventually hY, (continuous_re.continuousAt.comp c1).eventually (lt_mem_nhds (show ε < _ by simp only [Function.comp]; linarith)),
      c2.eventually (lt_mem_nhds (show ε < _ by simp only; linarith)),
      (continuous_im.continuousAt.comp c1).eventually (lt_mem_nhds (sub_one_lt _)), e4] with q g1 g2 g3 g4 g5 s hs'
    have e1 : (s * (I * sqrtBranch q.2) + x q) / sqrtBranch q.2 = s * I + x q / sqrtBranch q.2 := by field_simp
    simp only [Function.comp] at g2 g4
    refine g1 _ ?_ ?_ ?_
    · rw [e1, add_re, re_ofReal_mul, I_re, mul_zero, zero_add]; exact g2.le
    · rw [e1, add_re, re_ofReal_mul, I_re, mul_zero, zero_add]; linarith
    · rw [e1, add_im, im_ofReal_mul, I_im, mul_one]; linarith
  have key2 : ∀ x : ι → StateParam ι → ℂ, (∀ i, ContinuousAt (x i) (basePoint ι τ₀, τ₀)) → (∀ i, 2 * ε < (x i (basePoint ι τ₀, τ₀) / β).re) →
      (∀ i, (x i (basePoint ι τ₀, τ₀) / β).re + 2 * ε < H) →
      ∃ S : ℝ, ∀ᶠ q : StateParam ι in 𝓝 (basePoint ι τ₀, τ₀), ∀ s : ℝ, S ≤ s → ∀ i, TopOK q.2 (s * (I * sqrtBranch q.2) + x i q) := fun x hx h1 h2 => by
    choose S hS using fun i => key (x i) (hx i) (h1 i) (h2 i)
    refine ⟨∑ i, |S i|, ?_⟩
    filter_upwards [eventually_all.2 hS] with u hu s hs i
    exact hu i s (((le_abs_self _).trans (Finset.single_le_sum (fun i _ => abs_nonneg (S i)) (Finset.mem_univ i))).trans hs)
  have hAs : ((basePoint ι τ₀).2.1 = fun _ => (((1 / 4 : ℝ) : ℂ) * (1 + τ₀))) := rfl
  have hBs : ((basePoint ι τ₀).2.2 = fun _ => (((1 / 4 + 1 / (8 * Fintype.card ι) : ℝ) : ℂ) * (1 + τ₀))) := rfl
  have hA1 : ∀ i, ((basePoint ι τ₀).2.1 i / β).re = 1 / 4 * H := fun i => by rw [hAs]; exact hdiv _
  have hB1 : ∀ i, ((basePoint ι τ₀).2.2 i / β).re = (1 / 4 + 1 / (8 * Fintype.card ι)) * H := fun i => by rw [hBs]; exact hdiv _
  have hC1 : ∀ x : ℂ, ((1 + τ₀ - x) / β).re = H - (x / β).re := fun x => by
    rw [sub_div, sub_re]; congr 1; have := hdiv 1; simpa using this
  have b1 : 2 * ε < 1 / 4 * H := by simp only [ε]; linarith
  have b2 : 1 / 4 * H + 2 * ε < H := by simp only [ε]; linarith
  have b3 : 2 * ε < (1 / 4 + 1 / (8 * Fintype.card ι)) * H := by have := mul_pos c1 hH0; linarith
  have b4 : (1 / 4 + 1 / (8 * Fintype.card ι)) * H + 2 * ε < H := by
    have := mul_le_mul_of_nonneg_right c2 hH0.le; simp only [ε]; linarith
  have coordA : ∀ i, ContinuousAt (fun q : StateParam ι => q.1.2.1 i) (basePoint ι τ₀, τ₀) := fun i => by fun_prop
  have coordB : ∀ i, ContinuousAt (fun q : StateParam ι => q.1.2.2 i) (basePoint ι τ₀, τ₀) := fun i => by fun_prop
  obtain ⟨S₁, h1⟩ := key2 (fun i q => q.1.2.1 i) coordA (fun i => by simp only [hA1]; exact b1) (fun i => by simp only [hA1]; exact b2)
  obtain ⟨S₂, h2⟩ := key2 (fun i q => q.1.2.2 i) coordB (fun i => by simp only [hB1]; exact b3) (fun i => by simp only [hB1]; exact b4)
  obtain ⟨S₃, h3⟩ := key2 (fun i q => 1 + q.2 - q.1.2.1 i) (fun i => by fun_prop) (fun i => by simp only [hC1, hA1]; linarith)
    (fun i => by simp only [hC1, hA1]; linarith)
  obtain ⟨S₄, h4⟩ := key2 (fun i q => 1 + q.2 - q.1.2.2 i) (fun i => by fun_prop) (fun i => by simp only [hC1, hB1]; linarith)
    (fun i => by simp only [hC1, hB1]; linarith)
  have hz1 : (I * β * (basePoint ι τ₀).1 / τ₀).im = 1 / 16 * H := by rw [hIdiv]; exact hdiv _
  have hw1 : (I * β * ((basePoint ι τ₀).1 + ∑ i, ((basePoint ι τ₀).2.1 i - (basePoint ι τ₀).2.2 i)) / τ₀).im = -(1 / 16 * H) := by
    rw [hIdiv, basePoint_sum, neg_div, neg_re, hdiv]
  constructor
  · refine decay (P := StateParam ι) (c := fun _ => 0) (d := fun q => I * sqrtBranch q.2) (z := fun q => q.1.1) (A := fun q => q.1.2.1)
      (B := fun q => q.1.2.2) (T := fun q => q.2) hs (by fun_prop) (by fun_prop) continuousAt_const
      (continuousAt_const.mul (ContinuousAt.comp (g := sqrtBranch) hβa continuousAt_snd)) coordA coordB (fun s i => ⟨?_, ?_⟩) ⟨max S₁ S₂, ?_⟩ ⟨max S₃ S₄, ?_⟩ ?_ ?_
    · refine not_cone_of_re hs ?_
      simp only
      rw [show (0 + (s : ℂ) * (I * β) + (basePoint ι τ₀).2.1 i) / β = s * I + (basePoint ι τ₀).2.1 i / β by field_simp; ring, add_re, hA1]
      simp; positivity
    · refine not_cone_of_re hs ?_
      simp only
      rw [show (1 + τ₀ - (0 + (s : ℂ) * (I * β) + (basePoint ι τ₀).2.2 i)) / β = -(s * I) + (1 + τ₀ - (basePoint ι τ₀).2.2 i) / β by field_simp; ring, add_re, hC1, hB1,
        neg_re, re_ofReal_mul, I_re, mul_zero, neg_zero, zero_add]
      linarith
    · filter_upwards [h1, h2] with q g1 g2 s hs' i
      rw [zero_add]
      exact ⟨g1 s ((le_max_left _ _).trans hs') i, g2 s ((le_max_right _ _).trans hs') i⟩
    · filter_upwards [h3, h4] with q g3 g4 s hs' i
      have e3 := g3 (-s) ((le_max_left _ _).trans (le_neg.1 hs')) i
      have e4 := g4 (-s) ((le_max_right _ _).trans (le_neg.1 hs')) i
      refine ⟨?_, ?_⟩
      · convert e3 using 1; push_cast; ring
      · convert e4 using 1; push_cast; ring
    · simp only; rw [hz1]; positivity
    · simp only; rw [hw1]; have : 0 < 1 / 16 * H := by positivity
      linarith
  · refine ⟨?_, ?_, ?_, ?_, fun i => ?_, fun i => ?_⟩
    · rw [I_mul_im]; exact hbp
    · have := hIdiv 1; rw [mul_one, one_div] at this; simp only; rw [this]; exact hbi
    · simp only; rw [hz1]; positivity
    · simp only; rw [hw1]; have : 0 < 1 / 16 * H := by positivity
      linarith
    · simp only; rw [hlev, hAs, re_ofReal_mul, hτr]; positivity
    · simp only; rw [hlev, hlev, hBs, re_ofReal_mul, hτr]
      refine mul_lt_mul_of_pos_left ?_ hbp
      nlinarith

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
