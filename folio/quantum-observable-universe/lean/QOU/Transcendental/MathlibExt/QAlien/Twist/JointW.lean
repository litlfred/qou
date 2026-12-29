import QOU.Transcendental.MathlibExt.QAlien.Twist.UpLow

/-!
# The operators `t^μ` and conjugation by them: `Joint.w`

A step of `Twist`.

Archimedean step: T1 Joint.w
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Finset

variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup E'] [NormedSpace ℂ E']

/-- The operator `t^μ` is holomorphic where `t ≠ 0` is. -/
theorem Joint.w (σ : Slopes ℂ E) {D : Set ℂ} {t : ℂ → ℂ → ℂ} (ht : Joint D t)
    (h0 : ∀ c ∈ D, ∀ z, z ≠ 0 → t c z ≠ 0) : Joint D fun c z => σ.w (t c z) := by
  refine Joint.sum fun μ _ => Joint.smul (f := fun _ _ => σ.P μ)
    ⟨?_, fun z hz => ?_, fun c hc => ?_⟩
    (Joint.ofLeft (differentiableOn_const _))
  · exact ht.cont.zpow₀ μ fun p hp => Or.inl (h0 p.1 hp.1 p.2 hp.2)
  · exact (ht.left z hz).zpow (Or.inl fun c hc => h0 c hc z hz)
  · exact (ht.right c hc).zpow (Or.inl fun z hz => h0 c hc z hz)

end MathlibExt.QAlien
