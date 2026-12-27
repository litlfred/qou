import QOU.Transcendental.MathlibExt.QAlien.Joint.OfRight

/-!
# Functions which are holomorphic in a parameter and in the variable: `bilin`

A step of `Joint`.

Archimedean step: T1 bilin
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Set MathlibExt.QDiffSummation

variable {E F G : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup F]
  [NormedSpace ℂ F] [NormedAddCommGroup G] [NormedSpace ℂ G]

namespace Joint

variable {D : Set ℂ}

/-- A bilinear operation on two such functions. -/
theorem bilin (B : E →L[ℂ] F →L[ℂ] G) {f : ℂ → ℂ → E} {g : ℂ → ℂ → F} (hf : Joint D f)
    (hg : Joint D g) : Joint D fun c z => B (f c z) (g c z) :=
  ⟨(B.continuous.comp_continuousOn hf.cont).clm_apply hg.cont, fun z hz =>
    (B.differentiable.comp_differentiableOn (hf.left z hz)).clm_apply (hg.left z hz),
    fun c hc => (B.differentiable.comp_differentiableOn (hf.right c hc)).clm_apply
      (hg.right c hc)⟩

end Joint

end MathlibExt.QAlien
