import Mathlib.CategoryTheory.Monoidal.Category
import Mathlib.CategoryTheory.Category.Basic
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.LinearAlgebra.BilinearForm.Properties
import Mathlib.Algebra.Algebra.Bilinear

/-!
# QOU.AlgebraicSubstrate.substrate_self_duality

Self-duality of the algebraic substrate: the Frobenius form induces
a quasi-isomorphism `A ≃ ω_A•` in the derived category.

LaTeX label: `thm:aether-self-duality`
-/

set_option autoImplicit false


open CategoryTheory MonoidalCategory

namespace QOU.AlgebraicSubstrate

universe u v

/-- **Self-dual pairing data**: the object, comultiplication and
    Frobenius form that the self-duality morphism below consumes, and
    nothing else.

    This is a file-local minimal carrier, **not** a Frobenius–Hopf
    substrate.  It was named `FrobeniusHopfAether` until 2026-09-15,
    which collided — at the *fully qualified* name
    `QOU.AlgebraicSubstrate.FrobeniusHopfAether` — with the canonical
    eight-field structure in `frobenius-hopf-substrate.lean` and with a
    third three-field carrier in `categorical-reeb-derivation.lean`.
    Nothing imported two of the three, so the collision was latent
    rather than a build error; renamed per bean `qou-hmhw`.

    What it is NOT, and the difference is load-bearing: it carries no
    multiplication, no unit, no counit, no antipode and no laws — in
    particular neither snake identity, so the non-degeneracy the
    self-duality claim below appeals to is *not* available from this
    structure and is supplied as an external axiom.

    Ref: [kock2004] https://doi.org/10.1017/CBO9780511615443 -/
structure SelfDualPairingData (C : Type u) [Category.{v} C]
    [MonoidalCategory C] where
  /-- The underlying object `A` in `C`. -/
  obj : C
  /-- Comultiplication `Δ : A → A ⊗ A`. -/
  comul : obj ⟶ (obj ⊗ obj)
  /-- Frobenius form `λ : A → 𝟙`. -/
  frobeniusForm : obj ⟶ (𝟙_ C)

/-- The self-duality morphism `φ : A → A` induced by the Frobenius
    pairing. Constructed as the composition:

      A  →[Δ]  A ⊗ A  →[id ⊗ λ]  A ⊗ 𝟙  →[ρ]  A

    where Δ is comultiplication and λ is the Frobenius form.
    This is the categorical analog of `a ↦ Σ a₍₁₎ · λ(a₍₂₎)`. -/
def selfDualityMorphism {C : Type u} [Category.{v} C]
    [MonoidalCategory C] (S : SelfDualPairingData C) :
    S.obj ⟶ S.obj :=
  S.comul ≫ (S.obj ◁ S.frobeniusForm) ≫ (ρ_ S.obj).hom

/-- **The former axiom `substrate_self_duality_axiom` was false** (removed
    2026-11-15, with its wrapper `substrate_self_duality`). It claimed that
    `selfDualityMorphism S` is an isomorphism for *every*
    `SelfDualPairingData`, but that structure carries no counit or snake
    laws: `comul` and `frobeniusForm` are arbitrary morphisms. In `Type`, with
    `A = Bool` and `Δ b = (true, b)`, the morphism `φ` is constant at `true`,
    hence not injective. The true statement needs the Frobenius (snake)
    identities as fields; recorded as open in bean `qou-n2un`. -/
-- Ref: [kock2004] https://doi.org/10.1017/CBO9780511615443 §2.3
theorem not_selfDualityMorphism_isIso_unconstrained :
    ¬ ∀ S : SelfDualPairingData (Type), IsIso (selfDualityMorphism S) := by
  intro h
  let S : SelfDualPairingData (Type) := ⟨Bool, fun b => (true, b), fun _ => PUnit.unit⟩
  have hb : Function.Bijective (selfDualityMorphism S) := (isIso_iff_bijective _).mp (h S)
  exact Bool.noConfusion (hb.1 (a₁ := true) (a₂ := false) rfl)

end QOU.AlgebraicSubstrate

/-!
# Frobenius self-duality of a finite-dimensional algebra

Content block `thm:aether-self-duality` (and step (1) of
`prop:fiber-adjoint-involution`). For a finite-dimensional algebra `A` over a
field `K` with a Frobenius form `λ` (the pairing `⟨a, b⟩ = λ(ab)` is
non-degenerate), `a ↦ λ(a · −)` is a linear isomorphism `A ≃ A^*`. When `λ` is
symmetric, this isomorphism is a map of `A`-bimodules for the bimodule
structure `(x · f · y)(b) = f(y b x)` on `A^*`. The identification of `A^*`
with the rigid dualizing complex is cited [yekutieli-zhang1999-auslander-dualizing].
-/

namespace QOU.FrobeniusSelfDuality

open LinearMap

variable {K A : Type*} [Field K] [Ring A] [Algebra K A]

/-- The Frobenius pairing `⟨a, b⟩ = λ(ab)`. -/
def pairing (lam : A →ₗ[K] K) : LinearMap.BilinForm K A :=
  (LinearMap.mul K A).compr₂ lam

@[simp] theorem pairing_apply (lam : A →ₗ[K] K) (a b : A) : pairing lam a b = lam (a * b) := rfl

/-- **Self-duality.** A non-degenerate Frobenius pairing gives a linear
isomorphism `A ≃ A^*`, `a ↦ λ(a · −)`. -/
noncomputable def selfDual [FiniteDimensional K A] (lam : A →ₗ[K] K) (h : (pairing lam).Nondegenerate) :
    A ≃ₗ[K] Module.Dual K A :=
  (pairing lam).toDual h

theorem selfDual_apply [FiniteDimensional K A] (lam : A →ₗ[K] K) (h : (pairing lam).Nondegenerate) (a b : A) :
    selfDual lam h a b = lam (a * b) :=
  LinearMap.BilinForm.toDual_def h

/-- **Symmetry makes it a bimodule map.** If `λ(ab) = λ(ba)`, then
`φ(x a y)(b) = φ(a)(y b x)`, i.e. `φ(x · a · y) = x · φ(a) · y`. -/
theorem selfDual_bimodule [FiniteDimensional K A] (lam : A →ₗ[K] K) (h : (pairing lam).Nondegenerate)
    (hsym : ∀ a b : A, lam (a * b) = lam (b * a)) (x a y b : A) :
    selfDual lam h (x * a * y) b = selfDual lam h a (y * b * x) := by
  rw [selfDual_apply, selfDual_apply]
  calc lam (x * a * y * b) = lam (x * (a * (y * b))) := by simp only [mul_assoc]
    _ = lam (a * (y * b) * x) := hsym _ _
    _ = lam (a * (y * b * x)) := by simp only [mul_assoc]

/-- Without symmetry the same construction twists by the Nakayama
automorphism `ν`: if `λ(ab) = λ(b ν(a))`, then `φ(x a)(b) = φ(a)(b ν(x))`. -/
theorem selfDual_nakayama [FiniteDimensional K A] (lam : A →ₗ[K] K) (h : (pairing lam).Nondegenerate)
    (ν : A →ₐ[K] A) (hν : ∀ a b : A, lam (a * b) = lam (b * ν a)) (x a b : A) :
    selfDual lam h (x * a) b = selfDual lam h a (b * ν x) := by
  rw [selfDual_apply, selfDual_apply, mul_assoc, hν x, mul_assoc]

end QOU.FrobeniusSelfDuality
