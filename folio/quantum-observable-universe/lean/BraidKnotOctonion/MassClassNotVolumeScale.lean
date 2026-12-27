import BraidKnotOctonion.MassTraceMarkovClass
import QCalculus.VolumeScaleNotMass

/-!
# The mass of a braid class is not its volume scale

The mass of a braid class is an element of the ground ring, which can be evaluated at `q = 1`. The
volume scale `v / (1 - q⁻¹) ^ 2` cannot, unless `v` vanishes there. So the two differ for every braid
class and every `v` with a non-zero value at `q = 1`, in particular for the volume of a hyperbolic
knot (`prop:volume-scale-not-mass`).
-/

set_option autoImplicit false

namespace QOU.Torsion.MassTraceMarkovClass

open QCalculus.VolumeScale

/-- **The braid-class mass is not a volume scale.** `R` is the ground ring, `ev` its evaluation at
`q = 1`, and `i` its inclusion in a ring where `1 - q⁻¹` is a unit. -/
theorem massClass_ne_volumeScale {R K L : Type*} [CommRing R] [CommRing K] [CommRing L]
    (q qi wi : R) (hqi : q * qi = 1) (w : Fin 2 → R) (hw : (1 + q ^ 2) * wi = 1)
    (h0 : w 0 = 1) (h1 : w 1 = q ^ 2) (ev : R →+* K) (hev : ev q = 1)
    {i : R →+* L} (hi : Function.Injective i) {hbar : Lˣ} (hh : (hbar : L) = i (1 - qi))
    {v : R} (hv : ev v ≠ 0) (b : BraidClass) :
    i (massClass q qi wi hqi w hw h0 h1 b) ≠ volumeScale hbar (i v) :=
  ne_volumeScale ev hi hqi hev hv hh _

end QOU.Torsion.MassTraceMarkovClass
