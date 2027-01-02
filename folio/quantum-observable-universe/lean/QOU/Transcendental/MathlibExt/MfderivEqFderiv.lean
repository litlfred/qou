import Mathlib.Geometry.Manifold.MFDeriv.NormedSpace

/-!
# The manifold derivative of a map of normed spaces, without the tangent space maps

Mathlib states `mfderiv_eq_fderiv` with the identifications of the tangent spaces of a normed space
with the space.  Those identifications are the identity maps, so the two derivatives are equal.

* `mfderiv_eq_fderiv_model`: `mfderiv 𝓘(𝕜, E) 𝓘(𝕜, F) f x = fderiv 𝕜 f x`.
-/

open scoped Manifold

namespace MathlibExt

/-- For maps between normed spaces, `mfderiv` and `fderiv` are equal. -/
theorem mfderiv_eq_fderiv_model {𝕜 : Type*} [NontriviallyNormedField 𝕜] {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E] [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : E → F} {x : E} : mfderiv 𝓘(𝕜, E) 𝓘(𝕜, F) f x = fderiv 𝕜 f x :=
  mfderiv_eq_fderiv

end MathlibExt
