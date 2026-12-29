/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.InteriorCase

/-!
# From a cell structure to a triangulation: `Φ_eq_of_push_eq`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `Φ_eq_of_push_eq`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

/-- Equal pushed coordinates give the same point. -/
theorem Φ_eq_of_push_eq {f g : C.F} {z w : ℂ} (hz : ‖z‖ ≤ 1) (hw : ‖w‖ ≤ 1)
    (h : C.push f (Fan.ψ (C.m f) z) = C.push g (Fan.ψ (C.m g) w)) : C.Φ f z = C.Φ g w := by
  by_cases hz' : ‖z‖ < 1
  · obtain ⟨rfl, he⟩ := C.interior_case hz' hw h
    rw [eq_of_heq he]
  by_cases hw' : ‖w‖ < 1
  · obtain ⟨rfl, he⟩ := C.interior_case hw' hz h.symm
    rw [eq_of_heq he]
  have hz1 : ‖z‖ = 1 := le_antisymm hz (not_lt.1 hz')
  have hw1 : ‖w‖ = 1 := le_antisymm hw (not_lt.1 hw')
  obtain ⟨σ, t, ht, hΦ, h0, h1, hA⟩ := C.bd_point f hz1
  obtain ⟨σ', t', ht', hΦ', h0', h1', hA'⟩ := C.bd_point g hw1
  rw [hΦ, hΦ']
  refine apply_eq_of_segWeight (fun σ => apply_zero_ne_apply_one_of_injOn (C.injOn σ)) C.nomulti ht ht'
    fun x hx => ?_
  have hxv : x ∈ C.verts := by
    rcases hx with rfl | rfl | rfl | rfl
    exacts [h0, h1, h0', h1']
  have := congrFun h ⟨x, hxv⟩
  rw [hA, hA'] at this
  exact this

end CellStructure

end MathlibExt.Rado
