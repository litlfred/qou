import QOU.Transcendental.MathlibExt.QAlien.Joint.Smul

/-!
# Functions which are holomorphic in a parameter and in the variable: `comp`

A step of `Joint`.

Archimedean step: T1 comp
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Set MathlibExt.QDiffSummation

variable {E F G : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup F]
  [NormedSpace ℂ F] [NormedAddCommGroup G] [NormedSpace ℂ G]

namespace Joint

variable {D : Set ℂ}

theorem comp {f : ℂ → ℂ → F →L[ℂ] G} {g : ℂ → ℂ → E →L[ℂ] F} (hf : Joint D f) (hg : Joint D g) :
    Joint D fun c z => (f c z).comp (g c z) :=
  bilin (ContinuousLinearMap.compL ℂ E F G) hf hg

end Joint

end MathlibExt.QAlien
