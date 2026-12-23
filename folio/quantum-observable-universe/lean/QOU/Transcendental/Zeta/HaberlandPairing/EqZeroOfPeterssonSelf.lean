import QOU.Transcendental.MathlibExt.UpperPrimitive.ArcGe
import QOU.Transcendental.MathlibExt.UpperPrimitive.ContinuousPt
import QOU.Transcendental.MathlibExt.UpperPrimitive.IsOpenUpper
import QOU.Transcendental.MathlibExt.UpperPrimitive.PtIm
import QOU.Transcendental.MathlibExt.UpperPrimitive.PtRe
import QOU.Transcendental.MathlibExt.UpperPrimitive.SetIntegralDomain
import QOU.Transcendental.Zeta.HaberlandPairing.EqZeroOfOdd
import QOU.Transcendental.Zeta.HaberlandPairing.IntegrableOnPetersson
import QOU.Transcendental.Zeta.HaberlandPairing
import Mathlib.Analysis.Analytic.Uniqueness
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.MeasureTheory.Measure.OpenPos
import Mathlib.Analysis.Complex.Convex

/-!
# The Petersson product is definite

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 eq_zero_of_petersson_self
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Haberland
open Complex MeasureTheory Set Filter Topology ComplexConjugate Polynomial PeriodPolynomial
open UpperPrimitive

variable {w : ℕ} {f g : ℂ → ℂ}

/-- **The Petersson product is definite.** -/
theorem eq_zero_of_petersson_self {k : ℕ} (hk : k ≠ 0) (hf : IsLevelOneCuspForm k f)
    (h0 : petersson k f f = 0) {z : ℂ} (hz : 0 < z.im) : f z = 0 := by
  rcases Nat.even_or_odd k with he | ho
  swap
  · exact eq_zero_of_odd ho hf hz
  obtain ⟨w, rfl⟩ : ∃ w, k = w + 2 := ⟨k - 2, by rcases he with ⟨m, rfl⟩; omega⟩
  have hw : Even w := (Nat.even_add.mp he).mpr even_two
  set G : ℝ × ℝ → ℝ := fun p => normSq (f (pt p.1 p.2)) * (pt p.1 p.2).im ^ w
  have hG : ∀ p : ℝ × ℝ, f (pt p.1 p.2) * conj (f (pt p.1 p.2)) * (((pt p.1 p.2).im ^ w : ℝ) : ℂ)
      = (G p : ℂ) := fun p => by rw [mul_conj, ← ofReal_mul]
  have hi := integrableOn_petersson hw hf hf
  simp only [hG] at hi
  have hi' : IntegrableOn G (Icc (-(1 / 2)) (1 / 2) ×ˢ Ioi 0) := by simpa using hi.re
  rw [petersson, fundamentalDomain, setIntegral_domain] at h0
  simp only [Nat.add_sub_cancel, hG, integral_complex_ofReal, ofReal_eq_zero] at h0
  have hm : MeasurableSet (Icc (-(1 / 2) : ℝ) (1 / 2) ×ˢ Ioi (0 : ℝ)) :=
    measurableSet_Icc.prod measurableSet_Ioi
  have hpos : ∀ p ∈ Icc (-(1 / 2) : ℝ) (1 / 2) ×ˢ Ioi (0 : ℝ), 0 < (pt p.1 p.2).im := fun p hp => by
    rw [pt_im]; linarith [arc_ge hp.1, show (0 : ℝ) < p.2 from hp.2]
  have hae := (setIntegral_eq_zero_iff_of_nonneg_ae (by
    filter_upwards [ae_restrict_mem hm] with p hp
    exact mul_nonneg (normSq_nonneg _) (pow_nonneg (hpos p hp).le _)) hi').mp h0
  have hsub : Ioo (-(1 / 2) : ℝ) (1 / 2) ×ˢ Ioi (0 : ℝ) ⊆ Icc (-(1 / 2)) (1 / 2) ×ˢ Ioi 0 :=
    prod_mono Ioo_subset_Icc_self le_rfl
  have hc : ContinuousOn G (Ioo (-(1 / 2) : ℝ) (1 / 2) ×ˢ Ioi (0 : ℝ)) :=
    (continuous_normSq.comp_continuousOn (hf.1.continuousOn.comp continuous_pt.continuousOn
      fun p hp => hpos p (hsub hp))).mul
      ((continuous_im.comp continuous_pt).pow w).continuousOn
  have hz0 := Measure.eqOn_open_of_ae_eq (ae_restrict_of_ae_restrict_of_subset hsub hae)
    (isOpen_Ioo.prod isOpen_Ioi) hc continuousOn_const
  have hnear : ∀ᶠ z in 𝓝 (2 * I), f z = 0 := by
    have ho : IsOpen {z : ℂ | -(1 / 2) < z.re ∧ z.re < 1 / 2 ∧ 1 < z.im} :=
      (isOpen_lt continuous_const continuous_re).inter
        ((isOpen_lt continuous_re continuous_const).inter (isOpen_lt continuous_const continuous_im))
    filter_upwards [ho.mem_nhds (by norm_num : (2 * I : ℂ) ∈ _)] with z hz
    have ha : arc z.re ≤ 1 := by
      rw [arc]; exact Real.sqrt_le_one.mpr (by nlinarith [sq_nonneg z.re])
    have hp : (z.re, z.im - arc z.re) ∈ Ioo (-(1 / 2) : ℝ) (1 / 2) ×ˢ Ioi (0 : ℝ) :=
      ⟨⟨hz.1, hz.2.1⟩, by simp only [mem_Ioi]; linarith [hz.2.2]⟩
    have h2 := hz0 hp
    have e : pt z.re (z.im - arc z.re) = z := Complex.ext (pt_re _ _) (by rw [pt_im]; ring)
    simp only [G, e, Pi.zero_apply, mul_eq_zero, map_eq_zero, normSq_eq_zero] at h2
    exact h2.resolve_right (pow_ne_zero w (by linarith [hz.2.2] : (0 : ℝ) < z.im).ne')
  exact (hf.1.analyticOnNhd isOpen_upper).eqOn_zero_of_preconnected_of_eventuallyEq_zero
    (convex_halfSpace_im_gt 0).isPreconnected (show 2 * I ∈ {z : ℂ | 0 < z.im} by simp) hnear hz

end QOU.Transcendental.Zeta.Haberland
