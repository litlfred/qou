import QOU.Transcendental.Observations.CoulombFormDomain.CoreSpanDenseZero

/-!
# CoulombFormDomain: `changePair_fst`

One archimedean statement of `QOU.Transcendental.Observations.CoulombFormDomain`.

Archimedean step: T3 changePair_fst
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombFormDomain

open MeasureTheory Set Polynomial Filter InnerProductSpace
open QOU.Observations.CoulombRadialLadder QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

/-- Change of the shift `β` and the scale `κ` of the norm. -/
noncomputable def changePair (β κ β' κ' : ℝ) : Pair →L[ℂ] Pair :=
  (WithLp.prodContinuousLinearEquiv 2 ℂ L2 L2).symm.toContinuousLinearMap.comp
    ((fstL + (((β' - β) / κ : ℝ) : ℂ) • sndL).prod
      (((κ' / κ : ℝ) : ℂ) • sndL))

theorem changePair_fst (β κ β' κ' : ℝ) (w : Pair) :
    (changePair β κ β' κ' w).fst = w.fst + (((β' - β) / κ : ℝ) : ℂ) • w.snd := by
  rfl

end QOU.Transcendental.Observations.CoulombFormDomain
