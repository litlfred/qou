/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.SimplexShift.Homeo

/-!
# Shifts of a simplex

Let `S` be an antisymmetric matrix. The shift of the point `p` of a simplex multiplies the coordinate `p v` by
`exp (∑ u, S v u * p u)` and then divides by the sum. On the edge `{v, u}` it moves `log (p v / p u)` by `S v u`.
The shift is a homeomorphism of the simplex that maps each face to itself (`exists_shiftHomeo`), however large `S` is.

**Why.** If two points have the same image, then `∑ (p - p') (log p - log p') = 0`, because the terms with `S` cancel, and
no term of this sum is negative. So the shift is injective. In the coordinates `y` with `p = softmax y` on an open face, it
is `y ↦ y + S (softmax y)`. The derivative of this map is injective, because the terms with `S` cancel again, so the image
is open. The map differs from the identity by a bounded function, so the image is closed.

The statements are split one per module, in this order:

* `hasFDerivAt_softmax` (HasFDerivSoftmax), `shift_surjective` (ShiftSurjective)
* `shift` (Defs), `shift_mem` (ShiftMem), `shift_injOn` (ShiftInjOn), `shift_surjOn` (ShiftSurjOn)
* `exists_shiftHomeo` (Homeo)
-/
