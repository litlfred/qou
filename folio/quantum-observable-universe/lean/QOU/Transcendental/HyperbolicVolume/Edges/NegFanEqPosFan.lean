import QOU.Transcendental.HyperbolicVolume.Edges.CrossAntisymm

set_option autoImplicit false

/-!
# Edge functions of a fan: `negFan_eq_posFan`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Edges`.

Archimedean step: T3 `negFan_eq_posFan`
-/

open MeasureTheory Set Complex
open scoped Real

namespace QOU.HyperbolicVolume

theorem negFan_eq_posFan (o vi vj : ℂ) : negFan o vi vj = posFan o vj vi := by
  ext w
  simp only [negFan, posFan, mem_setOf_eq]
  rw [cross_edge o vi vj w, cross_edge o vj vi w, cross_antisymm (vj - o) (vi - o)]
  constructor
  · rintro ⟨a, b, c⟩; exact ⟨b, a, by linarith⟩
  · rintro ⟨a, b, c⟩; exact ⟨b, a, by linarith⟩

end QOU.HyperbolicVolume
