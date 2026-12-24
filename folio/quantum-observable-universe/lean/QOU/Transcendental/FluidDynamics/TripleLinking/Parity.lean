import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.ExistsLaw

/-!
# The comparison of two links is even

Let `X, Y` and `X', Y'` be two pairs of knots with the same linking number, and `c`, `c'` loops in the complements with the same linking numbers. The
characteristic maps are conjugate by a map of an even degree (`evTw`). First one linking number is not zero (`evTw_zero`), then `X`, `Y` are not linked
(`evTw_unlinked`), then the general case. Each step uses the previous one for the pair of a knot and a small ring.

-- Ref: [dgkmsv2009] Theorem A.
-/
