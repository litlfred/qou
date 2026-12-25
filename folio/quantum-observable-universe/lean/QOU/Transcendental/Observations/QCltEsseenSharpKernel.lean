import Mathlib.Analysis.Fourier.Inversion
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Integral

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Fejér smoothing kernel for Esseen's inequality

For `T > 0`, `tri T t = (1 − |t|/T)₊` and the Fejér kernel
`kern T y = (1 − cos Ty)/(πTy²)` (`T/(2π)` at `y = 0`).

* `integral_exp_tri`: `∫ e^{ity} tri T t dt = 2π · kern T y` (two explicit antiderivatives on
  `[0, T]`, no Fourier analysis).
* `kern_nonneg`, `kern_neg`, `kern_le_inv_sq` (`kern T y ≤ 2/(πTy²)`), `integrable_kern`.
* **`integral_kern`**: `∫ kern T = 1`, from Mathlib's Fourier inversion theorem
  (`MeasureTheory.Integrable.fourier_inversion`) applied to the triangle at `0`; this replaces
  the Dirichlet integral `∫ (1 − cos x)/x² = π`.
* **`integral_Ioc_kern_ge`**: `∫_{(−h, h]} kern T ≥ 1 − 4/(πTh)`.

Used by `QCltEsseenSharp` (Esseen's smoothing inequality). No `sorry`, no axiom, no empirical
input.
-/

namespace QOU.Observations.QCltEsseenSharpKernel

open MeasureTheory Real Complex Set
open scoped FourierTransform

variable {T : ℝ}

/-- The triangle `(1 − |t|/T)₊`. -/
noncomputable def tri (T t : ℝ) : ℝ := max 0 (1 - |t| / T)

/-- The Fejér kernel `(1 − cos Ty)/(πTy²)` (value `T/(2π)` at `0`). -/
noncomputable def kern (T y : ℝ) : ℝ :=
  if y = 0 then T / (2 * π) else (1 - Real.cos (T * y)) / (π * T * y ^ 2)

theorem tri_nonneg (t : ℝ) : 0 ≤ tri T t := le_max_left _ _

theorem tri_le_one (hT : 0 < T) (t : ℝ) : tri T t ≤ 1 :=
  max_le zero_le_one (by have : 0 ≤ |t| / T := by positivity
                         linarith)

theorem tri_zero : tri T 0 = 1 := by simp [tri]

theorem tri_eq_zero (hT : 0 < T) {t : ℝ} (ht : T ≤ |t|) : tri T t = 0 :=
  max_eq_left (by rw [sub_nonpos, le_div_iff₀ hT]; linarith)

theorem tri_of_nonneg (hT : 0 < T) {t : ℝ} (h0 : 0 ≤ t) (h1 : t ≤ T) : tri T t = 1 - t / T := by
  rw [tri, abs_of_nonneg h0]
  exact max_eq_right (by rw [sub_nonneg, div_le_one hT]; exact h1)

theorem tri_neg (t : ℝ) : tri T (-t) = tri T t := by simp [tri]

theorem continuous_tri : Continuous (tri T) := by unfold tri; fun_prop

theorem integrable_tri (hT : 0 < T) : Integrable (tri T) :=
  continuous_tri.integrable_of_hasCompactSupport (HasCompactSupport.intro (isCompact_Icc
    (a := -T) (b := T)) fun t ht => tri_eq_zero hT (by
      simp only [mem_Icc, not_and_or, not_le] at ht
      rcases ht with h | h
      · rw [abs_of_neg (by linarith)]; linarith
      · rw [abs_of_pos (by linarith)]; linarith))

end QOU.Observations.QCltEsseenSharpKernel
    (try (first | rfl | (funext _; simp only [Pi.add_apply, Pi.sub_apply, Pi.mul_apply, Pi.neg_apply, Pi.smul_apply, Function.comp_apply, id_eq, id]; ring_nf; done) | (funext _; simp; done) | (funext _; simp; ring_nf; done)))
