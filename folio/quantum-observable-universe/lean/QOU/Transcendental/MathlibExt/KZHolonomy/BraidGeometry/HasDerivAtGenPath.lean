import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry.EArcOne

/-! Chain step of `QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry`: `hasDerivAt_genPath`. Statement and proof unchanged. -/

namespace KZHolonomy
open Set Complex
variable {m : ℕ}

lemma hasDerivAt_genPath (j : Fin m) (t : ℝ) : HasDerivAt (genPath j) (genPath' j t) t := by
  refine hasDerivAt_pi.2 fun k => ?_
  simp only [genPath, genPath']
  split_ifs
  · exact ((hasDerivAt_eArc t).div_const 2).const_sub _
  · exact ((hasDerivAt_eArc t).div_const 2).const_add _
  · exact hasDerivAt_const _ _

end KZHolonomy
