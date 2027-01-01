import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Unique.EqZero

/-!
# Fields of finite energy without divergence and curl on `H³` are zero

Let `c = cosh d(·, 1)`, so that `∇∇c = c g`. If `div W = 0` and `curl W = 0`, the stress tensor `W ⊗ W - |W|² g/2` has no divergence, so
`div(ψ(c) (⟨W, ∇c⟩ W - |W|²/2 ∇c)) = ψ'(c) (⟨W, ∇c⟩² - |W|² |∇c|²/2) - ψ(c) c |W|²/2`. With `ψ = χ/c` and cutoffs `χ` that are `1` on
larger and larger balls this gives `∫ (⟨W, ∇c⟩² + |W|²/2)/c² = 0`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/
