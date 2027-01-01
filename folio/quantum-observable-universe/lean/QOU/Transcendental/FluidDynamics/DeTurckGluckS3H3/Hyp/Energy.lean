import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.MemLpBS

/-!
# The Biot–Savart field of a field without divergence has finite energy

At the point `y`, take the space coordinates `Y` of the hyperboloid with `y` as the origin, `c = √(1 + |Y|²)`, and let `O`, `C` be those of
the base point. The kernel is `c/(c² - 1)^{3/2} · Y × ∂ᵥY`, of the order `1/c` for a general `v`. With `λ = c/C` and `μ = ∂ᵥc/C`,
`Y × ∂ᵥY = (Y - λ O) × (∂ᵥY - μ O) + (c²/C) O × ∂ᵥ(Y/c)`.
The first term is bounded on compact sets, uniformly in `y`. The integral of the derivative `∂ᵥ(Y/c)` is zero if `div V = 0`, and
`c³/(c² - 1)^{3/2} - 1` is of the order `1/c²`. So `|BS(V)(y)| ≤ const / cosh² d(y, 1)`, which is square integrable.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/
