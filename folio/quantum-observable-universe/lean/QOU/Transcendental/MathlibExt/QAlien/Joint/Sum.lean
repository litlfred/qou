import QOU.Transcendental.MathlibExt.QAlien.Joint.Add

/-!
# Functions which are holomorphic in a parameter and in the variable: `sum`

A step of `Joint`.

Archimedean step: T1 sum
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Set MathlibExt.QDiffSummation

variable {E F G : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup F]
  [NormedSpace ℂ F] [NormedAddCommGroup G] [NormedSpace ℂ G]

namespace Joint

variable {D : Set ℂ}

theorem sum {ι : Type*} {t : Finset ι} {f : ι → ℂ → ℂ → E} (hf : ∀ i ∈ t, Joint D (f i)) :
    Joint D fun c z => ∑ i ∈ t, f i c z :=
  ⟨by simpa only [Function.uncurry_def] using continuousOn_finset_sum t fun i hi => (hf i hi).cont,
    fun z hz => DifferentiableOn.fun_sum fun i hi => (hf i hi).left z hz,
    fun c hc => DifferentiableOn.fun_sum fun i hi => (hf i hi).right c hc⟩

end Joint

end MathlibExt.QAlien
