import QOU.Transcendental.QCalculus.ExtendedBloch.RingForm.RingRogers
import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.IsLiftOfExp

/-!
# A complex flattening is a point of Neumann's cover

Archimedean step: T2 isLift_flat

-- Ref: [neumann2004] Neumann, Extended Bloch group and the Cheeger-Chern-Simons class, Geom. Topol. 8 (2004) 413-474, §2.
-/

set_option autoImplicit false

namespace ExtendedBloch

open Complex QOU.Core.ExtendedBlochRing

/-- The point of Neumann's cover of a flattening. -/
theorem isLift_flat (t : Flat complexLog) : IsLift (t.z, t.e, -t.f) :=
  isLift_of_exp (isLog_complexLog_iff.1 t.he).1 (isLog_complexLog_iff.1 t.hf).1
    (isLog_complexLog_iff.1 t.he).2 (by rw [neg_neg]; exact (isLog_complexLog_iff.1 t.hf).2)

end ExtendedBloch
