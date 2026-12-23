import QOU.Transcendental.MathlibExt.LaplaceTest.IntegrableMulExp
import Mathlib.Analysis.MellinTransform
import Mathlib.MeasureTheory.Function.JacobianOneDim
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-!
# Laplace transforms are Mellin transforms

Step of Weil's criterion, `QOU.Transcendental.Zeta.WeilPositivity.RhIffWeilPositivity`.

Archimedean step: T3 exists_mellin_eq
-/

set_option autoImplicit false

namespace LaplaceTest

open MeasureTheory Set Filter Topology Complex

/-- **A two-sided Laplace transform is a Mellin transform**, under `x = exp u`: the test function `φ` on the line goes to `φ(log x)` on the half line. -/
theorem exists_mellin_eq {φ : ℝ → ℂ} (h1 : ContDiff ℝ (⊤ : ℕ∞) φ) (h2 : HasCompactSupport φ) :
    ∃ g : ℝ → ℂ, (ContDiff ℝ (⊤ : ℕ∞) g ∧ HasCompactSupport g ∧ tsupport g ⊆ Ioi 0) ∧
      ∀ s, mellin g s = ∫ u : ℝ, φ u * cexp (s * u) := by
  set K : Set ℝ := Real.exp '' tsupport φ with hK
  have hKc : IsCompact K := h2.isCompact.image Real.continuous_exp
  have hK0 : K ⊆ Ioi 0 := by rintro _ ⟨u, -, rfl⟩; exact Real.exp_pos u
  set g : ℝ → ℂ := (Ioi 0).indicator fun x => φ (Real.log x) with hg
  have hsupp : Function.support g ⊆ K := by
    intro x hx
    have hx0 : x ∈ Ioi (0 : ℝ) := by by_contra h; exact hx (indicator_of_notMem h _)
    refine ⟨Real.log x, subset_tsupport _ ?_, Real.exp_log hx0⟩
    have : φ (Real.log x) ≠ 0 := by rwa [Function.mem_support, hg, indicator_of_mem hx0] at hx
    exact this
  have hts : tsupport g ⊆ K := closure_minimal hsupp hKc.isClosed
  refine ⟨g, ⟨contDiff_iff_contDiffAt.mpr fun x => ?_, hKc.of_isClosed_subset
    (isClosed_tsupport g) hts, hts.trans hK0⟩, fun s => ?_⟩
  · rcases lt_or_ge 0 x with hx | hx
    · refine (h1.contDiffAt.comp x (Real.contDiffAt_log.mpr hx.ne')).congr_of_eventuallyEq ?_
      filter_upwards [Ioi_mem_nhds hx] with y hy
      simp [g, indicator_of_mem hy]
    · have hxK : x ∉ K := fun h => absurd (hK0 h) (not_lt.mpr hx)
      refine contDiffAt_const (c := (0 : ℂ)) |>.congr_of_eventuallyEq ?_
      filter_upwards [hKc.isClosed.isOpen_compl.mem_nhds hxK] with y hy
      by_contra h
      exact hy (hsupp h)
  · have himg : Ioi (0 : ℝ) = Real.exp '' univ := by rw [image_univ, Real.range_exp]
    rw [mellin, himg, integral_image_eq_integral_abs_deriv_smul MeasurableSet.univ
      (fun x _ => (Real.hasDerivAt_exp x).hasDerivWithinAt) Real.exp_injective.injOn,
      setIntegral_univ]
    refine integral_congr_ae (Eventually.of_forall fun u => ?_)
    have hu : (0 : ℝ) < Real.exp u := Real.exp_pos u
    have hne : ((Real.exp u : ℝ) : ℂ) ≠ 0 := by exact_mod_cast hu.ne'
    simp only [g, indicator_of_mem (mem_Ioi.mpr hu), Real.log_exp, abs_of_pos hu, real_smul,
      smul_eq_mul]
    rw [cpow_sub _ _ hne, cpow_one, cpow_def_of_ne_zero hne, ← ofReal_log hu.le, Real.log_exp]
    field_simp

end LaplaceTest
