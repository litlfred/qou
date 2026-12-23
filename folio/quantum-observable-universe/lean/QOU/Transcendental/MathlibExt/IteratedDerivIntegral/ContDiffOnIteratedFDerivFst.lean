import QOU.Transcendental.MathlibExt.ParametricIntegralSmooth

/-!
# Higher derivatives of an integral that depends on a parameter, step 1 of 3: `contDiffOn_iteratedFDerivFst`

The overview is in `QOU.Transcendental.MathlibExt.IteratedDerivIntegral`.

Archimedean step: T3 `contDiffOn_iteratedFDerivFst`
-/

namespace MathlibExt

open MeasureTheory Set Metric Filter
open scoped Topology ContDiff Interval

variable {E V : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup V]
  [NormedSpace ℝ V]

/-- The iterated derivative in the first variable. -/
noncomputable def iteratedFDerivFst (j : ℕ) (f : E × ℝ → V) (z : E × ℝ) : E [×j]→L[ℝ] V :=
  iteratedFDeriv ℝ j (fun y => f (y, z.2)) z.1

theorem contDiffOn_iteratedFDerivFst {W : Set (E × ℝ)} (hW : IsOpen W) {f : E × ℝ → V}
    (hf : ContDiffOn ℝ ∞ f W) (j : ℕ) :
    ContDiffOn ℝ ∞ (iteratedFDerivFst j f) W ∧ ∀ z ∈ W, iteratedFDerivFst (j + 1) f z =
      (continuousMultilinearCurryLeftEquiv ℝ (fun _ : Fin (j + 1) => E) V).symm
        (fderivFst (iteratedFDerivFst j f) z) := by
  have key : ∀ j, ContDiffOn ℝ ∞ (iteratedFDerivFst j f) W →
      ∀ z ∈ W, iteratedFDerivFst (j + 1) f z =
      (continuousMultilinearCurryLeftEquiv ℝ (fun _ : Fin (j + 1) => E) V).symm
        (fderivFst (iteratedFDerivFst j f) z) := fun j hj z hz => by
    have h := (hasFDerivAt_slice hW (hj.of_le (by simp)) (x := z.1) (t := z.2) hz).fderiv
    rw [iteratedFDerivFst, iteratedFDeriv_succ_eq_comp_left, Function.comp_apply]
    exact congrArg _ h
  suffices h : ContDiffOn ℝ ∞ (iteratedFDerivFst j f) W from ⟨h, key j h⟩
  induction j with
  | zero =>
    refine ((continuousMultilinearCurryFin0 ℝ E V).symm.contDiff.comp_contDiffOn hf).congr ?_
    intro z _
    rw [iteratedFDerivFst, iteratedFDeriv_zero_eq_comp]
    rfl
  | succ j ih =>
    refine ContDiffOn.congr ?_ (key j ih)
    have h : ContDiffOn ℝ ∞ (fderiv ℝ (iteratedFDerivFst j f)) W :=
      ih.fderiv_of_isOpen (m := ∞) hW le_rfl
    exact (continuousMultilinearCurryLeftEquiv ℝ (fun _ : Fin (j + 1) => E) V).symm.contDiff
      |>.comp_contDiffOn (h.clm_comp contDiffOn_const)

end MathlibExt
