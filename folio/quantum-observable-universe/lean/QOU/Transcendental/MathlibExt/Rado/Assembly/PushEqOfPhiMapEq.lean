/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.PhiMapEqOfPushEq

/-!
# From a cell structure to a triangulation: `push_eq_of_Φ_eq`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `push_eq_of_Φ_eq`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

/-- The same point gives equal pushed coordinates. -/
theorem push_eq_of_Φ_eq {f g : C.F} {z w : ℂ} (hz : ‖z‖ ≤ 1) (hw : ‖w‖ ≤ 1)
    (h : C.Φ f z = C.Φ g w) : C.push f (Fan.ψ (C.m f) z) = C.push g (Fan.ψ (C.m g) w) := by
  by_cases hz' : ‖z‖ < 1
  · obtain rfl := C.open_disj f g z w hz' hw h
    rw [C.Φ_inj f (mem_closedBall_zero_iff.2 hz) (mem_closedBall_zero_iff.2 hw) h]
  by_cases hw' : ‖w‖ < 1
  · obtain rfl := C.open_disj g f w z hw' hz h.symm
    rw [C.Φ_inj g (mem_closedBall_zero_iff.2 hz) (mem_closedBall_zero_iff.2 hw) h]
  have hz1 : ‖z‖ = 1 := le_antisymm hz (not_lt.1 hz')
  have hw1 : ‖w‖ = 1 := le_antisymm hw (not_lt.1 hw')
  obtain ⟨σ, t, ht, hΦ, -, -, hA⟩ := C.bd_point f hz1
  obtain ⟨σ', t', ht', hΦ', -, -, hA'⟩ := C.bd_point g hw1
  funext v
  rw [hA, hA']
  exact segWeight_eq_of_apply_eq (fun σ => apply_zero_ne_apply_one_of_injOn (C.injOn σ)) C.meet ht ht'
    (hΦ.symm.trans (h.trans hΦ')) v

end CellStructure

end MathlibExt.Rado
