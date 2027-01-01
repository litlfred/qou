import MathlibExt.KashaevJones.ColouredJones

/-!
# The closure of `σ₀ᵃ σ₁⁻¹` is a torus link for every colour

On three strands the last crossing of `σ₀ᵃ σ₁⁻¹` is the only one that touches the third strand. One
Markov move removes it, and what is left is `σ₀ᵃ` on two strands, whose closure is the torus link
`T(2, a)`. So the coloured Jones polynomials agree for every colour, over every commutative ring.

The cases `a = 4` and `a = 6` are the closures of `σ₀⁴ σ₁⁻¹` and `σ₀⁶ σ₁⁻¹`.
-/

namespace MathlibExt.KashaevJones

open QOU.MathlibExt.Braid QOU.MathlibExt.MarkovMoveInvariance

/-- `σ₀ᵃ σ₁⁻¹` on three strands and `σ₀ᵃ` on two strands have the same coloured Jones polynomial. -/
theorem colouredJones_pow_mul_inv {R : Type*} [CommRing R] (N : ℕ) [NeZero N] (r : Rˣ) (a : ℕ) :
    colouredJones N r ⟨2, σ 0 ^ a * (σ 1)⁻¹⟩ = colouredJones N r ⟨1, σ 0 ^ a⟩ := by
  refine (colouredJones_markov N r (Relation.EqvGen.rel _ _ ?_)).symm
  have h := MarkovStep.stabInv 1 ((σ 0 : BraidGroup 1) ^ a)
  rw [map_pow, incl_σ] at h
  exact h

end MathlibExt.KashaevJones
