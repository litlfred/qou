import QOU.Transcendental.MathlibExt.QAlien.Joint.Clm

/-!
# Functions which are holomorphic in a parameter and in the variable: `smul`

A step of `Joint`.

Archimedean step: T1 smul
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Set MathlibExt.QDiffSummation

variable {E F G : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup F]
  [NormedSpace ℂ F] [NormedAddCommGroup G] [NormedSpace ℂ G]

namespace Joint

variable {D : Set ℂ}

theorem smul {a : ℂ → ℂ → ℂ} {f : ℂ → ℂ → E} (ha : Joint D a) (hf : Joint D f) :
    Joint D fun c z => a c z • f c z :=
  bilin (ContinuousLinearMap.lsmul ℂ ℂ) ha hf

end Joint

end MathlibExt.QAlien
