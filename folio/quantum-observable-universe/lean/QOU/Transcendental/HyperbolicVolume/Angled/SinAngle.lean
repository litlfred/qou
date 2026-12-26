import QOU.Core.AngledGluingCorner
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# The sines of the angles of an angle structure

They are positive, so their logarithms `logSin` are the logarithms of side lengths of triangles.

Archimedean step: T3 sin_angle_pos
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing

variable {n : ℕ} {G : Gluing n} {p : Fin n × Fin 3 → ℝ}

/-- The logarithm of the sine of an angle. -/
noncomputable def logSin (p : Fin n × Fin 3 → ℝ) (x : Fin n × Fin 3) : ℝ :=
  Real.log (Real.sin (p x))

/-- The angles lie strictly between `0` and `π`. -/
theorem sin_angle_pos (hp : IsAngled G Real.pi p) (x : Fin n × Fin 3) : 0 < Real.sin (p x) :=
  Real.sin_pos_of_pos_of_lt_pi (hp.pos x.1 x.2) (hp.lt x)

end QOU.HyperbolicVolume.Angled
