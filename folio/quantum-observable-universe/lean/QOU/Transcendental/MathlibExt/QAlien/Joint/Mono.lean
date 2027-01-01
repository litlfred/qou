import QOU.Transcendental.MathlibExt.QAlien.ParamCircle
import QOU.Transcendental.MathlibExt.QDiffSummation.LaurentCoeff


/-!
# Functions which are holomorphic in a parameter and in the variable: `mono`

A step of `Joint`.

Archimedean step: T1 mono
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Set MathlibExt.QDiffSummation

variable {E F G : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup F]
  [NormedSpace ℂ F] [NormedAddCommGroup G] [NormedSpace ℂ G]

/-- `f c z` is continuous on `D × (ℂ \ {0})` and holomorphic in each of its two variables. -/
structure Joint (D : Set ℂ) (f : ℂ → ℂ → E) : Prop where
  cont : ContinuousOn (Function.uncurry f) (D ×ˢ {0}ᶜ)
  left : ∀ z : ℂ, z ≠ 0 → DifferentiableOn ℂ (fun c => f c z) D
  right : ∀ c ∈ D, DifferentiableOn ℂ (f c) {0}ᶜ

end MathlibExt.QAlien

namespace MathlibExt.QAlien

open Set MathlibExt.QDiffSummation

variable {E F G : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup F]
  [NormedSpace ℂ F] [NormedAddCommGroup G] [NormedSpace ℂ G]

namespace Joint

variable {D : Set ℂ}

theorem mono {f : ℂ → ℂ → E} (hf : Joint D f) {D' : Set ℂ} (h : D' ⊆ D) : Joint D' f :=
  ⟨hf.cont.mono (prod_mono_left h), fun z hz => (hf.left z hz).mono h, fun c hc =>
    hf.right c (h hc)⟩

end Joint

end MathlibExt.QAlien
