import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry.ContinuousGenPathPrimeComp

/-! Chain step of `QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry`: `genPath_zero`. Statement and proof unchanged. -/

namespace KZHolonomy
open Set Complex
variable {m : ℕ}

lemma genPath_zero (j : Fin m) : genPath j 0 = basePt 1 := by
  ext1 k
  simp only [genPath, basePt, eArc_zero, Equiv.Perm.coe_one, id]
  split_ifs with h1 h2
  · subst h1; simp
  · subst h2; simp; ring
  · rfl

end KZHolonomy
