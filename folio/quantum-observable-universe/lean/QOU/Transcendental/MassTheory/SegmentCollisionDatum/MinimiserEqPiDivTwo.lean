import QOU.Transcendental.MassTheory.SegmentCollisionDatum.SegEnergyNegD
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import HeckeTemperleyLieb.DisjointBlockTraceLaw
import QOU.Transcendental.BringsSurface.BringUTContactChirality
import QOU.Core.SegmentCollisionDatumAlgebra

/-!
# `SegmentCollisionDatum`, step 4 of 7: `minimiser_eq_pi_div_two`

Split from `QOU.Transcendental.MassTheory.SegmentCollisionDatum` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 minimiser_eq_pi_div_two
-/

set_option autoImplicit false

namespace QOU.MassTheory.SegmentCollision

section PartC
open Real

/-- **A reflection-symmetric energy with a unique minimiser on `(0, π)` selects the
perpendicular crossing.** -/
theorem minimiser_eq_pi_div_two (E : ℝ → ℝ) (hE : ∀ θ, E (π - θ) = E θ) (θs : ℝ)
    (hmem : θs ∈ Set.Ioo 0 π)
    (huniq : ∀ θ ∈ Set.Ioo 0 π, E θ = E θs → θ = θs) : θs = π / 2 := by
  have hmem' : π - θs ∈ Set.Ioo 0 π := ⟨by linarith [hmem.2], by linarith [hmem.1]⟩
  have h := huniq (π - θs) hmem' (hE θs)
  linarith

end PartC


/-! ## Part D — the datum: a primary conjecture class, no instance -/


section PartD


open Real


/-- **The segment collision datum** at closest distance `d` and segment half-length `ℓ`:
a Bring contribution to the local energy, and the selected angle, which is the unique
minimiser on `(0, π)` of O'Hara + Bring. No instance is supplied: the Bring term
has no derivation yet (bean `qou-pzsi`, route 2 undefined). -/
class SegmentCollisionDatum (d ℓ : ℝ) where
  /-- The Bring-surface part of the local energy, as a function of the angle. -/
  bring : ℝ → ℝ
  /-- The selected incoming angle, which starts the Reeb (geodesic) flow. -/
  θstar : ℝ
  θstar_mem : θstar ∈ Set.Ioo 0 π
  /-- It is a minimiser of the total local energy. -/
  isMin : ∀ θ ∈ Set.Ioo 0 π, segEnergy d θstar ℓ + bring θstar ≤ segEnergy d θ ℓ + bring θ
  /-- And the only one. -/
  unique : ∀ θ ∈ Set.Ioo 0 π,
    segEnergy d θ ℓ + bring θ = segEnergy d θstar ℓ + bring θstar → θ = θstar

end PartD

end QOU.MassTheory.SegmentCollision
