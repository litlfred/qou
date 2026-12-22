import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry.ContinuousGenPathPrime

/-! Chain step of `QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry`: `hasDerivAt_genPath_comp`. Statement and proof unchanged. -/

namespace KZHolonomy
open Set Complex
variable {m : ℕ}

/-- Derivative of the permuted path `γ_j ∘ σ`. -/
lemma hasDerivAt_genPath_comp (j : Fin m) (σ : Equiv.Perm (Fin (m + 1))) (t : ℝ) :
    HasDerivAt (fun s => genPath j s ∘ σ) (genPath' j t ∘ σ) t :=
  hasDerivAt_pi.2 fun k => hasDerivAt_pi.1 (hasDerivAt_genPath j t) (σ k)

end KZHolonomy
