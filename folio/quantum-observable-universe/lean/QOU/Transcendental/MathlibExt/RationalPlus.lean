import QOU.Transcendental.MathlibExt.RationalPlus.KHurewiczNaturality

/-!
# The rational K-groups of a ring are primitive homology

Let `R` be a ring. For `n ≥ 2` the rational group `K_n(R) ⊗ ℚ`, for Quillen's `K_n(R) = π_n(BGL(R)⁺)`,
is the primitive part of `H_n(GL(R); ℚ)` (`KTheory.rationalKEquiv`).

The universal covering `X` of `BGL(R)⁺` is simply connected, with the homology of `E(R)`, by a map of
simplicial sets from the nerve of `E(R)` to the singular simplicial set of `X`. This is an isomorphism
of coalgebras. The block sum of matrices gives a product on the homology of `E(R)`, and the rational
Hurewicz theorem applies.
-/

open CategoryTheory Opposite Simplicial TensorProduct SSet groupHomology

universe u

namespace KTheory

open TopCat

variable (R : Type u) [Ring R]

variable (k : Type u) [CommRing k]

variable [Algebra ℚ k] [IsSemisimpleRing k] (hk : Function.Surjective (algebraMap ℚ k))

/-- **`K_n(R) ⊗ ℚ` is the primitive part of `H_n(GL(R); ℚ)`**, for every ring `R` and `n ≥ 2`. -/
noncomputable def rationalKEquiv (R : Type) [Ring R] (n : ℕ) :
    ℚ ⊗[ℤ] Additive (KGroupSucc R (n + 1)) ≃ₗ[ℚ] RationalK R (n + 2) :=
  kPrimitiveEquiv R ℚ (fun q => ⟨q, rfl⟩) n

end KTheory
