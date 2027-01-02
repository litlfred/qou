import QOU.Transcendental.BringsSurface.CurveTriangulation.Free

/-!
# A segment tends to its first end

Archimedean step: T3 `tendsto_segment`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold QOU.Brings.TriangleSides

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- The points of a segment tend to its first end. -/
theorem tendsto_segment (t m : Fin 3 → ℝ) :
    Tendsto (fun r : ℝ => (1 - r) • t + r • m) (𝓝[>] 0) (𝓝 t) := by
  have h : Continuous fun r : ℝ => (1 - r) • t + r • m := by fun_prop
  have := h.tendsto 0
  simp only [sub_zero, one_smul, zero_smul, add_zero] at this
  exact this.mono_left nhdsWithin_le_nhds

end QOU.Brings.CurveChambers
