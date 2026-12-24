import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.PentagonBranchConditionsOfReal

/-!
# `FiveTwoComplexPentagon`, step 6 of 43: `hasDerivAt_pentagonSum_of_real`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T3 hasDerivAt_pentagonSum_of_real
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section RealSquare
variable {x y : ℝ}

/-- **`hasDerivAt_pentagonSum` instantiated: every hypothesis discharged.**

No branch condition survives as a hypothesis, so the theorem above is not
vacuous. It is *only* that — the region is the one where the real five-term
identity was already available. -/
theorem hasDerivAt_pentagonSum_of_real
    (hx0 : 0 < x) (hx1 : x < 1) (hy0 : 0 < y) (hy1 : y < 1) :
    HasDerivAt (pentagonSum (y : ℂ)) 0 (x : ℂ) := by
  obtain ⟨-, hd, hdlt, h3p, h3lt, h5p, h5lt⟩ := pentagon_args_mem_Ioo hx0 hx1 hy0 hy1
  obtain ⟨e3, e3', e4', e5, e5'⟩ := pentagon_branch_conditions_of_real hx0 hx1 hy0 hy1
  have cD : (1 : ℂ) - (x : ℂ) * (y : ℂ) = ((1 - x * y : ℝ) : ℂ) := by push_cast; ring
  have c3 : ((1 : ℂ) - (x : ℂ)) / (1 - (x : ℂ) * (y : ℂ))
      = (((1 - x) / (1 - x * y) : ℝ) : ℂ) := by push_cast; ring
  have c5 : ((1 : ℂ) - (y : ℂ)) / (1 - (x : ℂ) * (y : ℂ))
      = (((1 - y) / (1 - x * y) : ℝ) : ℂ) := by push_cast; ring
  refine hasDerivAt_pentagonSum (ofReal_mem_rogersDomain hx0 hx1) ?_ ?_ ?_ ?_ e3 e3' e4' e5 e5'
  · rw [cD]; exact_mod_cast hd.ne'
  · rw [c3]; exact ofReal_mem_rogersDomain h3p h3lt
  · rw [cD]; exact ofReal_mem_rogersDomain hd hdlt
  · rw [c5]; exact ofReal_mem_rogersDomain h5p h5lt

end RealSquare

end QOU.QBeta.FiveTwoComplexPentagon
