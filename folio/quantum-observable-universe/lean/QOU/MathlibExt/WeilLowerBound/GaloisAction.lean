import QOU.MathlibExt.WeilLowerBound.TwistedSum

/-!
# The Galois group acting on an integral closure, and Frobenius elements

In the `AKLB` setting (`B` the integral closure of the integrally closed domain `A` in a finite
Galois extension `L` of `K = Frac A`), the Galois group acts on `B` commuting with `A`. Whether
`σ` is a Frobenius at a prime `Q` of `B` depends only on `σ` as a map of `L` (`isFrobAt_iff_on`),
so the same notion serves for `Gal(L/K)` and for the Galois group of `L` over any intermediate
field.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace GaloisCount

/-- `f` acts on `B ⧸ Q` as the `q`-th power map, `q = #k`: for every `z ∈ B` the image `f z` is
in `B` and `f z ≡ z ^ q mod Q`. -/
def IsFrobOn (k : Type*) [Fintype k] {B L : Type*} [CommRing B] [CommRing L] [Algebra B L]
    (f : L → L) (Q : Ideal B) : Prop :=
  ∀ z : B, ∃ y : B, algebraMap B L y = f (algebraMap B L z) ∧ y - z ^ Fintype.card k ∈ Q

variable (A K L B : Type*) [CommRing A] [CommRing B] [Field K] [Field L]
  [Algebra A K] [Algebra B L] [IsFractionRing A K]
  [Algebra A B] [Algebra K L] [Algebra A L] [IsScalarTower A K L] [IsScalarTower A B L]
  [IsIntegralClosure B A L] [Algebra.IsAlgebraic K L]

/-- The Galois action on `B`. -/
noncomputable abbrev galAction : MulSemiringAction (L ≃ₐ[K] L) B :=
  IsIntegralClosure.MulSemiringAction A K L B

theorem algebraMap_galAction (σ : L ≃ₐ[K] L) (b : B) :
    letI := galAction A K L B
    algebraMap B L (σ • b) = σ (algebraMap B L b) :=
  algebraMap_galRestrict_apply A σ b

theorem smulCommClass_galAction :
    letI := galAction A K L B
    SMulCommClass (L ≃ₐ[K] L) A B := by
  letI := galAction A K L B
  refine ⟨fun σ a b => ?_⟩
  change (galRestrict A K L B σ) (a • b) = a • (galRestrict A K L B σ) b
  exact map_smul _ a b

variable {A K L B}

theorem isFrobAt_iff_on (k : Type*) [Fintype k] (σ : L ≃ₐ[K] L) (Q : Ideal B) :
    letI := galAction A K L B
    IsFrobAt k σ Q ↔ IsFrobOn k σ Q := by
  letI := galAction A K L B
  constructor
  · intro h z
    exact ⟨σ • z, algebraMap_galAction A K L B σ z, h z⟩
  · intro h z
    obtain ⟨y, hy, hm⟩ := h z
    have : σ • z = y := (IsIntegralClosure.algebraMap_injective B A L)
      ((algebraMap_galAction A K L B σ z).trans hy.symm)
    rw [this]; exact hm

end GaloisCount
