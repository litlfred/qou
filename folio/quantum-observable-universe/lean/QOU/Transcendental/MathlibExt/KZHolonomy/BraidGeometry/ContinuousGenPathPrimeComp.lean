import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry.HasDerivAtGenPathComp

/-! Chain step of `QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry`: `continuous_genPath'_comp`. Statement and proof unchanged. -/

namespace KZHolonomy
open Set Complex
variable {m : ℕ}

lemma continuous_genPath'_comp (j : Fin m) (σ : Equiv.Perm (Fin (m + 1))) :
    Continuous fun t => genPath' j t ∘ σ :=
  continuous_pi fun k => (continuous_apply (σ k)).comp (continuous_genPath' j)

end KZHolonomy
