import QOU.Transcendental.BringsSurface.CurveTriangulation.ContinuousComp
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# The distance of two lines does not depend on their generators

Archimedean step: T3 `lineDist_smul`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- The distance of two lines in `ℂ⁵`, measured by the two-by-two minors. -/
noncomputable def lineDist (u v : Fin 5 → ℂ) : ℝ := ‖fun p : Fin 5 × Fin 5 => u p.1 * v p.2 - u p.2 * v p.1‖ / (‖u‖ * ‖v‖)

/-- The distance depends only on the lines. -/
theorem lineDist_smul {c d : ℂ} (hc : c ≠ 0) (hd : d ≠ 0) (u v : Fin 5 → ℂ) : lineDist (c • u) (d • v) = lineDist u v := by
  have h : (fun p : Fin 5 × Fin 5 => (c • u) p.1 * (d • v) p.2 - (c • u) p.2 * (d • v) p.1) =
      (c * d) • fun p : Fin 5 × Fin 5 => u p.1 * v p.2 - u p.2 * v p.1 := by
    funext p; simp only [Pi.smul_apply, smul_eq_mul]; ring
  rw [lineDist, h, norm_smul, norm_smul, norm_smul, norm_mul, lineDist,
    show ‖c‖ * ‖u‖ * (‖d‖ * ‖v‖) = ‖c‖ * ‖d‖ * (‖u‖ * ‖v‖) by ring,
    mul_div_mul_left _ _ (mul_ne_zero (norm_ne_zero_iff.2 hc) (norm_ne_zero_iff.2 hd))]

end QOU.Brings.CurveChambers
