import QOU.Transcendental.MassTheory.DiprotonResponseClosedForm
import QOU.Transcendental.MassTheory.DiprotonResponseClosedForm.BindingOfClosedForm
import QOU.Core.InterfaceVertexArity

/-!
# A γγ vertex at a two-nucleon interface must borrow, and a borrowed vertex cannot carry the two-body isospin pattern: the archimedean step

The algebraic part of this module lives in `QOU.Core.InterfaceVertexArity` (same namespace, same
declaration names). This file keeps what needs the real place.

The one real-place statement reads the binding $B = -\alpha\log r$ of a trace ratio $r$: its sign is the side of $1$ on which $r$ lies. Here $\log r$ is evaluated once, as an integer-index tower at a point; the arity and orientation facts are algebraic and live in Core.

Archimedean step: T2 placement_sign_not_determined_by_channel
-/

namespace QOU.Mass.InterfaceVertexArity

/-- **The sign of the binding is not determined by the channel.** Given the measured
placement fact, the two ratios for one channel straddle `1`, so no function of the channel
alone fixes the sign of `B = −α·log(ratio)`. The sign is a function of the *placement*, and
the placement is not derived anywhere in the arc. This is the scope-(a) record: it narrows the
reading of steps 8–10, and excludes no ingredient. -/
theorem placement_sign_not_determined_by_channel {α ratioV1 ratioV3 : ℝ} (hα : 0 < α)
    (h : PlacementSigns ratioV1 ratioV3) (h3 : 0 < ratioV3) :
    -α * Real.log ratioV1 < 0 ∧ 0 < -α * Real.log ratioV3 := by
  refine ⟨?_, ?_⟩
  · have hlog : 0 < Real.log ratioV1 := Real.log_pos h.v1_above_one
    nlinarith
  · have hlog : Real.log ratioV3 < 0 := Real.log_neg h3 h.v3_below_one
    nlinarith

section Orientation

variable {R : Type*} [CommRing R]

end Orientation

end QOU.Mass.InterfaceVertexArity
