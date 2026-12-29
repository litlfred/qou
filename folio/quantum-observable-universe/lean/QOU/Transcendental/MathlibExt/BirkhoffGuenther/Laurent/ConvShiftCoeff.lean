import QOU.Transcendental.MathlibExt.BirkhoffGuenther.Laurent.QShiftConvergent

/-!
# The ring of convergent Laurent series and its `q`-shift: `convShift_coeff`

A step of `Laurent`.

Archimedean step: T2 convShift_coeff
-/

set_option autoImplicit false

namespace MathlibExt.BirkhoffGuenther

open HahnSeries

variable {R : Type*} [NormedCommRing R]

/-- The `q`-shift on convergent Laurent series. -/
noncomputable def convShift (q : Rˣ) : convLaurent R →+* convLaurent R :=
  (qShift q).restrict _ _ fun _ => qShift_convergent q

theorem convShift_coeff (q : Rˣ) (f : convLaurent R) (n : ℤ) :
    (convShift q f : HahnSeries ℤ R).coeff n = ((q ^ n : Rˣ) : R) * (f : HahnSeries ℤ R).coeff n :=
        rfl

end MathlibExt.BirkhoffGuenther
