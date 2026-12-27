import QOU.Transcendental.MathlibExt.QAlien.Joint.Mono

/-!
# Functions which are holomorphic in a parameter and in the variable: `add`

A step of `Joint`.

Archimedean step: T1 add
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Set MathlibExt.QDiffSummation

variable {E F G : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup F]
  [NormedSpace ℂ F] [NormedAddCommGroup G] [NormedSpace ℂ G]

namespace Joint

variable {D : Set ℂ}

theorem add {f g : ℂ → ℂ → E} (hf : Joint D f) (hg : Joint D g) :
    Joint D fun c z => f c z + g c z :=
  ⟨hf.cont.add hg.cont, fun z hz => (hf.left z hz).add (hg.left z hz), fun c hc =>
    (hf.right c hc).add (hg.right c hc)⟩

end Joint

end MathlibExt.QAlien
