import QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueFlag.FormOff

/-!
# The invariant nearly Kähler structure of `SU(3)/U(1)²` is unique, step 5 of 11: `form_line`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueFlag`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.form_line`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped Manifold ContDiff Topology

open MathlibExt.FlagFrame

theorem form_line {B : E6 →L[ℝ] E6 →L[ℝ] ℝ} (hs : ∀ v w, B v w = B w v) {i : Fin 3} {a : ℂ}
    (ha : a = Complex.I ∨ a = -Complex.I)
    (h : ∀ z w, B (inC i (a * z)) (inC i (a * w)) = B (inC i z) (inC i w)) (z w : ℂ) :
    B (inC i z) (inC i w) = B (inC i 1) (inC i 1) * (z * star w).re := by
  refine planar_form (β := B.bilinearComp (inC i) (inC i)) (fun z w => hs _ _) (fun z w => ?_) z w
  change B (inC i (Complex.I * z)) (inC i (Complex.I * w)) = B (inC i z) (inC i w)
  rcases ha with rfl | rfl
  · exact h z w
  · have h1 := h z w
    rwa [neg_mul, neg_mul, map_neg, map_neg, map_neg, map_neg, ContinuousLinearMap.neg_apply,
      neg_neg] at h1

end QOU.Eightfold.ButruilleNK.Flag
