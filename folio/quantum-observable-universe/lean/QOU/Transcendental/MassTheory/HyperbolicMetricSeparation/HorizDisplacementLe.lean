import QOU.Transcendental.MassTheory.HyperbolicMetricSeparation.HeightLe

/-!
# `HyperbolicMetricSeparation`, step 7 of 10: `horizDisplacement_le`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetricSeparation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicMetricSeparation.lean`.

Archimedean step: T3 horizDisplacement_le
-/

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal

/-- **Horizontal displacement bound.**  On a finite-length admissible path, for any
coordinate `i`, `|y i − x i| ≤ (x₂ · e^L) · L` with `L = realLen γ`.  The height
ceiling `height_le` dominates the coordinate derivative by `(x₂ e^L)·g`, and the
FTC on coordinate `i` turns the displacement into `∫ (γ' )i`. -/
theorem horizDisplacement_le {γ : ℝ → E} {x y : E} (hγ : AdmissiblePath γ x y)
    (hL : pathLenH γ 0 1 ≠ ∞) (i : Fin 3) :
    |(y) i - (x) i| ≤ (x) 2 * Real.exp (realLen γ) * realLen γ := by
  set g : ℝ → ℝ := speedFn γ with hg
  set C : ℝ := (x) 2 * Real.exp (realLen γ) with hC
  have hx2 : 0 < (x) 2 := by have := hγ.mem 0 ⟨le_refl _, by norm_num⟩; rwa [hγ.source] at this
  have hCpos : 0 < C := mul_pos hx2 (Real.exp_pos _)
  have hgint : IntegrableOn g (Set.Icc (0:ℝ) 1) := speedFn_integrableOn hγ hL
  have hgintIoc : IntegrableOn g (Set.Ioc (0:ℝ) 1) := hgint.mono_set Set.Ioc_subset_Icc_self
  -- the coordinate derivative d/dt (γ t) i
  set di : ℝ → ℝ := fun t => (deriv γ t) i with hdi
  have hdiAesm : AEStronglyMeasurable di (volume.restrict (Set.Icc (0:ℝ) 1)) :=
    (((coordCLM i).measurable.comp (measurable_deriv γ)).aestronglyMeasurable)
  -- pointwise domination: |di t| ≤ C · g t  on Icc
  have hdom : ∀ t ∈ Set.Icc (0:ℝ) 1, ‖di t‖ ≤ (fun t => C * g t) t := by
    intro t ht
    have hz : 0 < (γ t) 2 := hγ.mem t ht
    have hcoord : |(deriv γ t) i| ≤ ‖deriv γ t‖ := abs_coord_le_norm _ i
    have hgz : g t * (γ t) 2 = ‖deriv γ t‖ := by
      rw [hg, speedFn, div_mul_cancel₀ _ (ne_of_gt hz)]
    have hzle : (γ t) 2 ≤ C := by rw [hC]; exact height_le hγ hL ht
    have hgnn : 0 ≤ g t := speedFn_nonneg hγ ht
    calc ‖di t‖ = |(deriv γ t) i| := by rw [hdi, Real.norm_eq_abs]
      _ ≤ ‖deriv γ t‖ := hcoord
      _ = g t * (γ t) 2 := hgz.symm
      _ ≤ g t * C := by apply mul_le_mul_of_nonneg_left hzle hgnn
      _ = C * g t := by ring
  have hCgint : IntegrableOn (fun t => C * g t) (Set.Icc (0:ℝ) 1) := hgint.const_mul C
  have hdiint : IntegrableOn di (Set.Icc (0:ℝ) 1) :=
    Integrable.mono' hCgint hdiAesm
      ((ae_restrict_iff' measurableSet_Icc).mpr (ae_of_all _ hdom))
  have hdiintIoc : IntegrableOn di (Set.Ioc (0:ℝ) 1) := hdiint.mono_set Set.Ioc_subset_Icc_self
  -- FTC on coordinate i: ∫_0^1 di = (γ · i) 1 - (γ · i) 0 = y i - x i
  have hderiv : ∀ t ∈ Set.uIcc (0:ℝ) 1, HasDerivAt (fun s => (γ s) i) (di t) t := by
    intro t ht
    rw [Set.uIcc_of_le (by norm_num)] at ht
    exact deriv_coord (hγ.diff t ht) i
  have hii : IntervalIntegrable di volume 0 1 := by
    rw [intervalIntegrable_iff_integrableOn_Icc_of_le (by norm_num)]; exact hdiint
  have hftc : ∫ t in (0:ℝ)..1, di t = (γ 1) i - (γ 0) i :=
    intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv hii
  have hIoc : ∫ t in (0:ℝ)..1, di t = ∫ t in Set.Ioc (0:ℝ) 1, di t :=
    intervalIntegral.integral_of_le (by norm_num)
  -- assemble the bound
  have hyx : (y) i - (x) i = ∫ t in Set.Ioc (0:ℝ) 1, di t := by
    rw [← hIoc, hftc, hγ.target, hγ.source]
  rw [hyx, ← Real.norm_eq_abs]
  calc ‖∫ t in Set.Ioc (0:ℝ) 1, di t‖ ≤ ∫ t in Set.Ioc (0:ℝ) 1, ‖di t‖ :=
        norm_integral_le_integral_norm _
    _ ≤ ∫ t in Set.Ioc (0:ℝ) 1, C * g t := by
        refine setIntegral_mono_on hdiintIoc.norm (hgintIoc.const_mul C) measurableSet_Ioc
          (fun t ht => hdom t (Set.Ioc_subset_Icc_self ht))
    _ = C * ∫ t in Set.Ioc (0:ℝ) 1, g t := integral_const_mul C g
    _ = C * realLen γ := by rw [← realLen_eq_integral hγ hL]
    _ = (x) 2 * Real.exp (realLen γ) * realLen γ := by rw [hC]

/-! ### Horizontal separation, and `dH` as a certified metric -/

end QOU.Archimedean.HyperbolicMetric
