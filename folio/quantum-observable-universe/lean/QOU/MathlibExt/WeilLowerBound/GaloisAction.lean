import QOU.MathlibExt.WeilLowerBound.TwistedSum
import QOU.MathlibExt.WeilLowerBound.FrobeniusPower

/-!
# Automorphisms acting on an integral closure, and Frobenius elements

`A → K → L` are commutative rings and `B` is the integral closure of `A` in `L`. The automorphisms
of `L` over `K` act on `B` (`galAction`), commuting with `A`. Whether `σ` is a Frobenius at a prime
`Q` of `B` depends only on `σ` as a map of `L` (`isFrobAt_iff_on`), so the same notion serves for
`L` over `K` and over any ring between them.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace GaloisCount

/-- `f` acts on `B ⧸ Q` as the `q`-th power map: for every `z ∈ B` the image `f z` is
in `B` and `f z ≡ z ^ q mod Q`. -/
def IsFrobOn (q : ℕ) {B L : Type*} [CommRing B] [CommRing L] [Algebra B L]
    (f : L → L) (Q : Ideal B) : Prop :=
  ∀ z : B, ∃ y : B, algebraMap B L y = f (algebraMap B L z) ∧ y - z ^ q ∈ Q

variable (A K L B : Type*) [CommRing A] [CommRing B] [CommRing K] [CommRing L]
  [Algebra A K] [Algebra B L] [Algebra A B] [Algebra K L] [Algebra A L] [IsScalarTower A K L]
  [IsScalarTower A B L] [IsIntegralClosure B A L]

omit [Algebra A B] [IsScalarTower A B L] in
include A in
/-- An automorphism of `L` over `K` carries the integral closure `B` of `A` into itself. -/
theorem exists_algebraMap_eq (σ : L ≃ₐ[K] L) (b : B) :
    ∃ y : B, algebraMap B L y = σ (algebraMap B L b) :=
  (IsIntegralClosure.isIntegral_iff (A := B)).1
    (((IsIntegralClosure.isIntegral_iff (R := A) (A := B)).2 ⟨b, rfl⟩).map
      (σ.toAlgHom.restrictScalars A))

/-- The action on `B` of the automorphisms of `L` over `K`. -/
noncomputable abbrev galAction : MulSemiringAction (L ≃ₐ[K] L) B :=
  have hinj := IsIntegralClosure.algebraMap_injective B A L
  have hs := fun (σ : L ≃ₐ[K] L) (b : B) => (exists_algebraMap_eq A K L B σ b).choose_spec
  { smul := fun σ b => (exists_algebraMap_eq A K L B σ b).choose
    one_smul := fun b => hinj ((hs 1 b).trans rfl)
    mul_smul := fun σ τ b => hinj ((hs (σ * τ) b).trans
      ((congrArg σ (hs τ b)).symm.trans (hs σ _).symm))
    smul_zero := fun σ => hinj ((hs σ 0).trans (by rw [map_zero, map_zero]))
    smul_add := fun σ a b => hinj ((hs σ (a + b)).trans (by
      rw [map_add, map_add, map_add]; exact congrArg₂ (· + ·) (hs σ a).symm (hs σ b).symm))
    smul_one := fun σ => hinj ((hs σ 1).trans (by rw [map_one, map_one]))
    smul_mul := fun σ a b => hinj ((hs σ (a * b)).trans (by
      rw [map_mul, map_mul, map_mul]; exact congrArg₂ (· * ·) (hs σ a).symm (hs σ b).symm)) }

theorem algebraMap_galAction (σ : L ≃ₐ[K] L) (b : B) :
    letI := galAction A K L B
    algebraMap B L (σ • b) = σ (algebraMap B L b) :=
  (exists_algebraMap_eq A K L B σ b).choose_spec

theorem smulCommClass_galAction :
    letI := galAction A K L B
    SMulCommClass (L ≃ₐ[K] L) A B := by
  letI := galAction A K L B
  refine ⟨fun σ a b => IsIntegralClosure.algebraMap_injective B A L ?_⟩
  rw [algebraMap_galAction, Algebra.smul_def, Algebra.smul_def, map_mul, map_mul, map_mul,
    algebraMap_galAction, ← IsScalarTower.algebraMap_apply A B L,
    IsScalarTower.algebraMap_apply A K L, AlgEquiv.commutes]

variable {A K L B}

theorem isFrobAt_iff_on (q : ℕ) (σ : L ≃ₐ[K] L) (Q : Ideal B) :
    letI := galAction A K L B
    IsFrobAt q σ Q ↔ IsFrobOn q σ Q := by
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
