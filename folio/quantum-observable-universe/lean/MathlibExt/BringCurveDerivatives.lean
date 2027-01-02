/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.BringEllipticQuotients
import MathlibExt.BringResidueForm

/-!
# The derivatives of the two elliptic coordinates of Bring's curve

Let `v` be a point of Bring's curve, `w` a tangent vector and `l` the residue of `(v, w)`. With
`b = v₀ + v₁ - v₂ - v₃` and `y = (v₀ - v₁)(v₂ - v₃)`, the minor of `(b, v₄)` along `w` is
`-2 y b l`. So the derivative of `b / v₄` is `2 y b l / v₄²`.

**Why.** Each minor of two coordinates is a Vandermonde product of the other three times `l`. The
sum of the four minors with the signs of `b` is then an identity of polynomials.
-/

set_option autoImplicit false

namespace BringEllipticQuotients

open MathlibExt.BringResidueForm Equiv

variable {R : Type*} [CommRing R]

theorem minor_cb {v w : Fin 5 → R} {l : R} (h : IsResidue v w l) :
    cb v * w 4 - v 4 * cb w = -(2 * cy v * cb v * l) := by
  have h0 := h (swap 1 4)
  have h1 := h (swap 0 1 * swap 1 4)
  have h2 := h (swap 0 2 * swap 1 4)
  have h3 := h (swap 0 3 * swap 1 4)
  rw [show Perm.sign (swap 1 4 : Perm (Fin 5)) = -1 by decide] at h0
  rw [show Perm.sign (swap 0 1 * swap 1 4 : Perm (Fin 5)) = 1 by decide] at h1
  rw [show Perm.sign (swap 0 2 * swap 1 4 : Perm (Fin 5)) = 1 by decide] at h2
  rw [show Perm.sign (swap 0 3 * swap 1 4 : Perm (Fin 5)) = 1 by decide] at h3
  change v 0 * w 4 - v 4 * w 0 = _ * ((v 3 - v 2) * (v 1 - v 2) * (v 1 - v 3) * l) at h0
  change v 1 * w 4 - v 4 * w 1 = _ * ((v 3 - v 2) * (v 0 - v 2) * (v 0 - v 3) * l) at h1
  change v 2 * w 4 - v 4 * w 2 = _ * ((v 3 - v 0) * (v 1 - v 0) * (v 1 - v 3) * l) at h2
  change v 3 * w 4 - v 4 * w 3 = _ * ((v 0 - v 2) * (v 1 - v 2) * (v 1 - v 0) * l) at h3
  push_cast at h0 h1 h2 h3
  unfold cb cy
  linear_combination h0 + h1 - h2 - h3

end BringEllipticQuotients
