import QOU.Transcendental.FluidDynamics.TripleLinking.AreaCount.ExistsMultiplicity

/-!
# The area formula with an integer multiplicity

`exists_multiplicity`: for a differentiable map `Φ` of a finite-dimensional space to itself and a measurable set `s` on which the
derivative is invertible and `|det Φ'|` is integrable, there is a natural-number valued function `N` (the number of preimages in `s`) with
`∫ₛ K(Φ(x)) |det Φ'(x)| dx = ∫ K(y) N(y) dy` for all `K`.

-- Ref: H. Federer, *Geometric measure theory*, 3.2.3.
-/
