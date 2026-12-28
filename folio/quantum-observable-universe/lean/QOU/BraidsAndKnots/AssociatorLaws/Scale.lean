import MathlibExt.TranscendentalAdjoint
import QOU.BraidsAndKnots.AssociatorLaws.Nilpotent
import QOU.BraidsAndKnots.AssociatorLaws.Twist

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Deforming along a multiple of an infinitesimal braiding

Bean `qou-tnz5`. Let `t` be an infinitesimal braiding of an `R`-linear symmetric monoidal category
and `c ∈ R`. To deform along `c t` one needs an admissible family for `c t`. `AdmFamily.ofScale` builds
it from a family that does not depend on `c`: a `TensorFamily`, additive groups of endomorphisms
containing `t` and stable under tensoring, such that the associator admits `c A` for every member
`A`. An infinitesimal twist is multiplied by `c` in the same way (`InfTwist.scale`).

Base ring (§7c): an arbitrary commutative ring. Sorry-free.
-/

universe v u w

namespace QOU.KZ.AssociatorLaws

open CategoryTheory MonoidalCategory

section Algebraic

open Polynomial Algebra.IsAlgebraic QOU.KZ.FuchsianFormal

variable {K : Type*} {F : Type*} [CommRing K] [CharZero K] [CommRing F] [Algebra K F]
  {c : F} {A B D : Type*} [Ring A] [Algebra F A] [Ring B] [Algebra F B] [Ring D] [Algebra F D]

/-- A generic multiple of an algebraic element is non-resonant. Generic means that `q(c)` is a unit
for every nonzero polynomial `q` over `K`. -/
theorem nonResonant_smul (hc : ∀ q : K[X], q ≠ 0 → IsUnit (aeval c q)) {a : A} {p : K[X]}
    (hp : p ≠ 0) (h : aeval a (p.map (algebraMap K F)) = 0) : NonResonant (c • a) :=
  fun _ hk => bijective_natCast_sub_ad_smul hc hp h hk

/-- The same for a pair, and for its image under a map of algebras. -/
theorem nonResonant_smul_pair (hc : ∀ q : K[X], q ≠ 0 → IsUnit (aeval c q)) (φ : A × B →ₐ[F] D)
    {a : A} {b : B} {p q : K[X]} (hp : p ≠ 0) (hq : q ≠ 0)
    (h : aeval a (p.map (algebraMap K F)) = 0) (h' : aeval b (q.map (algebraMap K F)) = 0) :
    NonResonant (c • a, c • b) ∧ NonResonant (φ (c • a, c • b)) := by
  have h0 := aeval_prodMk h h'
  have h1 : NonResonant (c • (a, b)) := fun _ hk => bijective_natCast_sub_ad_smul_of_mul hc hp hq h0 hk
  have h2 : NonResonant (c • φ (a, b)) := fun _ hk =>
    bijective_natCast_sub_ad_smul_of_mul hc hp hq (aeval_pair φ h h') hk
  rw [← map_smul] at h2
  rw [Prod.smul_mk] at h1 h2
  exact ⟨h1, h2⟩

end Algebraic

variable {C : Type u} [Category.{v} C] [Preadditive C] [MonoidalCategory C]
  [MonoidalPreadditive C] [SymmetricCategory C]

/-- Additive groups of endomorphisms which contain the infinitesimal braiding and are stable under
tensoring and re-bracketing. -/
structure TensorFamily (I : InfBraiding C) where
  /-- The group of endomorphisms of `X`. -/
  S : ∀ X : C, AddSubgroup (End X)
  /-- The infinitesimal braiding is in the family. -/
  t_mem : ∀ X Y : C, I.t X Y ∈ S (X ⊗ Y)
  /-- Stability under tensoring on the right. -/
  right_mem : ∀ {X : C} (Z : C) {A : End X}, A ∈ S X → whiskerRightHom X Z A ∈ S (X ⊗ Z)
  /-- Stability under tensoring on the left. -/
  left_mem : ∀ (W : C) {X : C} {A : End X}, A ∈ S X → whiskerLeftHom W X A ∈ S (W ⊗ X)
  /-- Stability under re-bracketing. -/
  assoc_mem : ∀ {X Y Z : C} {A : End (X ⊗ Y ⊗ Z)}, A ∈ S _ → conj (α_ X Y Z) A ∈ S _

variable {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]

/-- **The admissible family of `c t`**, for a scale `c` such that the associator admits `c A` for
every member `A` of a family containing `t`. -/
def AdmFamily.ofScale {Ψ : CatAssociator C} {I : InfBraiding C} (F : TensorFamily I) (c : R)
    (adm : ∀ {X : C} {A : End X}, A ∈ F.S X → Ψ.Adm (X := X) (c • A))
    (joint : ∀ {X Y : C} {A : End X} {B : End Y}, A ∈ F.S X → B ∈ F.S Y →
      Ψ.Joint (c • A) (c • B)) : AdmFamily Ψ (I.scale c) where
  S X := (F.S X).map (DistribSMul.toAddMonoidHom (End X) c)
  adm h := by
    obtain ⟨A, hA, rfl⟩ := h
    exact adm hA
  joint h h' := by
    obtain ⟨A, hA, rfl⟩ := h
    obtain ⟨B, hB, rfl⟩ := h'
    exact joint hA hB
  t_mem X Y := ⟨I.t X Y, F.t_mem X Y, rfl⟩
  right_mem Z _ h := by
    obtain ⟨A, hA, rfl⟩ := h
    exact ⟨_, F.right_mem Z hA, End.ext (MonoidalLinear.smul_whiskerRight c _ Z).symm⟩
  left_mem W _ _ h := by
    obtain ⟨A, hA, rfl⟩ := h
    exact ⟨_, F.left_mem W hA, End.ext (MonoidalLinear.whiskerLeft_smul W c _).symm⟩
  assoc_mem {X Y Z} _ h := by
    obtain ⟨A, hA, rfl⟩ := h
    refine ⟨_, F.assoc_mem hA, ?_⟩
    refine End.ext ?_
    change c • ((α_ X Y Z).hom ≫ A.asHom ≫ (α_ X Y Z).inv) =
      (α_ X Y Z).hom ≫ (c • A.asHom) ≫ (α_ X Y Z).inv
    rw [Linear.smul_comp, Linear.comp_smul]

/-- A multiple of an infinitesimal twist is an infinitesimal twist of the multiple. -/
def InfTwist.scale {I : InfBraiding C} (T : InfTwist I) (c : R) : InfTwist (I.scale c) where
  c X := c • T.c X
  natural f := by
    change (c • _) ≫ f = f ≫ (c • _)
    rw [Linear.smul_comp, Linear.comp_smul]
    exact congrArg (c • ·) (T.natural f)
  tensor X Y := by
    have h : (T.c (X ⊗ Y)).asHom = (T.c X).asHom ▷ Y +
        X ◁ (T.c Y).asHom + ((I.t X Y).asHom +
          (I.t X Y).asHom) := congrArg End.asHom (T.tensor X Y)
    refine End.ext ?_
    change c • (T.c (X ⊗ Y)).asHom =
      (c • (T.c X).asHom) ▷ Y + X ◁ (c • (T.c Y).asHom) +
        (c • (I.t X Y).asHom + c • (I.t X Y).asHom)
    rw [h, smul_add, smul_add, smul_add, MonoidalLinear.smul_whiskerRight,
      MonoidalLinear.whiskerLeft_smul]

end QOU.KZ.AssociatorLaws
