import QOU.Transcendental.Observations.CoulombFormDomain.ExpPolyIntegrable

/-!
# CoulombFormDomain: `expPoly_memLp`

One archimedean statement of `QOU.Transcendental.Observations.CoulombFormDomain`.

Archimedean step: T3 expPoly_memLp
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombFormDomain

open MeasureTheory Set Polynomial Filter InnerProductSpace
open QOU.Observations.CoulombRadialLadder QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

theorem expPoly_memLp {q : ℝ} (hq : 0 < q) (Q : ℝ[X]) :
    MemLp (fun r => (expPoly q Q r : ℂ)) 2 (volume.restrict (Ioi 0)) := by
  refine MemLp.ofReal ((memLp_two_iff_integrable_sq
    (expPoly_continuous q Q).aestronglyMeasurable).2 ?_)
  refine (expPoly_integrable (add_pos hq hq) (Q * Q)).congr (Eventually.of_forall fun r => ?_)
  simp only [pow_two, expPoly_mul]

end QOU.Transcendental.Observations.CoulombFormDomain
