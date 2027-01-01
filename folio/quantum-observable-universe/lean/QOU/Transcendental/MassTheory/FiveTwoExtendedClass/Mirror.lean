import QOU.Transcendental.MassTheory.FiveTwoExtendedClass.ComplexVolume
import QOU.Transcendental.QCalculus.ExtendedBloch.RingForm.Mirror

/-!
# The mirror image of `5₂`

The mirror image of `5₂` has the same volume, and the real part of its value modulo `π²`, which is the
Chern–Simons part, has the opposite sign. The class itself is the class over `R` with the sign `−1`, at the
conjugate point (`FiveTwoUniversalClass.mirror_ordered`).

The number `−3.0241…` for the Chern–Simons part is a computation and is not proved here. So this file does
not prove that `5₂` differs from its mirror image.

Archimedean step: T1 value_mirror

-- Ref: [neumann2004] Neumann, Extended Bloch group and the Cheeger-Chern-Simons class, Geom. Topol. 8 (2004) 413-474, §4.
-/

set_option autoImplicit false

namespace QOU.Archimedean.FiveTwoExtendedClass

open Complex ExtendedBloch QOU.Core.ExtendedBlochRing QOU.Archimedean.FiveTwoUniversalClass QOU.Knot.FiveTwoVolume
open QOU.HyperbolicVolume.Neumann (imCls)

variable {R : Type*} [CommRing R] {ε : R} (h : ε ^ 3 + ε ^ 2 - 1 = 0) (φ : R →+* ℂ)

/-- **The mirror image of `5₂`**: the same volume, and the opposite Chern–Simons part. -/
theorem value_mirror {ℓ : ℂ} (hℓ : exp ℓ = φ ε) (hy : φ ε ^ 3 = fiveTwoShape) :
    let p := map (complexPoint h φ hℓ) (ordered h)
    imCls (ringRogers (mirrorOf conjHom p)) = VOL_5_2 ∧
      rePart (ringRogers (mirrorOf conjHom p)) = -rePart (ringRogers p) :=
  ⟨(rogers_mirror _).1.trans (im_value h φ hℓ hy), (rogers_mirror _).2⟩

end QOU.Archimedean.FiveTwoExtendedClass
