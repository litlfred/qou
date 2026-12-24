import QOU.Transcendental.Observations.CoulombLaplace.AnalyticF

/-!
# CoulombLaplace: `F_real`

One archimedean statement of `QOU.Transcendental.Observations.CoulombLaplace`.

Archimedean step: T3 F_real
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombLaplace

open MeasureTheory Set Filter Topology Polynomial InnerProductSpace
open QOU.Transcendental.Observations.CoulombFormDomain

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {u : L2}

/-- On the real axis `F` is an inner product with a Laguerre function. -/
theorem F_real (u : L2) (k : ℕ) {q : ℝ} (hq : 0 < q) : lapl u k q = ⟪expL2 hq (X ^ k), u⟫ := by
  rw [lapl, L2.inner_def]
  refine integral_congr_ae ?_
  filter_upwards [(expPoly_memLp hq (X ^ k)).coeFn_toLp] with r h1
  rw [expL2, h1, RCLike.inner_apply]
  simp only [expPoly, Complex.conj_ofReal, eval_pow, eval_X]
  push_cast; ring

end QOU.Transcendental.Observations.CoulombLaplace
