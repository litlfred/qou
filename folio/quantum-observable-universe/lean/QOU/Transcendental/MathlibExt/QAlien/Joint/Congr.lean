import QOU.Transcendental.MathlibExt.QAlien.Joint.Comp

/-!
# Functions which are holomorphic in a parameter and in the variable: `congr`

A step of `Joint`.

Archimedean step: T1 congr
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Set MathlibExt.QDiffSummation

variable {E F G : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup F]
  [NormedSpace ℂ F] [NormedAddCommGroup G] [NormedSpace ℂ G]

namespace Joint

variable {D : Set ℂ}

theorem congr {f g : ℂ → ℂ → E} (hf : Joint D f) (h : ∀ c ∈ D, ∀ z, z ≠ 0 → g c z = f c z) :
    Joint D g :=
  ⟨hf.cont.congr fun p hp => h p.1 hp.1 p.2 hp.2, fun z hz =>
    (hf.left z hz).congr fun c hc => h c hc z hz, fun c hc =>
    (hf.right c hc).congr fun z hz => h c hc z hz⟩

end Joint

end MathlibExt.QAlien
