import QOU.Transcendental.MathlibExt.CompactSurface.EmbeddedCurve
import QOU.MathlibExt.RiemannHurwitz.SeparatingSubfield

/-!
# Ratios of the coordinates of a projective curve: `val_of_tendsto`

One step towards `aeval_merFun`; see `CurveFunctions.lean`.

Archimedean step: T3 val_of_tendsto
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface} {n : ℕ}

/-- A limit is a value. -/
theorem val_of_tendsto {f : merFun X.X} {x : X.X} {c : ℂ}
    (h : Tendsto (f : X.X → ℂ) (𝓝[≠] x) (𝓝 c)) : Val x (mk f) c := by
  have h1 : Tendsto (rep (mk f) : X.X → ℂ) (𝓝[≠] x) (𝓝 c) :=
    h.congr' ((mk_eq.1 (mk_rep (mk f)) x).mono fun y hy => hy.symm)
  obtain ⟨h2, h3⟩ := regular_of_tendsto h1
  rw [← h3]
  exact val_regular h2

end CompactSurface
