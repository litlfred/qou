import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalPoint.Defs

/-!
# The critical point of the phase function: `qOf_sub_triSum`

A step of `CriticalPoint.lean`.

Archimedean step: T3 qOf_sub_triSum
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real BlochWignerLobachevsky

theorem qOf_sub_triSum {θ : Fin 6 → ℝ} (h : IsHyperbolicType θ) (i j : Fin 4) :
    0 < qOf θ j - triSum θ i ∧ qOf θ j - triSum θ i < 1 := by
  have h3 : triSum θ i < 2 := (h.2 i).2.1
  have h4 : 1 < triSum θ i := (h.2 i).1
  fin_cases j
  · exact sqSum_sub_triSum h i 0
  · exact sqSum_sub_triSum h i 1
  · exact sqSum_sub_triSum h i 2
  · exact ⟨show 0 < 2 - triSum θ i by linarith, show 2 - triSum θ i < 1 by linarith⟩

end QOU.HyperbolicVolume.TruncatedTetrahedron
