import QOU.Transcendental.BraidKnotOctonion.PLPolyPush.GaugePolySet
import BraidKnotOctonion.PLMaps
import QOU.Transcendental.BraidKnotOctonion.PLMapsTopology
import QOU.Transcendental.BraidKnotOctonion.PLIsotopy
import QOU.Transcendental.BraidKnotOctonion.PLPush
import QOU.Transcendental.BraidKnotOctonion.PLPush.PushSmulOfGaugeEqOne

/-!
# `PLPolyPush`, step 4 of 4: `isPL_push_polySet`

Split from `QOU.Transcendental.BraidKnotOctonion.PLPolyPush` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 isPL_push_polySet
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F]

section GaugePolySet

variable [FiniteDimensional ℝ E]
variable {ι : Type} [Fintype ι] {φ : ι → E →ₗ[ℝ] ℝ} {r : ι → ℝ}


/-- **The push of a polyhedral body is PL.** -/
theorem isPL_push_polySet (hr : ∀ i, 0 < r i) (w : E) : IsPL ℝ (push (polySet φ r) w) := by
  have hg : gauge (polySet φ r) = polyGauge φ r := funext (gauge_polySet hr)
  have h : IsPL ℝ (fun x => x + Max.max 0 (1 - polyGauge φ r x) • w) :=
    (IsPL.id ℝ).add (((IsPL.const ℝ 0).max ((IsPL.const ℝ 1).sub isPL_polyGauge)).smul_const w)
  convert h using 1
  funext x
  simp only [push, pushCoef, hg]


end GaugePolySet
end QOU.MathlibExt.PL
