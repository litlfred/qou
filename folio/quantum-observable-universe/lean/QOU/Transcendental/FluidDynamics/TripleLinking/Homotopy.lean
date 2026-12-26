import QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy.DegIntHomotopy

/-!
# The degree integral of a map of a torus is a homotopy invariant

`degInt_homotopy`: for closed curves `x`, `y` in finite-dimensional spaces and a `C²` map `Φ` with values in `ℝ³`, the degree
integral of `(s, t) ↦ Φ(τ, x(s), y(t))` is the same for `τ = 0` and `τ = 1` if this map has no zero for `τ ∈ [0, 1]`. The curves
only need a bounded derivative outside a countable set.

-- Ref: [dgkmsv2009] §2.
-/
