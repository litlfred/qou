import QOU.Transcendental.MathlibExt.LaplaceTest.IntegrableMulExp
import Mathlib.Analysis.MellinTransform
import Mathlib.MeasureTheory.Function.JacobianOneDim
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-!
# Mellin transforms are Laplace transforms

The converse of `LaplaceTest.exists_mellin_eq`: a test function `g` on the half line goes to
`g(exp u)` on the line.

Step of Weil's criterion, `QOU.Transcendental.Zeta.WeilPositivity.RhIffWeilPositivity`.

Archimedean step: T3 isLaplace_mellin
-/

set_option autoImplicit false

namespace LaplaceTest

open MeasureTheory Set Filter Topology Complex

/-- The Mellin transform of a smooth function with compact support in `(0, ∞)` is a two-sided
Laplace transform. -/
theorem isLaplace_mellin {g : ℝ → ℂ} (h1 : ContDiff ℝ (⊤ : ℕ∞) g) (h2 : HasCompactSupport g)
    (h3 : tsupport g ⊆ Ioi 0) : IsLaplace (mellin g) := by
  have hK : IsCompact (Real.log '' tsupport g) := h2.isCompact.image_of_continuousOn
    (Real.continuousOn_log.mono fun x hx => (ne_of_gt (h3 hx) : x ≠ 0))
  refine ⟨fun u => g (Real.exp u), h1.comp Real.contDiff_exp,
    HasCompactSupport.intro hK fun u hu => ?_, fun s => ?_⟩
  · by_contra h
    exact hu ⟨Real.exp u, subset_tsupport _ h, Real.log_exp u⟩
  · have himg : Ioi (0 : ℝ) = Real.exp '' univ := by rw [image_univ, Real.range_exp]
    rw [mellin, himg, integral_image_eq_integral_abs_deriv_smul MeasurableSet.univ
      (fun x _ => (Real.hasDerivAt_exp x).hasDerivWithinAt) Real.exp_injective.injOn,
      setIntegral_univ]
    refine integral_congr_ae (Eventually.of_forall fun u => ?_)
    have hu : (0 : ℝ) < Real.exp u := Real.exp_pos u
    have hne : ((Real.exp u : ℝ) : ℂ) ≠ 0 := by exact_mod_cast hu.ne'
    simp only [abs_of_pos hu, real_smul, smul_eq_mul]
    rw [cpow_sub _ _ hne, cpow_one, cpow_def_of_ne_zero hne, ← ofReal_log hu.le, Real.log_exp]
    field_simp

end LaplaceTest
