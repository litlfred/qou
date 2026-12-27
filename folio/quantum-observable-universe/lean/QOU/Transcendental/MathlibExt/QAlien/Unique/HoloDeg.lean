import QOU.Transcendental.MathlibExt.QAlien.Rescale


/-!
# Uniqueness of strictly triangular solutions: `holo_deg`

A step of `Unique`.

Archimedean step: T1 holo_deg
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

/-- The part of a holomorphic family which lowers the slope by `δ` is holomorphic. -/
theorem holo_deg {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
    [NormedAddCommGroup E'] [NormedSpace ℂ E'] {σ : Slopes ℂ E} {τ : Slopes ℂ E'} {D : Set ℂ}
    {f : ℂ → E →L[ℂ] E'} (hf : DifferentiableOn ℂ f D) (δ : ℤ) :
    DifferentiableOn ℂ (fun z => deg σ τ δ (f z)) D :=
  DifferentiableOn.fun_sum fun _ _ =>
    (differentiableOn_const _).clm_comp (hf.clm_comp (differentiableOn_const _))

end MathlibExt.QAlien
