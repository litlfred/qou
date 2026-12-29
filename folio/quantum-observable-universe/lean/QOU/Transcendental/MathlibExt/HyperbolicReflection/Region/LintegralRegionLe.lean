import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.MeasureTheory.Measure.Lebesgue.Complex
import Mathlib.MeasureTheory.Measure.Prod
import Mathlib.Analysis.SpecialFunctions.Trigonometric.InverseDeriv
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Region.LintegralEqSub

/-!
# The area between two geodesics over an interval

Archimedean step: T3 `lintegral_region_le`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open MeasureTheory

/-- The hyperbolic area of the part of a vertical strip above one circle and below another. -/
theorem lintegral_region_le {c₁ R₁ c₂ R₂ X : ℝ} (hR₁ : 0 < R₁) (hR₂ : 0 < R₂) (hX : 0 ≤ X)
    (h1 : ∀ x ∈ Set.Icc 0 X, |x - c₁| < R₁) (h2 : ∀ x ∈ Set.Icc 0 X, |x - c₂| < R₂)
    (h12 : ∀ x ∈ Set.Icc 0 X, R₁ ^ 2 - (x - c₁) ^ 2 ≤ R₂ ^ 2 - (x - c₂) ^ 2) {S : Set ℂ}
    (hS : ∀ z ∈ S, (0 ≤ z.re ∧ z.re ≤ X) ∧ 0 < z.im ∧ R₁ ^ 2 ≤ (z.re - c₁) ^ 2 + z.im ^ 2 ∧
      (z.re - c₂) ^ 2 + z.im ^ 2 ≤ R₂ ^ 2) :
    ∫⁻ z in S, ENNReal.ofReal ((z.im ^ 2)⁻¹) ≤ ENNReal.ofReal
      ((Real.arcsin ((X - c₁) / R₁) - Real.arcsin ((X - c₂) / R₂)) -
        (Real.arcsin ((0 - c₁) / R₁) - Real.arcsin ((0 - c₂) / R₂))) := by
  let y₁ : ℝ → ℝ := fun x => Real.sqrt (R₁ ^ 2 - (x - c₁) ^ 2)
  let y₂ : ℝ → ℝ := fun x => Real.sqrt (R₂ ^ 2 - (x - c₂) ^ 2)
  have hy₁ : Continuous y₁ := by fun_prop
  have hy₂ : Continuous y₂ := by fun_prop
  have pos : ∀ {c R x : ℝ}, |x - c| < R → 0 < R ^ 2 - (x - c) ^ 2 := by
    intro c R x h
    have := sq_lt_sq' (abs_lt.1 h).1 (abs_lt.1 h).2
    linarith
  let G : Set (ℝ × ℝ) := {p | p.1 ∈ Set.Icc 0 X ∧ y₁ p.1 ≤ p.2 ∧ p.2 ≤ y₂ p.1}
  have hG : MeasurableSet G := by
    refine IsClosed.measurableSet ?_
    refine (isClosed_Icc.preimage continuous_fst).inter
      ((isClosed_le (hy₁.comp continuous_fst) continuous_snd).inter
        (isClosed_le continuous_snd (hy₂.comp continuous_fst)))
  have hSG : S ⊆ Complex.measurableEquivRealProd ⁻¹' G := by
    intro z hz
    obtain ⟨h3, h4, h5, h6⟩ := hS z hz
    refine ⟨h3, ?_, ?_⟩
    · exact Real.sqrt_le_iff.2 ⟨h4.le, by
        change R₁ ^ 2 - (z.re - c₁) ^ 2 ≤ z.im ^ 2; linarith⟩
    · refine Real.le_sqrt_of_sq_le ?_
      change z.im ^ 2 ≤ R₂ ^ 2 - (z.re - c₂) ^ 2; linarith
  have e1 : ∫⁻ z in Complex.measurableEquivRealProd ⁻¹' G, ENNReal.ofReal ((z.im ^ 2)⁻¹) =
      ∫⁻ p in G, ENNReal.ofReal ((p.2 ^ 2)⁻¹) :=
    Complex.volume_preserving_equiv_real_prod.setLIntegral_comp_preimage_emb
      Complex.measurableEquivRealProd.measurableEmbedding
      (fun p : ℝ × ℝ => ENNReal.ofReal ((p.2 ^ 2)⁻¹)) G
  have hm : Measurable fun p : ℝ × ℝ => ENNReal.ofReal ((p.2 ^ 2)⁻¹) :=
    ENNReal.measurable_ofReal.comp (measurable_snd.pow_const 2).inv
  have e2 : ∫⁻ p in G, ENNReal.ofReal ((p.2 ^ 2)⁻¹) = ∫⁻ x in Set.Icc 0 X,
      ENNReal.ofReal ((y₁ x)⁻¹ - (y₂ x)⁻¹) := by
    rw [← lintegral_indicator hG, Measure.volume_eq_prod, lintegral_prod _
      (hm.indicator hG).aemeasurable, ← lintegral_indicator measurableSet_Icc]
    refine lintegral_congr fun x => ?_
    by_cases hx : x ∈ Set.Icc 0 X
    · have p1 : 0 < y₁ x := Real.sqrt_pos.2 (pos (h1 x hx))
      have p2 : y₁ x ≤ y₂ x := Real.sqrt_le_sqrt (h12 x hx)
      rw [Set.indicator_of_mem hx]
      have e3 : (fun y => G.indicator (fun p : ℝ × ℝ => ENNReal.ofReal ((p.2 ^ 2)⁻¹)) (x, y)) =
          (Set.Icc (y₁ x) (y₂ x)).indicator fun y => ENNReal.ofReal ((y ^ 2)⁻¹) := by
        ext1 y
        by_cases hy : y ∈ Set.Icc (y₁ x) (y₂ x)
        · rw [Set.indicator_of_mem hy, Set.indicator_of_mem (show (x, y) ∈ G from ⟨hx, hy⟩)]
        · rw [Set.indicator_of_notMem hy, Set.indicator_of_notMem fun h => hy h.2]
      rw [e3, lintegral_indicator measurableSet_Icc, lintegral_eq_sub (F := fun y => -y⁻¹) p2]
      · congr 1; ring
      · intro y hy
        have := (hasDerivAt_inv (p1.trans_le hy.1).ne').neg
        rwa [neg_neg] at this
      · exact ContinuousOn.inv₀ (by fun_prop) fun y hy => (pow_pos (p1.trans_le hy.1) 2).ne'
      · intro y _; positivity
    · rw [Set.indicator_of_notMem hx]
      have : (fun y => G.indicator (fun p : ℝ × ℝ => ENNReal.ofReal ((p.2 ^ 2)⁻¹)) (x, y)) = 0 := by
        ext1 y
        exact Set.indicator_of_notMem (fun h => hx h.1) _
      exact (lintegral_congr fun y => congrFun this y).trans lintegral_zero
  have hd : ∀ {c R x : ℝ}, 0 < R → |x - c| < R →
      HasDerivAt (fun x => Real.arcsin ((x - c) / R)) (Real.sqrt (R ^ 2 - (x - c) ^ 2))⁻¹ x := by
    intro c R x hR hx
    have hb := abs_lt.1 hx
    have b1 : (x - c) / R ≠ -1 := by rw [Ne, div_eq_iff hR.ne']; intro h; linarith
    have b2 : (x - c) / R ≠ 1 := by rw [Ne, div_eq_iff hR.ne']; intro h; linarith
    have h3 := (Real.hasDerivAt_arcsin b1 b2).comp x (((hasDerivAt_id x).sub_const c).div_const R)
    refine h3.congr_deriv ?_
    symm
    have h4 : 1 - ((x - c) / R) ^ 2 = (R ^ 2 - (x - c) ^ 2) / R ^ 2 := by field_simp
    have h5 := Real.sqrt_pos.2 (pos hx)
    rw [h4, Real.sqrt_div (pos hx).le, Real.sqrt_sq hR.le]
    field_simp
  calc ∫⁻ z in S, ENNReal.ofReal ((z.im ^ 2)⁻¹)
      ≤ ∫⁻ z in Complex.measurableEquivRealProd ⁻¹' G, ENNReal.ofReal ((z.im ^ 2)⁻¹) :=
        lintegral_mono_set hSG
    _ = _ := by
      rw [e1, e2, lintegral_eq_sub (F := fun x => Real.arcsin ((x - c₁) / R₁) -
        Real.arcsin ((x - c₂) / R₂)) hX]
      · intro x hx; exact (hd hR₁ (h1 x hx)).sub (hd hR₂ (h2 x hx))
      · refine ContinuousOn.sub ?_ ?_
        · exact hy₁.continuousOn.inv₀ fun x hx => (Real.sqrt_pos.2 (pos (h1 x hx))).ne'
        · exact hy₂.continuousOn.inv₀ fun x hx => (Real.sqrt_pos.2 (pos (h2 x hx))).ne'
      · intro x hx
        exact sub_nonneg.2 (inv_anti₀ (Real.sqrt_pos.2 (pos (h1 x hx)))
          (Real.sqrt_le_sqrt (h12 x hx)))

end MathlibExt.UpperHalfPlaneWall
