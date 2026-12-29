import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6.J₀Sq

/-!
# The homogeneous nearly Kähler manifold `S⁶`, step 33 of 36: `hasFDerivAt_comp_neg`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.hasFDerivAt_comp_neg`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology

open MathlibExt.CrossSeven

variable (g : G2) {u : E6}

theorem hasFDerivAt_comp_neg {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] {f : E6 → F}
    {f' : E6 →L[ℝ] F} (h : HasFDerivAt f f' 0) :
    HasFDerivAt (fun u => f (-u)) (f'.comp (-ContinuousLinearMap.id ℝ E6)) 0 := by
  have h1 : HasFDerivAt f f' (-(0 : E6)) := by rw [neg_zero]; exact h
  exact h1.comp (0 : E6) (hasFDerivAt_id (𝕜 := ℝ) (0 : E6)).neg

end QOU.Eightfold.ButruilleNK.S6
