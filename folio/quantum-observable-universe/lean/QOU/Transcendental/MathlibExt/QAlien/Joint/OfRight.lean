import QOU.Transcendental.MathlibExt.QAlien.Joint.OfLeft

/-!
# Functions which are holomorphic in a parameter and in the variable: `ofRight`

A step of `Joint`.

Archimedean step: T1 ofRight
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Set MathlibExt.QDiffSummation

variable {E F G : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup F]
  [NormedSpace ℂ F] [NormedAddCommGroup G] [NormedSpace ℂ G]

namespace Joint

variable {D : Set ℂ}

/-- A function of the variable alone. -/
theorem ofRight {f : ℂ → E} (hf : DifferentiableOn ℂ f {0}ᶜ) : Joint D fun _ z => f z :=
  ⟨hf.continuousOn.comp continuousOn_snd fun _ h => h.2, fun _ _ => differentiableOn_const _,
    fun _ _ => hf⟩

end Joint

end MathlibExt.QAlien
