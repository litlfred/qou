import QOU.Transcendental.HyperbolicVolume.Approximation.MemTruncSetOfPos
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# Exhausting ideal tetrahedra by finite simplices: `vol_faces_null`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Approximation`.

Archimedean step: T3 `vol_faces_null`
-/

open MeasureTheory Set Complex QOU.FluidDynamics Filter Topology

namespace QOU.HyperbolicVolume

section Exhaust
variable {v : Fin 4 → Option ℂ}

/-- The faces of an ideal tetrahedron are null. -/
theorem vol_faces_null (v : Fin 4 → Option ℂ) (j : Fin 4) :
    H3.vol {p : H3 | ∃ μ : Fin 4 → ℝ, (∀ i, 0 ≤ μ i) ∧ μ j = 0 ∧
      liftH p = ∑ i, μ i • liftB (v i)} = 0 := by
  set Y := Function.update (fun i => liftB (v i)) j 0
  have hdet : det4 Y = 0 := det4_eq_zero_of_zero Y j (by simp [Y])
  obtain ⟨x, hx, hk⟩ := exists_lin_kill hdet
  refine measure_mono_null (fun p hp => ?_) (vol_lin_null hx)
  obtain ⟨μ, -, hj, hμ⟩ := hp
  refine cone_subset_lin hk ⟨μ, ?_⟩
  rw [hμ]; refine Finset.sum_congr rfl fun i _ => ?_
  by_cases hij : i = j
  · subst hij; simp [hj, Y]
  · simp [Y, Function.update_of_ne hij]

end Exhaust
end QOU.HyperbolicVolume
