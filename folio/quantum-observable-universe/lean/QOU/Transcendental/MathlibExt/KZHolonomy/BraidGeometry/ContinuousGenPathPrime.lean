import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry.HasDerivAtGenPath

/-! Chain step of `QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry`: `continuous_genPath'`. Statement and proof unchanged. -/

namespace KZHolonomy
open Set Complex
variable {m : ℕ}

lemma continuous_genPath' (j : Fin m) : Continuous (genPath' j) := by
  refine continuous_pi fun k => ?_
  simp only [genPath']
  split_ifs
  · exact (continuous_eArc'.div_const 2).neg
  · exact continuous_eArc'.div_const 2
  · exact continuous_const

end KZHolonomy
