import QOU.Transcendental.BraidKnotOctonion.PLDeltaMove.OfUnit

/-!
# `PLDeltaMove`, step 2 of 12: `isOpen_deltaSet`

Split from `QOU.Transcendental.BraidKnotOctonion.PLDeltaMove` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 isOpen_deltaSet
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Metric
namespace OrientedReparam

end OrientedReparam

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {a b c : E} {ρ : ℝ}

/-- The open convex set of the push: the interior of the body, centred at the midpoint. -/
def deltaSet (a b c : E) (ρ : ℝ) : Set E :=
  (fun x => midpoint ℝ a b + x) ⁻¹' interior (deltaBody a b c ρ)

lemma isOpen_deltaSet : IsOpen (deltaSet a b c ρ) :=
  isOpen_interior.preimage (continuous_const.add continuous_id)
end QOU.MathlibExt.PL
