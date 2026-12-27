import QOU.Transcendental.MathlibExt.KhesinClosed.LinkingLinear
import Mathlib.Analysis.Calculus.ContDiff.Basic
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# Gauss's linking integral under a diffeomorphism: `ray_mem`

One step towards `gaussInt_diffeo`; see `LinkingDiffeo.lean`.

Archimedean step: T2 ray_mem
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

/-- The mean derivative `∫₀¹ φ'(p + uτ(x - p))(x - p) du`. -/
noncomputable def zoom (φ : E3 → E3) (p : E3) (τ : ℝ) (x : E3) : E3 :=
  ∫ u in (0 : ℝ)..1, fderiv ℝ φ (p + (u * τ) • (x - p)) (x - p)

section

variable {φ : E3 → E3} {W : Set E3} {p : E3}

lemma ray_mem (hW : Convex ℝ W) (hp : p ∈ W) {x : E3} (hx : x ∈ W) {σ : ℝ}
    (hσ : σ ∈ Icc (0 : ℝ) 1) : p + σ • (x - p) ∈ W := by
  have := hW hp hx (sub_nonneg.2 hσ.2) hσ.1 (sub_add_cancel 1 σ)
  convert this using 1
  module

end

end MathlibExt.KhesinClosed
