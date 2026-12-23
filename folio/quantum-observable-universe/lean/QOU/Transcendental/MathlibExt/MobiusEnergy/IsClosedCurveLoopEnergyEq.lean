import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopDefs
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveNeOfMemIoo
import QOU.Transcendental.MathlibExt.MobiusEnergy.IsClosedCurveIntegrableIntegrand
import QOU.Transcendental.MathlibExt.MobiusEnergy.ChordRelatedSpeed
import QOU.Transcendental.MathlibExt.MobiusEnergy.DistCircle

/-!
# The Möbius energy of a rectifiable loop: `IsClosedCurve.loopEnergy_eq`

Archimedean step: T3 `IsClosedCurve.loopEnergy_eq`

-- Ref: [bryson-freedman-he-wang1993] Theorem A
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace ENNReal

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- For a curve of class `C²` and unit speed the energy of the loop is the energy of the closed curve. -/
theorem IsClosedCurve.loopEnergy_eq {p : ℝ} {γ : ℝ → E} (h : IsClosedCurve p γ) (h1 : ∀ t, ‖deriv γ t‖ = 1) :
    loopEnergy p γ = ENNReal.ofReal (energy p γ) := by
  have hp := h.pos
  have hlip : LipschitzWith 1 γ := lipschitzWith_of_nnnorm_deriv_le
    (fun t => (h.smooth.differentiable one_le_two).differentiableAt) fun t => by
      rw [← NNReal.coe_le_coe, coe_nnnorm, h1]; simp
  have hA (s : ℝ) : arcLength γ s = s := by
    rw [arcLength]; simp only [h1]; simp
  have hpt (t : ℝ) (ht : t ∈ Ioc 0 p) (s : ℝ) (hs : s ∈ Ioc 0 p) :
      0 ≤ integrand p γ t s ∧ loopIntegrand p γ t s = ENNReal.ofReal (integrand p γ t s) := by
    have key : s = t ∨ 0 < ‖γ s - γ t‖ ∧ ‖γ s - γ t‖ ≤ ‖((s - t : ℝ) : AddCircle p)‖ := by
      have aux {t s : ℝ} (hts : t < s) (hs : s < t + p) :
          0 < ‖γ s - γ t‖ ∧ ‖γ s - γ t‖ ≤ ‖((s - t : ℝ) : AddCircle p)‖ := by
        refine ⟨norm_pos_iff.2 (sub_ne_zero.2 (h.ne_of_mem_Ioo ⟨hts, hs⟩)), ?_⟩
        rw [dist_circle ⟨hts.le, hs.le⟩]
        have a1 := hlip.dist_le_mul s t
        have a2 := hlip.dist_le_mul s (t + p)
        rw [dist_eq_norm, Real.dist_eq, abs_of_pos (by linarith)] at a1
        rw [h.periodic, dist_eq_norm, Real.dist_eq, abs_of_neg (by linarith)] at a2
        simp only [NNReal.coe_one, one_mul] at a1 a2
        exact le_min a1 (by linarith)
      rcases lt_trichotomy s t with hlt | e | hlt
      · right
        have := aux hlt (by linarith [ht.2, hs.1])
        rwa [norm_sub_rev, ← neg_sub t s, AddCircle.coe_neg, norm_neg]
      · exact .inl e
      · exact .inr (aux hlt (by linarith [hs.2, ht.1]))
    rw [integrand, hA, hA, hA, h1, h1, mul_one, mul_one, loopIntegrand]
    rcases key with rfl | ⟨h2, h3⟩
    · simp
    · have h4 := h2.trans_le h3
      rw [one_div, one_div, ENNReal.ofReal_sub _ (by positivity), ENNReal.ofReal_inv_of_pos (by positivity),
        ENNReal.ofReal_inv_of_pos (by positivity)]
      exact ⟨sub_nonneg.2 (inv_anti₀ (by positivity) (pow_le_pow_left₀ h2.le h3 2)), rfl⟩
  have hi := h.integrable_integrand
  have hae : ∀ᵐ z ∂(volume.restrict (Ioc 0 p)).prod (volume.restrict (Ioc 0 p)), z ∈ Ioc 0 p ×ˢ Ioc 0 p := by
    rw [Measure.prod_restrict]
    exact ae_restrict_mem (measurableSet_Ioc.prod measurableSet_Ioc)
  rw [energy, intervalIntegral.integral_of_le hp.le]
  simp only [intervalIntegral.integral_of_le hp.le]
  have hI : ∫ x in Ioc 0 p, ∫ s in Ioc 0 p, integrand p γ x s = _ :=
    (integral_prod (Function.uncurry (integrand p γ)) hi).symm
  rw [hI, ofReal_integral_eq_lintegral_ofReal hi
    (hae.mono fun z hz => (hpt z.1 hz.1 z.2 hz.2).1), lintegral_prod _ hi.1.aemeasurable.ennreal_ofReal, loopEnergy]
  exact setLIntegral_congr_fun measurableSet_Ioc fun t ht => setLIntegral_congr_fun measurableSet_Ioc fun s hs =>
    (hpt t ht s hs).2

end MobiusEnergy
