import Mathlib.CategoryTheory.Monoidal.Category
import Mathlib.CategoryTheory.Category.Basic
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.LinearAlgebra.BilinearForm.Properties
import Mathlib.Algebra.Algebra.Bilinear
import MathlibExt.DualSurjective
import MathlibExt.RigidDual.Frobenius

/-!
# QOU.AlgebraicSubstrate.substrate_self_duality

Self-duality of the algebraic substrate. The first part records the
categorical self-duality morphism `A → A ⊗ A → A` built from a
comultiplication and a Frobenius form, and shows it need not be an
isomorphism without the Frobenius (snake) laws. The second part,
`QOU.FrobeniusSelfDuality`, proves that a linear form that represents every linear
form on a finitely generated projective algebra gives `A ≃ A^*`, a bimodule map when the form is
symmetric. The third part is the theorem of the content block,
`QOU.QuantumObservableUniverses.aether_self_duality`, over a commutative ring.
That `A^*` is rigid is `dual_rigid_bimodule` in `dual-rigid-bimodule.lean`.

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
    substrate; the canonical eight-field structure is in
    `frobenius-hopf-substrate.lean`.

    What it is NOT, and the difference is load-bearing: it carries no
    multiplication, no unit, no counit, no antipode and no laws — in
    particular neither snake identity, so the non-degeneracy the
    self-duality morphism below would need is *not* available from this
    structure (see `not_selfDualityMorphism_isIso_unconstrained`).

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

/-- **`selfDualityMorphism S` need not be an isomorphism.** It is not an
    isomorphism for every `SelfDualPairingData`, because that structure
    carries no counit or snake laws: `comul` and `frobeniusForm` are arbitrary morphisms. In `Type`, with
    `A = Bool` and `Δ b = (true, b)`, the morphism `φ` is constant at `true`,
    hence not injective. The true statement needs the Frobenius (snake)
    identities as fields; recorded as open in bean `qou-n2un`. -/
-- Ref: [kock2004] https://doi.org/10.1017/CBO9780511615443 §2.3
theorem not_selfDualityMorphism_isIso_unconstrained :
    ¬ ∀ S : SelfDualPairingData (Type), IsIso (selfDualityMorphism S) := by
  intro h
  let S : SelfDualPairingData (Type) := ⟨Bool, TypeCat.ofHom fun b => (true, b), TypeCat.ofHom fun _ => PUnit.unit⟩
  have hb : Function.Bijective (selfDualityMorphism S) := (isIso_iff_bijective _).mp (h S)
  exact Bool.noConfusion (hb.1 (a₁ := true) (a₂ := false) rfl)

end QOU.AlgebraicSubstrate

/-!
# Frobenius self-duality of a finitely generated projective algebra

Content block `thm:aether-self-duality` (and step (1) of
`prop:fiber-adjoint-involution`). Let `A` be an algebra over a commutative ring
`K`, finitely generated and projective as a module, and `λ` a linear form such that
every linear form on `A` is `λ(a · −)` for some `a`. Over a field this says that the
pairing `⟨a, b⟩ = λ(ab)` is non-degenerate. Then `a ↦ λ(a · −)` is a linear
isomorphism `A ≃ A^*`. When `λ` is
symmetric, this isomorphism is a map of `A`-bimodules for the bimodule
structure `(x · f · y)(b) = f(y b x)` on `A^*`.
-/

namespace QOU.FrobeniusSelfDuality

open LinearMap

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]

/-- The Frobenius pairing `⟨a, b⟩ = λ(ab)`. -/
def pairing (lam : A →ₗ[K] K) : LinearMap.BilinForm K A :=
  (LinearMap.mul K A).compr₂ lam

@[simp] theorem pairing_apply (lam : A →ₗ[K] K) (a b : A) : pairing lam a b = lam (a * b) := rfl

variable [Module.Finite K A] [Module.Projective K A]

/-- **Self-duality.** A Frobenius pairing that represents every linear form gives a linear
isomorphism `A ≃ A^*`, `a ↦ λ(a · −)`. -/
noncomputable def selfDual (lam : A →ₗ[K] K) (h : Function.Surjective (pairing lam)) :
    A ≃ₗ[K] Module.Dual K A :=
  LinearEquiv.ofBijective (pairing lam) (MathlibExt.bijective_of_surjective_dual h)

theorem selfDual_apply (lam : A →ₗ[K] K) (h : Function.Surjective (pairing lam))
    (a b : A) : selfDual lam h a b = lam (a * b) :=
  rfl

/-- **Symmetry makes it a bimodule map.** If `λ(ab) = λ(ba)`, then
`φ(x a y)(b) = φ(a)(y b x)`, i.e. `φ(x · a · y) = x · φ(a) · y`. -/
theorem selfDual_bimodule (lam : A →ₗ[K] K) (h : Function.Surjective (pairing lam))
    (hsym : ∀ a b : A, lam (a * b) = lam (b * a)) (x a y b : A) :
    selfDual lam h (x * a * y) b = selfDual lam h a (y * b * x) := by
  rw [selfDual_apply, selfDual_apply]
  calc lam (x * a * y * b) = lam (x * (a * (y * b))) := by simp only [mul_assoc]
    _ = lam (a * (y * b) * x) := hsym _ _
    _ = lam (a * (y * b * x)) := by simp only [mul_assoc]

/-- Without symmetry the same construction twists by the Nakayama
automorphism `ν`: if `λ(ab) = λ(b ν(a))`, then `φ(x a)(b) = φ(a)(b ν(x))`. -/
theorem selfDual_nakayama (lam : A →ₗ[K] K) (h : Function.Surjective (pairing lam))
    (ν : A →ₐ[K] A) (hν : ∀ a b : A, lam (a * b) = lam (b * ν a)) (x a b : A) :
    selfDual lam h (x * a) b = selfDual lam h a (b * ν x) := by
  rw [selfDual_apply, selfDual_apply, mul_assoc, hν x, mul_assoc]

end QOU.FrobeniusSelfDuality

/-!
# Self-duality over a commutative ring

`A` is an algebra over a commutative ring `R`, finite and projective as a module, and `Omega R A` is its dual
with the actions `(x f y)(b) = f (y b x)`.
-/

section RigidDual

open MulOpposite MathlibExt.RigidDual

namespace QOU.QuantumObservableUniverses

/-- **Self-duality of the algebraic layer.** For a Frobenius form `lam` on `A`:

1. `a ↦ lam (a · -)` is an isomorphism `φ` onto the dual, and one of bimodules when `lam` is symmetric;
2. there is exactly one automorphism `ν` with `lam (a b) = lam (b (ν a))`, and `ψ a = lam (- · a)` is an
   isomorphism onto the dual with `ψ (x a (ν y)) = x (ψ a) y`;
3. the Frobenius forms on `A` are the `lam (u · -)` for the units `u`, each for one `u`;
4. if `lam` is symmetric, `lam (u · -)` is symmetric exactly for central `u`;
5. `A` and its dual are isomorphic as bimodules exactly when `A` has a symmetric Frobenius form. -/
theorem aether_self_duality {R A : Type*} [CommRing R] [Ring A] [Algebra R A] [Module.Finite R A]
    [Module.Projective R A] {lam : A →ₗ[R] R} (h : IsFrobenius lam) :
    (∃ φ : A ≃ₗ[R] Omega R A, (∀ a b, φ a b = lam (a * b)) ∧
      ((∀ a b, lam (a * b) = lam (b * a)) → ∀ x a y : A, φ (x * a * y) = x • op y • φ a)) ∧
    (∃! ν : A ≃ₐ[R] A, ∀ a b, lam (a * b) = lam (b * ν a)) ∧
    (∀ ν : A ≃ₐ[R] A, (∀ a b, lam (a * b) = lam (b * ν a)) →
      ∃ ψ : A ≃ₗ[R] Omega R A, (∀ a b, ψ a b = lam (b * a)) ∧ ∀ x a y : A, ψ (x * a * ν y) = x • op y • ψ a) ∧
    (∀ lam' : A →ₗ[R] R, IsFrobenius lam' ↔ ∃! u : Aˣ, ∀ b, lam' b = lam (u * b)) ∧
    ((∀ a b, lam (a * b) = lam (b * a)) → ∀ u : A,
      (∀ a b, lam (u * (a * b)) = lam (u * (b * a))) ↔ u ∈ Set.center A) ∧
    ((∃ e : A ≃ₗ[R] Omega R A, ∀ x a y : A, e (x * a * y) = x • op y • e a) ↔
      ∃ lam' : A →ₗ[R] R, IsFrobenius lam' ∧ ∀ a b, lam' (a * b) = lam' (b * a)) := by
  refine ⟨?_, h.existsUnique_nakayama, fun _ => h.exists_twisted_iso, h.iff_unit, h.symm_iff_central,
    exists_bimodule_iso_iff⟩
  let φ : A ≃ₗ[R] Omega R A := LinearEquiv.ofBijective
    { toFun := fun a => (show Omega R A from lam ∘ₗ LinearMap.mulLeft R a)
      map_add' := fun a a' => Omega.ext fun b => (congrArg lam (add_mul a a' b)).trans (map_add lam _ _)
      map_smul' := fun r a => Omega.ext fun b => (congrArg lam (smul_mul_assoc r a b)).trans (map_smul lam _ _) } h
  refine ⟨φ, fun _ _ => rfl, fun hs x a y => Omega.ext fun b => ?_⟩
  change lam (x * a * y * b) = lam (a * (y * (b * x)))
  rw [mul_assoc, mul_assoc, hs]
  simp only [mul_assoc]

end QOU.QuantumObservableUniverses

end RigidDual
