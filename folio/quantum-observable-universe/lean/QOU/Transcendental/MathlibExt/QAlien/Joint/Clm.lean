import QOU.Transcendental.MathlibExt.QAlien.Joint.Bilin

/-!
# Functions which are holomorphic in a parameter and in the variable: `clm`

A step of `Joint`.

Archimedean step: T1 clm
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Set MathlibExt.QDiffSummation

variable {E F G : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup F]
  [NormedSpace ℂ F] [NormedAddCommGroup G] [NormedSpace ℂ G]

namespace Joint

variable {D : Set ℂ}

theorem clm (B : E →L[ℂ] F) {f : ℂ → ℂ → E} (hf : Joint D f) : Joint D fun c z => B (f c z) :=
  ⟨B.continuous.comp_continuousOn hf.cont, fun z hz =>
    B.differentiable.comp_differentiableOn (hf.left z hz),
    fun c hc => B.differentiable.comp_differentiableOn (hf.right c hc)⟩

end Joint

end MathlibExt.QAlien
