import QOU.Transcendental.MathlibExt.QAlien.Joint.Sum

/-!
# Functions which are holomorphic in a parameter and in the variable: `ofLeft`

A step of `Joint`.

Archimedean step: T1 ofLeft
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Set MathlibExt.QDiffSummation

variable {E F G : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup F]
  [NormedSpace ℂ F] [NormedAddCommGroup G] [NormedSpace ℂ G]

namespace Joint

variable {D : Set ℂ}

/-- A function of the parameter alone. -/
theorem ofLeft {f : ℂ → E} (hf : DifferentiableOn ℂ f D) : Joint D fun c _ => f c :=
  ⟨hf.continuousOn.comp continuousOn_fst fun _ h => h.1, fun _ _ => hf, fun _ _ =>
    differentiableOn_const _⟩

end Joint

end MathlibExt.QAlien
