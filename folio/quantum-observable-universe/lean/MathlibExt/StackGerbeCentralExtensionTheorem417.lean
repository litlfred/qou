/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.GerbeCentralExtensionAndCocycleComparison
import Mathlib.Algebra.Group.Pi.Basic
import Mathlib.Data.ZMod.Basic

/-!
# Stack-Level Central Extensions of Gerbes (Def 3.21) and Yekutieli Theorem 4.17 (`qou-533l`)

Completes Tiers T3–T4 of the Yekutieli central-extension-of-gerbes programme (bean `qou-533l`;
Yekutieli, *Central Extensions of Gerbes*, Adv. Math. 225 (2010), arXiv:0801.0083 §3–4,
Def 3.11, Prop 3.19, Def 3.21, Construction 4.9, Lemmas 4.10–4.11, Prop 4.14, Def 4.15,
Thm 4.17, and Breen's Remark 4.19) with `0 sorry`, `0` custom axioms, `0` `Real.*` imports,
and `0` `iff` conditions carried as structure fields:

1. **§1 — Genuine `CommGroup` Structure on `CechGerbe.H2 U 𝒜` & Cover Refinement:**
   - Introduces the diamond-free `Prop`-valued typeclass `IsCommPresheaf 𝒜` on `𝒜 : Cᵒᵖ ⥤ GrpCat`
     (automatically satisfied by the kernel `𝒜` of any `PresheafCentralExtension`).
   - Equips `TwoCochain U 𝒜`, `TwoCocycle U 𝒜`, and the quotient `CechGerbe.H2 U 𝒜` with genuine
     `CommGroup` instances whose identity coincides definitionally with `CechGerbe`'s `One`,
     together with the quotient homomorphism `TwoCocycle.classMonoidHom` and cover-refinement
     homomorphism `pullH2Hom`.

2. **§2 — Stack-Level Abelian-Banded Central Extension of Gerbes (Yekutieli Def 3.21):**
   - Defines `StackGerbeCentralExtension J 𝒜` over an arbitrary Grothendieck site `(C, J)`:
     groupoid-enriched fibered categories `ℰ` and `𝒢` presented via object types `ObjE`, `ObjG`
     and `J`-sheaves of 1-isomorphisms `IsoE`, `IsoG` (avoiding dependent `Eq.rec` casts),
     gerbe local connectedness on `(C, J)`, a 1-morphism `F = (mapObj, mapIso) : ℰ → 𝒢`
     satisfying Yekutieli's weak-epimorphism axioms (Def 3.11: locally essentially surjective on
     objects and locally surjective on 1-isomorphisms), and a central `𝒜`-band kernel embedding
     `bandInl` satisfying Prop 3.19 `(♢)` and Def 3.21 exactness `ker(Aut_ℰ(i) → Aut_𝒢(F(i))) = 𝒜`.
   - Carries **zero** lifting `iff` fields: every structure field is a sheaf, groupoid, gerbe,
     weak-epimorphism, or central-kernel axiom from Yekutieli §1–3.

3. **§3 — Construction 4.9, Breen Lifting Gerbe, and Theorem 4.17 (`gerbeLiftExists_iff_obstructionClass_eq_one`):**
   - From a local lift datum `LocalLiftDatum E U j` (Construction 4.9), derives the triple-overlap
     obstruction 2-cochain `obsCochain`, proves the quadruple-overlap 2-cocycle law `obsCocycle`
     (Lemma 4.10), defines `obstructionClass : H2 U 𝒜` (Def 4.15), proves independence of the
     overlap 1-isomorphism lifts (Lemma 4.11a) and invariance under global target 1-isomorphisms
     (Prop 4.14), and identifies Breen's lifting `𝒜`-gerbe (Remark 4.19) with
     `cocycleToBandedGerbe D.obsCocycle` from `GerbeCentralExtensionAndCocycleComparison`.
   - Proves **Stack-Level Yekutieli Theorem 4.17 (`gerbeLiftExists_iff_obstructionClass_eq_one`)**
     using `StackEffectiveDescentOn` and Grothendieck sheaf amalgamation (`Presieve.IsSheaf.amalgamate`)
     on `IsoG (mapObj i) j`, plus the **Unconstrained Site Torsor-Gerbe Theorem 4.17
     (`torsorGerbeLiftExists_iff_obstructionClass_eq_one`)** for `MulSheafTorsor`.

4. **§4 — Tower Lifting Condition & Non-Vacuous `ofAbelianBandedGerbeTower` (`ZMod 2`/`ZMod 4`):**
   - Proves `GerbeTowerLiftingCondition.ofAbelianBandedGerbeTower` and
     `GerbeTowerLiftingCondition.ofSiteTorsorGerbeTower` over `∏ₙ Additive (H2 (U n) (𝒜 n))`.
   - Instantiates the concrete central extension
     `1 → Multiplicative (ZMod 2) → Multiplicative (ZMod 4) → Multiplicative (ZMod 2) → 1`
     over the delooping groupoid `DeloopingGroupoid (Multiplicative (ZMod 2))`, proving both
     `obstructionClass = 1` (unobstructed level, lift `Nonempty`) and `obstructionClass ≠ 1`
     (obstructed level, lift `IsEmpty`, witnessing `Nontrivial (H2 U 𝒜)`).
   - **Scope Note (`qou-533l` / `qou-lx8f`):** Tiers T1–T4 of `qou-533l` are completed here;
     perpetual non-vanishing across a jet-prolongation tower remains a separate conditional
     hypothesis per the 2026-11-15/2026-11-27 owner rulings on `qou-lx8f`.

-- Ref: [yekutieli2010] A. Yekutieli, Central Extensions of Gerbes, Adv. Math. 225 (2010), arXiv:0801.0083.
-- Ref: [nikolaus-waldorf2013] T. Nikolaus, K. Waldorf, Four Equivalent Versions of Non-Abelian Gerbes, arXiv:1103.4815.
-/

set_option autoImplicit false

universe w' w v u

namespace MathlibExt.StackGerbeCentralExtensionTheorem417

open CategoryTheory Opposite
open _root_.CentralExtension
open CentralExtension.CechGerbe
open StackGerbe
open MathlibExt.GerbeCentralExtensionAndCocycleComparison

/-! ## §1. `IsCommPresheaf` and Genuine `CommGroup` Structure on `CechGerbe.H2 U 𝒜` -/

section CechH2CommGroup

variable {C : Type u} [Category.{v} C] {I : Type w'} {U : I → C}

/-- Diamond-free commutativity predicate for a presheaf of groups `𝒜 : Cᵒᵖ ⥤ GrpCat.{w}`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1` — commutative
    coefficient predicate for Čech 2-cohomology of `GrpCat`-valued presheaves. -/
class IsCommPresheaf (𝒜 : Cᵒᵖ ⥤ GrpCat.{w}) : Prop where
  /-- Every section group `𝒜.obj T` has commutative multiplication. -/
  comm : ∀ (T : Cᵒᵖ) (x y : 𝒜.obj T), x * y = y * x

/-- Every `PresheafCentralExtension 𝒜 𝓔 𝒢` equips its kernel band `𝒜` with `IsCommPresheaf`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1` — kernel commutativity
    for central extensions of presheaves of groups. -/
theorem isCommPresheaf_of_presheafCentralExtension {𝒜 𝓔 𝒢 : Cᵒᵖ ⥤ GrpCat.{w}}
    (X : PresheafCentralExtension 𝒜 𝓔 𝒢) : IsCommPresheaf 𝒜 :=
  ⟨X.comm⟩

/-- Pointwise `Group` instance on `(F ⋙ forget GrpCat).obj T` for universe-polymorphic `C`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1` — `Group` on
    `F ⋙ forget GrpCat`. -/
instance instGroupObjForgetGrpCatUniv (F : Cᵒᵖ ⥤ GrpCat.{w}) (T : Cᵒᵖ) :
    Group ((F ⋙ forget GrpCat).obj T) :=
  inferInstanceAs (Group (F.obj T))

/-- Pointwise `CommGroup` instance on `𝒜.obj T` when `[IsCommPresheaf 𝒜]`, extending `GrpCat`'s
existing `Group (𝒜.obj T)` definitionally.

    TODO upstream: `Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1` — `CommGroup` on
    sections of `IsCommPresheaf`. -/
instance instCommGroupObjGrpCat (𝒜 : Cᵒᵖ ⥤ GrpCat.{w}) [IsCommPresheaf 𝒜] (T : Cᵒᵖ) :
    CommGroup (𝒜.obj T) :=
  { (inferInstance : Group (𝒜.obj T)) with mul_comm := IsCommPresheaf.comm T }

/-- Pointwise `CommGroup` instance on `(𝒜 ⋙ forget GrpCat).obj T` when `[IsCommPresheaf 𝒜]`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1` — `CommGroup` on
    sections of `𝒜 ⋙ forget GrpCat`. -/
instance instCommGroupObjForgetGrpCatUniv (𝒜 : Cᵒᵖ ⥤ GrpCat.{w}) [IsCommPresheaf 𝒜] (T : Cᵒᵖ) :
    CommGroup ((𝒜 ⋙ forget GrpCat).obj T) :=
  inferInstanceAs (CommGroup (𝒜.obj T))

/-- Identity 2-cochain on `U` valued in `F`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1` — `One` on `TwoCochain`. -/
instance instOneTwoCochain {F : Cᵒᵖ ⥤ GrpCat.{w}} : One (TwoCochain U F) where
  one :=
    { ev := fun _ _ _ _ _ _ _ => 1
      ev_precomp := fun _ _ _ _ _ _ _ _ _ => map_one _ }

/-- Pointwise product of 2-cochains on `U` valued in `F`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1` — `Mul` on `TwoCochain`. -/
instance instMulTwoCochain {F : Cᵒᵖ ⥤ GrpCat.{w}} : Mul (TwoCochain U F) where
  mul c₁ c₂ :=
    { ev := fun i j k _ a b d => c₁.ev i j k a b d * c₂.ev i j k a b d
      ev_precomp := fun i j k _ _ φ a b d => by
        simp only [map_mul, c₁.ev_precomp, c₂.ev_precomp] }

/-- Pointwise inverse of a 2-cochain on `U` valued in `F`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1` — `Inv` on `TwoCochain`. -/
instance instInvTwoCochain {F : Cᵒᵖ ⥤ GrpCat.{w}} : Inv (TwoCochain U F) where
  inv c :=
    { ev := fun i j k _ a b d => (c.ev i j k a b d)⁻¹
      ev_precomp := fun i j k _ _ φ a b d => by
        simp only [map_inv, c.ev_precomp] }

/-- Pointwise `Group` structure on `TwoCochain U F`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1` — `Group` on `TwoCochain`. -/
instance instGroupTwoCochain {F : Cᵒᵖ ⥤ GrpCat.{w}} : Group (TwoCochain U F) where
  mul_assoc a b c := by ext i j k T f g h; exact mul_assoc _ _ _
  one_mul a := by ext i j k T f g h; exact one_mul _
  mul_one a := by ext i j k T f g h; exact mul_one _
  inv_mul_cancel a := by ext i j k T f g h; exact inv_mul_cancel _

/-- Pointwise `CommGroup` structure on `TwoCochain U 𝒜` when `[IsCommPresheaf 𝒜]`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1` — `CommGroup` on
    `TwoCochain` for commutative group presheaves. -/
instance instCommGroupTwoCochain {𝒜 : Cᵒᵖ ⥤ GrpCat.{w}} [IsCommPresheaf 𝒜] :
    CommGroup (TwoCochain U 𝒜) where
  mul_comm a b := by
    ext i j k T f g h
    exact IsCommPresheaf.comm (op T) _ _

/-- Extensionality for Čech 2-cocycles `TwoCocycle U 𝒜`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — extensionality of `TwoCocycle`. -/
@[ext]
theorem twoCocycle_ext {𝒜 : Cᵒᵖ ⥤ GrpCat.{w}} {c₁ c₂ : TwoCocycle U 𝒜}
    (h : ∀ (i j k : I) ⦃T : C⦄ (a : T ⟶ U i) (b : T ⟶ U j) (d : T ⟶ U k),
      c₁.ev i j k a b d = c₂.ev i j k a b d) : c₁ = c₂ := by
  cases c₁
  cases c₂
  congr
  ext i j k T a b d
  exact h i j k a b d

/-- `One` instance on `TwoCocycle U 𝒜`, agreeing definitionally with `TwoCocycle.one`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — `One` on `TwoCocycle`. -/
instance instOneTwoCocycle {𝒜 : Cᵒᵖ ⥤ GrpCat.{w}} : One (TwoCocycle U 𝒜) where
  one := TwoCocycle.one

/-- Pointwise multiplication of Čech 2-cocycles for commutative `𝒜`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — `Mul` on `TwoCocycle`. -/
instance instMulTwoCocycle {𝒜 : Cᵒᵖ ⥤ GrpCat.{w}} [IsCommPresheaf 𝒜] :
    Mul (TwoCocycle U 𝒜) where
  mul c₁ c₂ :=
    { toTwoCochain := c₁.toTwoCochain * c₂.toTwoCochain
      cocycle := fun i j k l T a b c d => by
        letI : CommGroup (𝒜.obj (op T)) :=
          { (inferInstance : Group _) with mul_comm := IsCommPresheaf.comm _ }
        have h₁ := c₁.cocycle i j k l a b c d
        have h₂ := c₂.cocycle i j k l a b c d
        change (c₁.ev i j k a b c * c₂.ev i j k a b c) *
            (c₁.ev i k l a c d * c₂.ev i k l a c d) =
          (c₁.ev j k l b c d * c₂.ev j k l b c d) *
            (c₁.ev i j l a b d * c₂.ev i j l a b d)
        calc (c₁.ev i j k a b c * c₂.ev i j k a b c) *
              (c₁.ev i k l a c d * c₂.ev i k l a c d)
            = (c₁.ev i j k a b c * c₁.ev i k l a c d) *
                (c₂.ev i j k a b c * c₂.ev i k l a c d) := by
              simp only [mul_assoc, mul_left_comm]
          _ = (c₁.ev j k l b c d * c₁.ev i j l a b d) *
                (c₂.ev j k l b c d * c₂.ev i j l a b d) := by
              rw [h₁, h₂]
          _ = (c₁.ev j k l b c d * c₂.ev j k l b c d) *
                (c₁.ev i j l a b d * c₂.ev i j l a b d) := by
              simp only [mul_assoc, mul_left_comm] }

/-- Pointwise inversion of Čech 2-cocycles for commutative `𝒜`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — `Inv` on `TwoCocycle`. -/
instance instInvTwoCocycle {𝒜 : Cᵒᵖ ⥤ GrpCat.{w}} [IsCommPresheaf 𝒜] :
    Inv (TwoCocycle U 𝒜) where
  inv c₁ :=
    { toTwoCochain := c₁.toTwoCochain⁻¹
      cocycle := fun i j k l T a b c d => by
        letI : CommGroup (𝒜.obj (op T)) :=
          { (inferInstance : Group _) with mul_comm := IsCommPresheaf.comm _ }
        have h₁ := c₁.cocycle i j k l a b c d
        change (c₁.ev i j k a b c)⁻¹ * (c₁.ev i k l a c d)⁻¹ =
          (c₁.ev j k l b c d)⁻¹ * (c₁.ev i j l a b d)⁻¹
        rw [← mul_inv, ← mul_inv, h₁] }

/-- `CommGroup` structure on `TwoCocycle U 𝒜` when `[IsCommPresheaf 𝒜]`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — `CommGroup` on `TwoCocycle`. -/
instance instCommGroupTwoCocycle {𝒜 : Cᵒᵖ ⥤ GrpCat.{w}} [IsCommPresheaf 𝒜] :
    CommGroup (TwoCocycle U 𝒜) where
  mul_assoc a b c := by ext i j k T f g h; exact mul_assoc _ _ _
  one_mul a := by ext i j k T f g h; exact one_mul _
  mul_one a := by ext i j k T f g h; exact mul_one _
  inv_mul_cancel a := by ext i j k T f g h; exact inv_mul_cancel _
  mul_comm a b := by ext i j k T f g h; exact IsCommPresheaf.comm (op T) _ _

/-- Coboundary equivalence `TwoCocycle.Rel` is compatible with multiplication.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — congruence of `TwoCocycle.Rel` under `*`. -/
theorem twoCocycle_rel_mul {𝒜 : Cᵒᵖ ⥤ GrpCat.{w}} [IsCommPresheaf 𝒜]
    {c₁ c₁' c₂ c₂' : TwoCocycle U 𝒜}
    (h₁ : TwoCocycle.Rel c₁ c₁') (h₂ : TwoCocycle.Rel c₂ c₂') :
    TwoCocycle.Rel (c₁ * c₂) (c₁' * c₂') := by
  rcases h₁ with ⟨α₁, hα₁⟩
  rcases h₂ with ⟨α₂, hα₂⟩
  refine ⟨α₁ * α₂, fun i j k T a b d => ?_⟩
  letI : CommGroup (𝒜.obj (op T)) :=
    { (inferInstance : Group _) with mul_comm := IsCommPresheaf.comm _ }
  change c₁'.ev i j k a b d * c₂'.ev i j k a b d =
    (c₁.ev i j k a b d * c₂.ev i j k a b d) *
      ((α₁ * α₂).ev i j a b * (α₁ * α₂).ev j k b d * ((α₁ * α₂).ev i k a d)⁻¹)
  simp only [PresheafOfGroups.OneCochain.mul_ev, hα₁, hα₂, mul_inv]
  simp only [mul_assoc, mul_comm, mul_left_comm]

/-- Coboundary equivalence `TwoCocycle.Rel` is compatible with inversion.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — congruence of `TwoCocycle.Rel` under `⁻¹`. -/
theorem twoCocycle_rel_inv {𝒜 : Cᵒᵖ ⥤ GrpCat.{w}} [IsCommPresheaf 𝒜]
    {c₁ c₂ : TwoCocycle U 𝒜} (h : TwoCocycle.Rel c₁ c₂) :
    TwoCocycle.Rel c₁⁻¹ c₂⁻¹ := by
  rcases h with ⟨α, hα⟩
  refine ⟨α⁻¹, fun i j k T a b d => ?_⟩
  letI : CommGroup (𝒜.obj (op T)) :=
    { (inferInstance : Group _) with mul_comm := IsCommPresheaf.comm _ }
  change (c₂.ev i j k a b d)⁻¹ =
    (c₁.ev i j k a b d)⁻¹ *
      ((α⁻¹).ev i j a b * (α⁻¹).ev j k b d * ((α⁻¹).ev i k a d)⁻¹)
  simp only [PresheafOfGroups.OneCochain.inv_ev, hα, mul_inv, inv_inv]

/-- Quotient multiplication on Čech second cohomology `H2 U 𝒜`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — `Mul` on `CechGerbe.H2`. -/
instance instMulCechH2 {𝒜 : Cᵒᵖ ⥤ GrpCat.{w}} [IsCommPresheaf 𝒜] :
    Mul (H2 U 𝒜) where
  mul := Quot.lift₂ (fun c₁ c₂ => (c₁ * c₂).class)
    (fun _ _ _ h => Quot.sound (twoCocycle_rel_mul (TwoCocycle.equivalence_rel
      IsCommPresheaf.comm |>.refl _) h))
    (fun _ _ _ h => Quot.sound (twoCocycle_rel_mul h (TwoCocycle.equivalence_rel
      IsCommPresheaf.comm |>.refl _)))

/-- Quotient inversion on Čech second cohomology `H2 U 𝒜`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — `Inv` on `CechGerbe.H2`. -/
instance instInvCechH2 {𝒜 : Cᵒᵖ ⥤ GrpCat.{w}} [IsCommPresheaf 𝒜] :
    Inv (H2 U 𝒜) where
  inv := Quot.lift (fun c => (c⁻¹).class)
    (fun _ _ h => Quot.sound (twoCocycle_rel_inv h))

/-- **Genuine `CommGroup` instance on Čech second cohomology `CechGerbe.H2 U 𝒜`** when
`[IsCommPresheaf 𝒜]`, reusing `CechGerbe`'s `One` instance definitionally (`1 = TwoCocycle.one.class`).

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — `CommGroup` structure on `H2 U 𝒜`. -/
instance instCommGroupCechH2 {𝒜 : Cᵒᵖ ⥤ GrpCat.{w}} [IsCommPresheaf 𝒜] :
    CommGroup (H2 U 𝒜) where
  one := (1 : H2 U 𝒜)
  mul_assoc := by
    rintro ⟨a⟩ ⟨b⟩ ⟨c⟩
    exact congrArg TwoCocycle.class (mul_assoc a b c)
  one_mul := by
    rintro ⟨a⟩
    exact congrArg TwoCocycle.class (one_mul a)
  mul_one := by
    rintro ⟨a⟩
    exact congrArg TwoCocycle.class (mul_one a)
  inv_mul_cancel := by
    rintro ⟨a⟩
    exact congrArg TwoCocycle.class (inv_mul_cancel a)
  mul_comm := by
    rintro ⟨a⟩ ⟨b⟩
    exact congrArg TwoCocycle.class (mul_comm a b)

/-- Canonical quotient homomorphism `TwoCocycle U 𝒜 →* H2 U 𝒜`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — cohomology class homomorphism. -/
def classMonoidHom {𝒜 : Cᵒᵖ ⥤ GrpCat.{w}} [IsCommPresheaf 𝒜] :
    TwoCocycle U 𝒜 →* H2 U 𝒜 where
  toFun := TwoCocycle.class
  map_one' := rfl
  map_mul' _ _ := rfl

/-- Pullback of a Čech 2-cocycle along a refinement `(r, f)` of `U` by `V : I' → C`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — cover-refinement pullback on `TwoCocycle`. -/
def pullTwoCocycle {I' : Type w'} {V : I' → C} (r : I' → I) (f : ∀ j, V j ⟶ U (r j))
    {𝒜 : Cᵒᵖ ⥤ GrpCat.{w}} (c : TwoCocycle U 𝒜) : TwoCocycle V 𝒜 where
  toTwoCochain := pullTwoCochain U r f c.toTwoCochain
  cocycle _ _ _ _ _ a b d e := c.cocycle _ _ _ _ (a ≫ f _) (b ≫ f _) (d ≫ f _) (e ≫ f _)

/-- Cover-refinement group homomorphism `H2 U 𝒜 →* H2 V 𝒜` induced by `f : ∀ j, V j ⟶ U (r j)`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — functoriality of `H2` under cover refinement. -/
def pullH2Hom {I' : Type w'} {V : I' → C} (r : I' → I) (f : ∀ j, V j ⟶ U (r j))
    {𝒜 : Cᵒᵖ ⥤ GrpCat.{w}} [IsCommPresheaf 𝒜] : H2 U 𝒜 →* H2 V 𝒜 where
  toFun := Quot.lift (fun c => (pullTwoCocycle r f c).class) (by
    rintro c₁ c₂ ⟨α, hα⟩
    exact Quot.sound ⟨pullOneCochain U r f α, fun j₀ j₁ j₂ T a b d =>
      hα (r j₀) (r j₁) (r j₂) (a ≫ f j₀) (b ≫ f j₁) (d ≫ f j₂)⟩)
  map_one' := rfl
  map_mul' := by
    rintro ⟨c₁⟩ ⟨c₂⟩
    rfl

end CechH2CommGroup

/-! ## §2. Stack-Level Abelian-Banded Central Extensions of Gerbes (Yekutieli Def 3.21) -/

section StackDef321

variable {C : Type u} [Category.{v} C]

/-- Sieve of morphisms `V ⟶ T` over which `j : ObjG` lies in the essential image of `mapObj`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — local essential-surjectivity sieve
    for weak epimorphisms of stacks/gerbes (Yekutieli Def 3.11(i)). -/
def essSurjSieve {ObjE ObjG : Type w'} (mapObj : ObjE → ObjG)
    (IsoG : ObjG → ObjG → (Cᵒᵖ ⥤ Type w)) (j : ObjG) (T : C) : Sieve T where
  arrows V _ := ∃ i : ObjE, Nonempty ((IsoG (mapObj i) j).obj (op V))
  downward_closed := fun ⟨i, ⟨φ⟩⟩ g => ⟨i, ⟨(IsoG (mapObj i) j).map g.op φ⟩⟩

/-- Sieve of morphisms `f : V ⟶ T` over which a 1-isomorphism `h ∈ IsoG(F(i₁), F(i₂))(T)` lifts
to a 1-isomorphism in `IsoE(i₁, i₂)(V)`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — local full-on-isomorphisms sieve
    for weak epimorphisms of stacks/gerbes (Yekutieli Def 3.11(ii)). -/
def surjIsoSieve {ObjE ObjG : Type w'} {IsoE : ObjE → ObjE → (Cᵒᵖ ⥤ Type w)}
    {IsoG : ObjG → ObjG → (Cᵒᵖ ⥤ Type w)} {i₁ i₂ : ObjE} {mapObj : ObjE → ObjG}
    (mapIso : IsoE i₁ i₂ ⟶ IsoG (mapObj i₁) (mapObj i₂))
    {T : C} (h : (IsoG (mapObj i₁) (mapObj i₂)).obj (op T)) : Sieve T where
  arrows V f := ∃ g : (IsoE i₁ i₂).obj (op V),
    mapIso.app (op V) g = (IsoG (mapObj i₁) (mapObj i₂)).map f.op h
  downward_closed := by
    rintro V W f ⟨g, hg⟩ k
    refine ⟨(IsoE i₁ i₂).map k.op g, ?_⟩
    have nat := NatTrans.naturality_apply mapIso k.op g
    try simp only [types_comp_apply] at nat
    rw [nat, hg, ← types_comp_apply, ← Functor.map_comp, ← op_comp]

/-- **Stack-level abelian-banded central extension of gerbes (Yekutieli 2010, Def 3.21):**
over a Grothendieck site `(C, J)` and commutative group presheaf `𝒜 : Cᵒᵖ ⥤ GrpCat.{w}`,
presents a weak epimorphism `F : ℰ → 𝒢` of groupoid-fibered stacks on `(C, J)` whose
automorphism kernel is centrally parameterized by `𝒜` (`1 → 𝒜 → Aut_ℰ(i) → Aut_𝒢(F(i))`
satisfying Yekutieli Prop 3.19 `(♢)` and Def 3.21).

Composition `compE : IsoE i₁ i₂ → IsoE i₂ i₃ → IsoE i₁ i₃` is written in diagram/cocycle order
so that triple-overlap compositions `compE g_{01} g_{12} = compE (bandInl c_{012}) g_{02}` align
directly with `PresheafCentralExtension` and `CechGerbe`. **Zero lifting `iff` fields are assumed.**

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — central extensions of gerbes on a
    Grothendieck site (Yekutieli Def 3.21). -/
structure StackGerbeCentralExtension (J : GrothendieckTopology C)
    (𝒜 : Cᵒᵖ ⥤ GrpCat.{w}) [IsCommPresheaf 𝒜] where
  /-- Indexed objects of the source gerbe `ℰ`. -/
  ObjE : Type w'
  /-- Indexed objects of the target gerbe `𝒢`. -/
  ObjG : Type w'
  /-- Presheaf of 1-isomorphisms `i₁ ⟶ i₂` in `ℰ`. -/
  IsoE : ObjE → ObjE → (Cᵒᵖ ⥤ Type w)
  /-- Presheaf of 1-isomorphisms `j₁ ⟶ j₂` in `𝒢`. -/
  IsoG : ObjG → ObjG → (Cᵒᵖ ⥤ Type w)
  /-- Prestack/morphism-descent axiom on `ℰ`: every `IsoE i₁ i₂` is a `J`-sheaf. -/
  isSheaf_isoE : ∀ i₁ i₂ : ObjE, Presheaf.IsSheaf J (IsoE i₁ i₂)
  /-- Prestack/morphism-descent axiom on `𝒢`: every `IsoG j₁ j₂` is a `J`-sheaf. -/
  isSheaf_isoG : ∀ j₁ j₂ : ObjG, Presheaf.IsSheaf J (IsoG j₁ j₂)
  /-- Identity 1-isomorphism in `ℰ`. -/
  idE : ∀ (i : ObjE) (T : Cᵒᵖ), (IsoE i i).obj T
  /-- Diagram-order composition of 1-isomorphisms in `ℰ`. -/
  compE : ∀ {i₁ i₂ i₃ : ObjE} {T : Cᵒᵖ},
    (IsoE i₁ i₂).obj T → (IsoE i₂ i₃).obj T → (IsoE i₁ i₃).obj T
  /-- Inverse 1-isomorphism in `ℰ`. -/
  invE : ∀ {i₁ i₂ : ObjE} {T : Cᵒᵖ}, (IsoE i₁ i₂).obj T → (IsoE i₂ i₁).obj T
  /-- Restriction preserves `idE`. -/
  map_idE : ∀ (i : ObjE) {T T' : Cᵒᵖ} (f : T ⟶ T'), (IsoE i i).map f (idE i T) = idE i T'
  /-- Restriction preserves `compE`. -/
  map_compE : ∀ {i₁ i₂ i₃ : ObjE} {T T' : Cᵒᵖ} (f : T ⟶ T')
    (g₁ : (IsoE i₁ i₂).obj T) (g₂ : (IsoE i₂ i₃).obj T),
    (IsoE i₁ i₃).map f (compE g₁ g₂) = compE ((IsoE i₁ i₂).map f g₁) ((IsoE i₂ i₃).map f g₂)
  /-- Restriction preserves `invE`. -/
  map_invE : ∀ {i₁ i₂ : ObjE} {T T' : Cᵒᵖ} (f : T ⟶ T') (g : (IsoE i₁ i₂).obj T),
    (IsoE i₂ i₁).map f (invE g) = invE ((IsoE i₁ i₂).map f g)
  /-- Left identity law in `ℰ`. -/
  idE_comp : ∀ {i₁ i₂ : ObjE} {T : Cᵒᵖ} (g : (IsoE i₁ i₂).obj T), compE (idE i₁ T) g = g
  /-- Right identity law in `ℰ`. -/
  comp_idE : ∀ {i₁ i₂ : ObjE} {T : Cᵒᵖ} (g : (IsoE i₁ i₂).obj T), compE g (idE i₂ T) = g
  /-- Associativity of composition in `ℰ`. -/
  compE_assoc : ∀ {i₁ i₂ i₃ i₄ : ObjE} {T : Cᵒᵖ}
    (g₁ : (IsoE i₁ i₂).obj T) (g₂ : (IsoE i₂ i₃).obj T) (g₃ : (IsoE i₃ i₄).obj T),
    compE (compE g₁ g₂) g₃ = compE g₁ (compE g₂ g₃)
  /-- Right inverse law in `ℰ`. -/
  compE_inv : ∀ {i₁ i₂ : ObjE} {T : Cᵒᵖ} (g : (IsoE i₁ i₂).obj T), compE g (invE g) = idE i₁ T
  /-- Left inverse law in `ℰ`. -/
  inv_compE : ∀ {i₁ i₂ : ObjE} {T : Cᵒᵖ} (g : (IsoE i₁ i₂).obj T), compE (invE g) g = idE i₂ T
  /-- Identity 1-isomorphism in `𝒢`. -/
  idG : ∀ (j : ObjG) (T : Cᵒᵖ), (IsoG j j).obj T
  /-- Diagram-order composition of 1-isomorphisms in `𝒢`. -/
  compG : ∀ {j₁ j₂ j₃ : ObjG} {T : Cᵒᵖ},
    (IsoG j₁ j₂).obj T → (IsoG j₂ j₃).obj T → (IsoG j₁ j₃).obj T
  /-- Inverse 1-isomorphism in `𝒢`. -/
  invG : ∀ {j₁ j₂ : ObjG} {T : Cᵒᵖ}, (IsoG j₁ j₂).obj T → (IsoG j₂ j₁).obj T
  /-- Restriction preserves `idG`. -/
  map_idG : ∀ (j : ObjG) {T T' : Cᵒᵖ} (f : T ⟶ T'), (IsoG j j).map f (idG j T) = idG j T'
  /-- Restriction preserves `compG`. -/
  map_compG : ∀ {j₁ j₂ j₃ : ObjG} {T T' : Cᵒᵖ} (f : T ⟶ T')
    (h₁ : (IsoG j₁ j₂).obj T) (h₂ : (IsoG j₂ j₃).obj T),
    (IsoG j₁ j₃).map f (compG h₁ h₂) = compG ((IsoG j₁ j₂).map f h₁) ((IsoG j₂ j₃).map f h₂)
  /-- Restriction preserves `invG`. -/
  map_invG : ∀ {j₁ j₂ : ObjG} {T T' : Cᵒᵖ} (f : T ⟶ T') (h : (IsoG j₁ j₂).obj T),
    (IsoG j₂ j₁).map f (invG h) = invG ((IsoG j₁ j₂).map f h)
  /-- Left identity law in `𝒢`. -/
  idG_comp : ∀ {j₁ j₂ : ObjG} {T : Cᵒᵖ} (h : (IsoG j₁ j₂).obj T), compG (idG j₁ T) h = h
  /-- Right identity law in `𝒢`. -/
  comp_idG : ∀ {j₁ j₂ : ObjG} {T : Cᵒᵖ} (h : (IsoG j₁ j₂).obj T), compG h (idG j₂ T) = h
  /-- Associativity of composition in `𝒢`. -/
  compG_assoc : ∀ {j₁ j₂ j₃ j₄ : ObjG} {T : Cᵒᵖ}
    (h₁ : (IsoG j₁ j₂).obj T) (h₂ : (IsoG j₂ j₃).obj T) (h₃ : (IsoG j₃ j₄).obj T),
    compG (compG h₁ h₂) h₃ = compG h₁ (compG h₂ h₃)
  /-- Right inverse law in `𝒢`. -/
  compG_inv : ∀ {j₁ j₂ : ObjG} {T : Cᵒᵖ} (h : (IsoG j₁ j₂).obj T), compG h (invG h) = idG j₁ T
  /-- Left inverse law in `𝒢`. -/
  inv_compG : ∀ {j₁ j₂ : ObjG} {T : Cᵒᵖ} (h : (IsoG j₁ j₂).obj T), compG (invG h) h = idG j₂ T
  /-- Gerbe local connectedness on `ℰ`: any two objects are `J`-locally isomorphic. -/
  locallyConnectedE : ∀ (i₁ i₂ : ObjE) (T : C), localNonemptySieve (IsoE i₁ i₂) T ∈ J T
  /-- Gerbe local connectedness on `𝒢`: any two objects are `J`-locally isomorphic. -/
  locallyConnectedG : ∀ (j₁ j₂ : ObjG) (T : C), localNonemptySieve (IsoG j₁ j₂) T ∈ J T
  /-- Action of the 1-morphism `F : ℰ → 𝒢` on objects. -/
  mapObj : ObjE → ObjG
  /-- Action of `F : ℰ → 𝒢` on 1-isomorphism sheaves. -/
  mapIso : ∀ {i₁ i₂ : ObjE}, IsoE i₁ i₂ ⟶ IsoG (mapObj i₁) (mapObj i₂)
  /-- `F` preserves identity 1-isomorphisms. -/
  mapIso_id : ∀ (i : ObjE) (T : Cᵒᵖ), mapIso.app T (idE i T) = idG (mapObj i) T
  /-- `F` preserves composition of 1-isomorphisms. -/
  mapIso_comp : ∀ {i₁ i₂ i₃ : ObjE} {T : Cᵒᵖ}
    (g₁ : (IsoE i₁ i₂).obj T) (g₂ : (IsoE i₂ i₃).obj T),
    mapIso.app T (compE g₁ g₂) = compG (mapIso.app T g₁) (mapIso.app T g₂)
  /-- Weak epimorphism axiom (i) (Yekutieli Def 3.11): `F` is `J`-locally essentially surjective. -/
  locallyEssSurj : ∀ (j : ObjG) (T : C), essSurjSieve mapObj IsoG j T ∈ J T
  /-- Weak epimorphism axiom (ii) (Yekutieli Def 3.11): `F` is `J`-locally surjective on `Iso`. -/
  locallySurjIso : ∀ {i₁ i₂ : ObjE} {T : C}
    (h : (IsoG (mapObj i₁) (mapObj i₂)).obj (op T)), surjIsoSieve mapIso h ∈ J T
  /-- Central band embedding `𝒜 ⟶ Aut_ℰ(i)` for every object `i : ObjE` (Yekutieli Prop 3.19). -/
  bandInl : ∀ (i : ObjE), (𝒜 ⋙ forget GrpCat) ⟶ IsoE i i
  /-- `bandInl` sends `1 ∈ 𝒜(T)` to `idE i T`. -/
  bandInl_one : ∀ (i : ObjE) (T : Cᵒᵖ), (bandInl i).app T (1 : 𝒜.obj T) = idE i T
  /-- `bandInl` sends multiplication in `𝒜(T)` to `compE`. -/
  bandInl_mul : ∀ (i : ObjE) (T : Cᵒᵖ) (a b : 𝒜.obj T),
    (bandInl i).app T (a * b) = compE ((bandInl i).app T a) ((bandInl i).app T b)
  /-- Injectivity of `bandInl` on every section group. -/
  bandInl_injective : ∀ (i : ObjE) (T : Cᵒᵖ), Function.Injective ((bandInl i).app T)
  /-- Yekutieli Prop 3.19 `(♢)` / Def 3.21 centrality: `bandInl i₁ a ∘ g = g ∘ bandInl i₂ a`
      for every 1-isomorphism `g : i₁ ⟶ i₂` in `ℰ`. -/
  band_central : ∀ {i₁ i₂ : ObjE} {T : Cᵒᵖ} (a : 𝒜.obj T) (g : (IsoE i₁ i₂).obj T),
    compE ((bandInl i₁).app T a) g = compE g ((bandInl i₂).app T a)
  /-- Exactness at `Aut_ℰ(i)`: `ker(mapIso : Aut_ℰ(i)(T) → Aut_𝒢(F(i))(T)) = im(bandInl i)`. -/
  exact_ker : ∀ (i : ObjE) (T : Cᵒᵖ) (g : (IsoE i i).obj T),
    mapIso.app T g = idG (mapObj i) T ↔ ∃ a : 𝒜.obj T, (bandInl i).app T a = g

namespace StackGerbeCentralExtension

variable {J : GrothendieckTopology C} {𝒜 : Cᵒᵖ ⥤ GrpCat.{w}} [IsCommPresheaf 𝒜]
variable (E : StackGerbeCentralExtension.{w', w, v, u} J 𝒜)

/-- Right cancellation for `compE`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — groupoid cancellation in `IsoE`. -/
theorem compE_right_cancel {i₁ i₂ i₃ : E.ObjE} {T : Cᵒᵖ}
    {f g : (E.IsoE i₁ i₂).obj T} (h : (E.IsoE i₂ i₃).obj T)
    (heq : E.compE f h = E.compE g h) : f = g := by
  calc f = E.compE f (E.idE i₂ T) := (E.comp_idE f).symm
    _ = E.compE f (E.compE h (E.invE h)) := by rw [E.compE_inv]
    _ = E.compE (E.compE f h) (E.invE h) := (E.compE_assoc f h (E.invE h)).symm
    _ = E.compE (E.compE g h) (E.invE h) := by rw [heq]
    _ = E.compE g (E.compE h (E.invE h)) := E.compE_assoc g h (E.invE h)
    _ = E.compE g (E.idE i₂ T) := by rw [E.compE_inv]
    _ = g := E.comp_idE g

/-- Right cancellation for `compG`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — groupoid cancellation in `IsoG`. -/
theorem compG_right_cancel {j₁ j₂ j₃ : E.ObjG} {T : Cᵒᵖ}
    {f g : (E.IsoG j₁ j₂).obj T} (h : (E.IsoG j₂ j₃).obj T)
    (heq : E.compG f h = E.compG g h) : f = g := by
  calc f = E.compG f (E.idG j₂ T) := (E.comp_idG f).symm
    _ = E.compG f (E.compG h (E.invG h)) := by rw [E.compG_inv]
    _ = E.compG (E.compG f h) (E.invG h) := (E.compG_assoc f h (E.invG h)).symm
    _ = E.compG (E.compG g h) (E.invG h) := by rw [heq]
    _ = E.compG g (E.compG h (E.invG h)) := E.compG_assoc g h (E.invG h)
    _ = E.compG g (E.idG j₂ T) := by rw [E.compG_inv]
    _ = g := E.comp_idG g

/-- `invG` is an involution (`invG (invG h) = h`).

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — double inverse in `IsoG`. -/
theorem invG_invG {j₁ j₂ : E.ObjG} {T : Cᵒᵖ} (h : (E.IsoG j₁ j₂).obj T) :
    E.invG (E.invG h) = h := by
  apply E.compG_right_cancel (E.invG h)
  rw [E.inv_compG, E.compG_inv]

/-- Inverse of a composite in `𝒢` (`invG (compG h₁ h₂) = compG (invG h₂) (invG h₁)`).

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — anti-homomorphism of `invG`. -/
theorem invG_compG {j₁ j₂ j₃ : E.ObjG} {T : Cᵒᵖ}
    (h₁ : (E.IsoG j₁ j₂).obj T) (h₂ : (E.IsoG j₂ j₃).obj T) :
    E.invG (E.compG h₁ h₂) = E.compG (E.invG h₂) (E.invG h₁) := by
  apply E.compG_right_cancel (E.compG h₁ h₂)
  rw [E.inv_compG, E.compG_assoc, ← E.compG_assoc (E.invG h₁) h₁ h₂, E.inv_compG, E.idG_comp,
    E.inv_compG]

/-- `mapIso` preserves inverses (`mapIso (invE g) = invG (mapIso g)`).

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — 1-morphism preservation of inverses. -/
theorem mapIso_inv {i₁ i₂ : E.ObjE} {T : Cᵒᵖ} (g : (E.IsoE i₁ i₂).obj T) :
    E.mapIso.app T (E.invE g) = E.invG (E.mapIso.app T g) := by
  apply E.compG_right_cancel (E.mapIso.app T g)
  rw [← E.mapIso_comp, E.inv_compE, E.mapIso_id, E.inv_compG]

/-- `bandInl` commutes with group inversion (`bandInl i a⁻¹ = invE (bandInl i a)`).

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — `bandInl` preserves inverses. -/
theorem bandInl_inv (i : E.ObjE) (T : Cᵒᵖ) (a : 𝒜.obj T) :
    (E.bandInl i).app T (a⁻¹ : 𝒜.obj T) = E.invE ((E.bandInl i).app T a) := by
  apply E.compE_right_cancel ((E.bandInl i).app T a)
  rw [← E.bandInl_mul, inv_mul_cancel, E.bandInl_one, E.inv_compE]

/-- Global 1-isomorphism `j₁ ≅ j₂` in the target stack `𝒢` (natural family of sections of
`IsoG j₁ j₂` over `C`, corresponding to `𝒢(X)(j₁, j₂)` in Yekutieli Thm 4.17).

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — global 1-isomorphism in a stack. -/
structure GlobalIsoG (j₁ j₂ : E.ObjG) where
  /-- Section over each `T : C`. -/
  app : ∀ T : C, (E.IsoG j₁ j₂).obj (op T)
  /-- Compatibility with restriction along every `f : T ⟶ T'` in `C`. -/
  natural : ∀ ⦃T T' : C⦄ (f : T ⟶ T'), (E.IsoG j₁ j₂).map f.op (app T') = app T

/-- Effective descent of objects for `ℰ` along a family `U : I → C` (the stack object-gluing
axiom of Yekutieli §1): any family of local objects `locObj k` equipped with a natural 1-cocycle
`g'_{k₀,k₁}` of overlap 1-isomorphisms glues to an object `i : E.ObjE` with local trivializations
`ψ_k : i ⟶ locObj k` over `U k` satisfying `ψ_{k₀}|_T ∘ g'_{k₀,k₁} = ψ_{k₁}|_T`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — effective descent of objects on a cover. -/
def StackEffectiveDescentOn {I : Type w'} (U : I → C) : Prop :=
  ∀ (locObj : I → E.ObjE)
    (g : ∀ (k₀ k₁ : I) ⦃T : C⦄ (_ : T ⟶ U k₀) (_ : T ⟶ U k₁),
      (E.IsoE (locObj k₀) (locObj k₁)).obj (op T)),
    (∀ (k₀ k₁ : I) ⦃T T' : C⦄ (φ : T ⟶ T') (a : T' ⟶ U k₀) (b : T' ⟶ U k₁),
      (E.IsoE (locObj k₀) (locObj k₁)).map φ.op (g k₀ k₁ a b) = g k₀ k₁ (φ ≫ a) (φ ≫ b)) →
    (∀ (k₀ k₁ k₂ : I) ⦃T : C⦄ (a : T ⟶ U k₀) (b : T ⟶ U k₁) (d : T ⟶ U k₂),
      E.compE (g k₀ k₁ a b) (g k₁ k₂ b d) = g k₀ k₂ a d) →
    ∃ (i : E.ObjE) (ψ : ∀ k : I, (E.IsoE i (locObj k)).obj (op (U k))),
      ∀ (k₀ k₁ : I) ⦃T : C⦄ (a : T ⟶ U k₀) (b : T ⟶ U k₁),
        E.compE ((E.IsoE i (locObj k₀)).map a.op (ψ k₀)) (g k₀ k₁ a b) =
          (E.IsoE i (locObj k₁)).map b.op (ψ k₁)

end StackGerbeCentralExtension

end StackDef321

/-! ## §3. Yekutieli Construction 4.9, Breen Lifting Gerbe, & Stack Theorem 4.17 -/

section StackTheorem417

variable {C : Type u} [Category.{v} C] {J : GrothendieckTopology C}
variable {𝒜 : Cᵒᵖ ⥤ GrpCat.{w}} [IsCommPresheaf 𝒜]
variable (E : StackGerbeCentralExtension.{w', w, v, u} J 𝒜)
variable {I : Type w'} (U : I → C) (j : E.ObjG)

/-- **Yekutieli Construction 4.9 (`const1`) local lift datum** for a target object `j : E.ObjG`
over a family `U : I → C`:
- local objects `locObj k : E.ObjE` over `U k`,
- local 1-isomorphisms `locIso k : F(locObj k) ⟶ j` in `𝒢(U k)`,
- overlap 1-isomorphism lifts `overlapLift k₀ k₁ a b : locObj k₀ ⟶ locObj k₁` in `ℰ(T)` lifting
  `locIso k₀|_a ∘ (locIso k₁|_b)⁻¹`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — Construction 4.9 local lift datum
    for central extensions of gerbes. -/
structure LocalLiftDatum where
  /-- Local objects `i_k` of `ℰ` over `U k`. -/
  locObj : I → E.ObjE
  /-- Local 1-isomorphisms `φ_k : F(i_k) ⟶ j` over `U k`. -/
  locIso : ∀ k : I, (E.IsoG (E.mapObj (locObj k)) j).obj (op (U k))
  /-- Local 1-isomorphism lifts `g_{k₀,k₁} : i_{k₀} ⟶ i_{k₁}` on overlaps. -/
  overlapLift : ∀ (k₀ k₁ : I) ⦃T : C⦄ (_ : T ⟶ U k₀) (_ : T ⟶ U k₁),
    (E.IsoE (locObj k₀) (locObj k₁)).obj (op T)
  /-- Naturality of `overlapLift` under precomposition `φ : T ⟶ T'`. -/
  overlapLift_precomp : ∀ (k₀ k₁ : I) ⦃T T' : C⦄ (φ : T ⟶ T') (a : T' ⟶ U k₀) (b : T' ⟶ U k₁),
    (E.IsoE (locObj k₀) (locObj k₁)).map φ.op (overlapLift k₀ k₁ a b) =
      overlapLift k₀ k₁ (φ ≫ a) (φ ≫ b)
  /-- `overlapLift` projects under `F` to the transition 1-isomorphism `locIso k₀|_a ∘ locIso k₁|_b⁻¹`. -/
  map_overlapLift : ∀ (k₀ k₁ : I) ⦃T : C⦄ (a : T ⟶ U k₀) (b : T ⟶ U k₁),
    E.mapIso.app (op T) (overlapLift k₀ k₁ a b) =
      E.compG ((E.IsoG (E.mapObj (locObj k₀)) j).map a.op (locIso k₀))
        (E.invG ((E.IsoG (E.mapObj (locObj k₁)) j).map b.op (locIso k₁)))

namespace LocalLiftDatum

variable {E U j}
variable (D : LocalLiftDatum E U j)

/-- Target transition 1-isomorphism `φ_{k₀}|_a ∘ φ_{k₁}|_b⁻¹` on overlaps in `𝒢`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — target overlap transition 1-isomorphism. -/
def targetTrans (k₀ k₁ : I) {T : C} (a : T ⟶ U k₀) (b : T ⟶ U k₁) :
    (E.IsoG (E.mapObj (D.locObj k₀)) (E.mapObj (D.locObj k₁))).obj (op T) :=
  E.compG ((E.IsoG (E.mapObj (D.locObj k₀)) j).map a.op (D.locIso k₀))
    (E.invG ((E.IsoG (E.mapObj (D.locObj k₁)) j).map b.op (D.locIso k₁)))

/-- The target transition 1-isomorphisms satisfy the 1-cocycle law in `𝒢`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — 1-cocycle identity of `targetTrans`. -/
theorem targetTrans_comp (k₀ k₁ k₂ : I) {T : C}
    (a : T ⟶ U k₀) (b : T ⟶ U k₁) (d : T ⟶ U k₂) :
    E.compG (D.targetTrans k₀ k₁ a b) (D.targetTrans k₁ k₂ b d) = D.targetTrans k₀ k₂ a d := by
  dsimp only [targetTrans]
  rw [E.compG_assoc, ← E.compG_assoc (E.invG _) _ (E.invG _), E.inv_compG, E.idG_comp]

/-- On every triple overlap, `compE (compE g_{01} g_{12}) (invE g_{02})` lies in the image of
`bandInl (D.locObj k₀)`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — kernel membership of triple-overlap defect. -/
theorem defect_mem_band (k₀ k₁ k₂ : I) {T : C}
    (a : T ⟶ U k₀) (b : T ⟶ U k₁) (d : T ⟶ U k₂) :
    ∃ c : 𝒜.obj (op T), (E.bandInl (D.locObj k₀)).app (op T) c =
      E.compE (E.compE (D.overlapLift k₀ k₁ a b) (D.overlapLift k₁ k₂ b d))
        (E.invE (D.overlapLift k₀ k₂ a d)) := by
  apply (E.exact_ker (D.locObj k₀) (op T) _).mp
  rw [E.mapIso_comp, E.mapIso_comp, E.mapIso_inv, D.map_overlapLift, D.map_overlapLift,
    D.map_overlapLift]
  change E.compG (E.compG (D.targetTrans k₀ k₁ a b) (D.targetTrans k₁ k₂ b d))
    (E.invG (D.targetTrans k₀ k₂ a d)) = _
  rw [D.targetTrans_comp, E.compG_inv]

/-- **Yekutieli Construction 4.9 obstruction 2-cochain** `obsCochain : TwoCochain U 𝒜`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — Yekutieli Construction 4.9 obstruction
    2-cochain. -/
noncomputable def obsCochain : TwoCochain U 𝒜 where
  ev k₀ k₁ k₂ _ a b d := (D.defect_mem_band k₀ k₁ k₂ a b d).choose
  ev_precomp k₀ k₁ k₂ T T' φ a b d := by
    apply E.bandInl_injective (D.locObj k₀) (op T)
    have nat := NatTrans.naturality_apply (E.bandInl (D.locObj k₀)) φ.op
      (D.defect_mem_band k₀ k₁ k₂ a b d).choose
    change (E.bandInl (D.locObj k₀)).app (op T)
        (𝒜.map φ.op (D.defect_mem_band k₀ k₁ k₂ a b d).choose) =
      (E.IsoE (D.locObj k₀) (D.locObj k₀)).map φ.op
        ((E.bandInl (D.locObj k₀)).app (op T') (D.defect_mem_band k₀ k₁ k₂ a b d).choose) at nat
    rw [nat, (D.defect_mem_band k₀ k₁ k₂ a b d).choose_spec,
      (D.defect_mem_band k₀ k₁ k₂ (φ ≫ a) (φ ≫ b) (φ ≫ d)).choose_spec,
      E.map_compE, E.map_compE, E.map_invE, D.overlapLift_precomp, D.overlapLift_precomp,
      D.overlapLift_precomp]

/-- Fundamental defining specification of `obsCochain`:
`compE g_{01} g_{12} = compE (bandInl (locObj k₀) (obsCochain_{012})) g_{02}`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — defining equation of `obsCochain`. -/
theorem obsCochain_spec (k₀ k₁ k₂ : I) {T : C}
    (a : T ⟶ U k₀) (b : T ⟶ U k₁) (d : T ⟶ U k₂) :
    E.compE (D.overlapLift k₀ k₁ a b) (D.overlapLift k₁ k₂ b d) =
      E.compE ((E.bandInl (D.locObj k₀)).app (op T) (D.obsCochain.ev k₀ k₁ k₂ a b d))
        (D.overlapLift k₀ k₂ a d) := by
  have hspec := (D.defect_mem_band k₀ k₁ k₂ a b d).choose_spec
  change E.compE (D.overlapLift k₀ k₁ a b) (D.overlapLift k₁ k₂ b d) =
    E.compE ((E.bandInl (D.locObj k₀)).app (op T) (D.defect_mem_band k₀ k₁ k₂ a b d).choose)
      (D.overlapLift k₀ k₂ a d)
  rw [hspec, E.compE_assoc, E.inv_compE, E.comp_idE]

/-- **Yekutieli Lemma 4.10 (`lem:10`):** `obsCochain` satisfies the Čech 2-cocycle identity on
quadruple overlaps `U_{k₀} × U_{k₁} × U_{k₂} × U_{k₃}`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — Yekutieli Lemma 4.10 cocycle law. -/
theorem obsCochain_cocycle (k₀ k₁ k₂ k₃ : I) {T : C}
    (a : T ⟶ U k₀) (b : T ⟶ U k₁) (c : T ⟶ U k₂) (d : T ⟶ U k₃) :
    D.obsCochain.ev k₀ k₁ k₂ a b c * D.obsCochain.ev k₀ k₂ k₃ a c d =
      D.obsCochain.ev k₁ k₂ k₃ b c d * D.obsCochain.ev k₀ k₁ k₃ a b d := by
  set g₀₁ := D.overlapLift k₀ k₁ a b
  set g₁₂ := D.overlapLift k₁ k₂ b c
  set g₂₃ := D.overlapLift k₂ k₃ c d
  set g₀₂ := D.overlapLift k₀ k₂ a c
  set g₁₃ := D.overlapLift k₁ k₃ b d
  set g₀₃ := D.overlapLift k₀ k₃ a d
  set c₀₁₂ := D.obsCochain.ev k₀ k₁ k₂ a b c
  set c₀₂₃ := D.obsCochain.ev k₀ k₂ k₃ a c d
  set c₁₂₃ := D.obsCochain.ev k₁ k₂ k₃ b c d
  set c₀₁₃ := D.obsCochain.ev k₀ k₁ k₃ a b d
  have hL : E.compE (E.compE g₀₁ g₁₂) g₂₃ =
      E.compE ((E.bandInl (D.locObj k₀)).app (op T) (c₀₁₂ * c₀₂₃)) g₀₃ := by
    calc E.compE (E.compE g₀₁ g₁₂) g₂₃
        = E.compE (E.compE ((E.bandInl (D.locObj k₀)).app (op T) c₀₁₂) g₀₂) g₂₃ := by
          rw [D.obsCochain_spec k₀ k₁ k₂ a b c]
      _ = E.compE ((E.bandInl (D.locObj k₀)).app (op T) c₀₁₂) (E.compE g₀₂ g₂₃) :=
          E.compE_assoc _ _ _
      _ = E.compE ((E.bandInl (D.locObj k₀)).app (op T) c₀₁₂)
            (E.compE ((E.bandInl (D.locObj k₀)).app (op T) c₀₂₃) g₀₃) := by
          rw [D.obsCochain_spec k₀ k₂ k₃ a c d]
      _ = E.compE (E.compE ((E.bandInl (D.locObj k₀)).app (op T) c₀₁₂)
            ((E.bandInl (D.locObj k₀)).app (op T) c₀₂₃)) g₀₃ :=
          (E.compE_assoc _ _ _).symm
      _ = E.compE ((E.bandInl (D.locObj k₀)).app (op T) (c₀₁₂ * c₀₂₃)) g₀₃ := by
          rw [← E.bandInl_mul]
  have hR : E.compE (E.compE g₀₁ g₁₂) g₂₃ =
      E.compE ((E.bandInl (D.locObj k₀)).app (op T) (c₁₂₃ * c₀₁₃)) g₀₃ := by
    calc E.compE (E.compE g₀₁ g₁₂) g₂₃
        = E.compE g₀₁ (E.compE g₁₂ g₂₃) := E.compE_assoc _ _ _
      _ = E.compE g₀₁ (E.compE ((E.bandInl (D.locObj k₁)).app (op T) c₁₂₃) g₁₃) := by
          rw [D.obsCochain_spec k₁ k₂ k₃ b c d]
      _ = E.compE (E.compE g₀₁ ((E.bandInl (D.locObj k₁)).app (op T) c₁₂₃)) g₁₃ :=
          (E.compE_assoc _ _ _).symm
      _ = E.compE (E.compE ((E.bandInl (D.locObj k₀)).app (op T) c₁₂₃) g₀₁) g₁₃ := by
          rw [← E.band_central c₁₂₃ g₀₁]
      _ = E.compE ((E.bandInl (D.locObj k₀)).app (op T) c₁₂₃) (E.compE g₀₁ g₁₃) :=
          E.compE_assoc _ _ _
      _ = E.compE ((E.bandInl (D.locObj k₀)).app (op T) c₁₂₃)
            (E.compE ((E.bandInl (D.locObj k₀)).app (op T) c₀₁₃) g₀₃) := by
          rw [D.obsCochain_spec k₀ k₁ k₃ a b d]
      _ = E.compE (E.compE ((E.bandInl (D.locObj k₀)).app (op T) c₁₂₃)
            ((E.bandInl (D.locObj k₀)).app (op T) c₀₁₃)) g₀₃ :=
          (E.compE_assoc _ _ _).symm
      _ = E.compE ((E.bandInl (D.locObj k₀)).app (op T) (c₁₂₃ * c₀₁₃)) g₀₃ := by
          rw [← E.bandInl_mul]
  exact E.bandInl_injective (D.locObj k₀) (op T)
    (E.compE_right_cancel g₀₃ (hL.symm.trans hR))

/-- Packaged obstruction Čech 2-cocycle `obsCocycle : TwoCocycle U 𝒜`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — Yekutieli obstruction 2-cocycle. -/
noncomputable def obsCocycle : TwoCocycle U 𝒜 where
  toTwoCochain := D.obsCochain
  cocycle := D.obsCochain_cocycle

/-- **Yekutieli Definition 4.15 (`dfn.4`) obstruction cohomology class**
`cl²_F(j) ∈ H2 U 𝒜`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — Yekutieli Def 4.15 obstruction class. -/
noncomputable def obstructionClass : H2 U 𝒜 :=
  D.obsCocycle.class

/-- **Yekutieli Lemma 4.11(a) (`lem.4`):** `obstructionClass` is independent of the chosen
overlap 1-isomorphism lifts `overlapLift` for fixed `(locObj, locIso)`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — independence of overlap lifts in
    Yekutieli Construction 4.9. -/
theorem obstructionClass_indep_of_overlapLift (D' : LocalLiftDatum E U j)
    (hObj : D'.locObj = D.locObj)
    (hIso : ∀ k : I, hObj ▸ D'.locIso k = D.locIso k) :
    D.obstructionClass = D'.obstructionClass := by
  cases D with | mk locObj₀ locIso₀ lift₀ pre₀ map₀ =>
  cases D' with | mk locObj₁ locIso₁ lift₁ pre₁ map₁ =>
  dsimp only at hObj
  subst hObj
  have hIso' : locIso₁ = locIso₀ := funext fun k => hIso k
  subst hIso'
  let d₀ : LocalLiftDatum E U j := ⟨locObj₁, locIso₁, lift₀, pre₀, map₀⟩
  let d₁ : LocalLiftDatum E U j := ⟨locObj₁, locIso₁, lift₁, pre₁, map₁⟩
  change d₀.obstructionClass = d₁.obstructionClass
  rw [obstructionClass, obstructionClass, TwoCocycle.class_eq_iff IsCommPresheaf.comm]
  have hdiff : ∀ (k₀ k₁ : I) ⦃T : C⦄ (a : T ⟶ U k₀) (b : T ⟶ U k₁),
      ∃ x : 𝒜.obj (op T), (E.bandInl (locObj₁ k₀)).app (op T) x =
        E.compE (lift₁ k₀ k₁ a b) (E.invE (lift₀ k₀ k₁ a b)) := by
    intro k₀ k₁ T a b
    apply (E.exact_ker (locObj₁ k₀) (op T) _).mp
    rw [E.mapIso_comp, E.mapIso_inv, map₁, map₀, E.compG_inv]
  let t : PresheafOfGroups.OneCochain 𝒜 U :=
    { ev := fun k₀ k₁ _ a b => (hdiff k₀ k₁ a b).choose
      ev_precomp := fun k₀ k₁ T T' φ a b => by
        apply E.bandInl_injective (locObj₁ k₀) (op T)
        have nat := NatTrans.naturality_apply (E.bandInl (locObj₁ k₀)) φ.op (hdiff k₀ k₁ a b).choose
        change (E.bandInl (locObj₁ k₀)).app (op T) (𝒜.map φ.op (hdiff k₀ k₁ a b).choose) =
          (E.IsoE (locObj₁ k₀) (locObj₁ k₀)).map φ.op
            ((E.bandInl (locObj₁ k₀)).app (op T') (hdiff k₀ k₁ a b).choose) at nat
        rw [nat, (hdiff k₀ k₁ a b).choose_spec, (hdiff k₀ k₁ (φ ≫ a) (φ ≫ b)).choose_spec,
          E.map_compE, E.map_invE, pre₁, pre₀] }
  have ht : ∀ (k₀ k₁ : I) ⦃T : C⦄ (a : T ⟶ U k₀) (b : T ⟶ U k₁),
      lift₁ k₀ k₁ a b =
        E.compE ((E.bandInl (locObj₁ k₀)).app (op T) (t.ev k₀ k₁ a b))
          (lift₀ k₀ k₁ a b) := by
    intro k₀ k₁ T a b
    change _ = E.compE ((E.bandInl (locObj₁ k₀)).app (op T) (hdiff k₀ k₁ a b).choose) _
    rw [(hdiff k₀ k₁ a b).choose_spec, E.compE_assoc, E.inv_compE, E.comp_idE]
  refine ⟨t, fun k₀ k₁ k₂ T a b d => ?_⟩
  letI : CommGroup (𝒜.obj (op T)) :=
    { (inferInstance : Group _) with mul_comm := IsCommPresheaf.comm _ }
  have hs₁ := d₁.obsCochain_spec k₀ k₁ k₂ a b d
  change E.compE (lift₁ k₀ k₁ a b) (lift₁ k₁ k₂ b d) =
    E.compE ((E.bandInl (locObj₁ k₀)).app (op T) (d₁.obsCochain.ev k₀ k₁ k₂ a b d))
      (lift₁ k₀ k₂ a d) at hs₁
  rw [ht k₀ k₁ a b, ht k₁ k₂ b d, ht k₀ k₂ a d] at hs₁
  have lhs_eq : E.compE
      (E.compE ((E.bandInl (locObj₁ k₀)).app (op T) (t.ev k₀ k₁ a b)) (lift₀ k₀ k₁ a b))
      (E.compE ((E.bandInl (locObj₁ k₁)).app (op T) (t.ev k₁ k₂ b d)) (lift₀ k₁ k₂ b d)) =
      E.compE ((E.bandInl (locObj₁ k₀)).app (op T)
        (t.ev k₀ k₁ a b * t.ev k₁ k₂ b d * d₀.obsCochain.ev k₀ k₁ k₂ a b d))
        (lift₀ k₀ k₂ a d) := by
    calc E.compE
          (E.compE ((E.bandInl (locObj₁ k₀)).app (op T) (t.ev k₀ k₁ a b)) (lift₀ k₀ k₁ a b))
          (E.compE ((E.bandInl (locObj₁ k₁)).app (op T) (t.ev k₁ k₂ b d)) (lift₀ k₁ k₂ b d))
        = E.compE ((E.bandInl (locObj₁ k₀)).app (op T) (t.ev k₀ k₁ a b))
            (E.compE (E.compE (lift₀ k₀ k₁ a b)
              ((E.bandInl (locObj₁ k₁)).app (op T) (t.ev k₁ k₂ b d)))
              (lift₀ k₁ k₂ b d)) := by
          rw [E.compE_assoc, ← E.compE_assoc (lift₀ k₀ k₁ a b)
            ((E.bandInl (locObj₁ k₁)).app (op T) (t.ev k₁ k₂ b d)) (lift₀ k₁ k₂ b d)]
      _ = E.compE ((E.bandInl (locObj₁ k₀)).app (op T) (t.ev k₀ k₁ a b))
            (E.compE ((E.bandInl (locObj₁ k₀)).app (op T) (t.ev k₁ k₂ b d))
              (E.compE (lift₀ k₀ k₁ a b) (lift₀ k₁ k₂ b d))) := by
          rw [← E.band_central (t.ev k₁ k₂ b d) (lift₀ k₀ k₁ a b), E.compE_assoc]
      _ = E.compE ((E.bandInl (locObj₁ k₀)).app (op T) (t.ev k₀ k₁ a b))
            (E.compE ((E.bandInl (locObj₁ k₀)).app (op T) (t.ev k₁ k₂ b d))
              (E.compE ((E.bandInl (locObj₁ k₀)).app (op T) (d₀.obsCochain.ev k₀ k₁ k₂ a b d))
                (lift₀ k₀ k₂ a d))) := by
          rw [d₀.obsCochain_spec k₀ k₁ k₂ a b d]
      _ = E.compE ((E.bandInl (locObj₁ k₀)).app (op T)
            (t.ev k₀ k₁ a b * t.ev k₁ k₂ b d * d₀.obsCochain.ev k₀ k₁ k₂ a b d))
            (lift₀ k₀ k₂ a d) := by
          rw [← E.compE_assoc, ← E.bandInl_mul, ← E.compE_assoc, ← E.bandInl_mul]
  have rhs_eq : E.compE ((E.bandInl (locObj₁ k₀)).app (op T) (d₁.obsCochain.ev k₀ k₁ k₂ a b d))
      (E.compE ((E.bandInl (locObj₁ k₀)).app (op T) (t.ev k₀ k₂ a d)) (lift₀ k₀ k₂ a d)) =
      E.compE ((E.bandInl (locObj₁ k₀)).app (op T)
        (d₁.obsCochain.ev k₀ k₁ k₂ a b d * t.ev k₀ k₂ a d)) (lift₀ k₀ k₂ a d) := by
    rw [← E.compE_assoc, ← E.bandInl_mul]
  rw [lhs_eq, rhs_eq] at hs₁
  have heq := E.bandInl_injective (locObj₁ k₀) (op T)
    (E.compE_right_cancel (lift₀ k₀ k₂ a d) hs₁.symm)
  change d₁.obsCochain.ev k₀ k₁ k₂ a b d =
    d₀.obsCochain.ev k₀ k₁ k₂ a b d * (t.ev k₀ k₁ a b * t.ev k₁ k₂ b d * (t.ev k₀ k₂ a d)⁻¹)
  rw [eq_mul_inv_of_mul_eq heq]
  ac_rfl

/-- Push a `LocalLiftDatum` along a global 1-isomorphism `ψ : j ≅ j'` in `𝒢`, keeping the same
`locObj` and `overlapLift` (Yekutieli Prop 4.14).

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — functorial transport of `LocalLiftDatum`
    along global 1-isomorphisms in `𝒢`. -/
def mapTargetIso {j' : E.ObjG} (D : LocalLiftDatum E U j) (ψ : E.GlobalIsoG j j') :
    LocalLiftDatum E U j' where
  locObj := D.locObj
  locIso k := E.compG (D.locIso k) (ψ.app (U k))
  overlapLift := D.overlapLift
  overlapLift_precomp := D.overlapLift_precomp
  map_overlapLift k₀ k₁ T a b := by
    rw [D.map_overlapLift k₀ k₁ a b, E.map_compG, E.map_compG, E.invG_compG,
      ψ.natural a, ψ.natural b, E.compG_assoc,
      ← E.compG_assoc (ψ.app T) (E.invG (ψ.app T)) _, E.compG_inv, E.idG_comp]

/-- **Yekutieli Proposition 4.14 (`prop:10`):** Globally 1-isomorphic objects `j ≅ j'` of `𝒢`
have identical obstruction classes in `H2 U 𝒜`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — Yekutieli Prop 4.14 isomorphism invariance
    of `obstructionClass`. -/
theorem obstructionClass_mapTargetIso {j' : E.ObjG} (D : LocalLiftDatum E U j)
    (ψ : E.GlobalIsoG j j') :
    (D.mapTargetIso ψ).obstructionClass = D.obstructionClass := by
  apply congrArg TwoCocycle.class
  ext k₀ k₁ k₂ T a b d
  apply E.bandInl_injective (D.locObj k₀) (op T)
  exact ((D.mapTargetIso ψ).defect_mem_band k₀ k₁ k₂ a b d).choose_spec.trans
    (D.defect_mem_band k₀ k₁ k₂ a b d).choose_spec.symm

/-- **Stack-Level Yekutieli Theorem 4.17 (`gerbeLiftExists_iff_obstructionClass_eq_one`):**
Let `E : StackGerbeCentralExtension J 𝒜` be an abelian-banded central extension of gerbes over
`(C, J)`, let `U : I → C` be a `J`-covering family (`hU`), assume `ℰ` satisfies effective
object descent on `U` (`hDesc`), and let `D : LocalLiftDatum E U j` be a Construction 4.9 local
lift datum for `j : E.ObjG` over `U` whose comparison 1-isomorphisms lift locally over `U_k`
(`hLocalComp`, holding after cover refinement by `E.locallySurjIso`).

Then `j` admits a global object lift `i : E.ObjE` with `F(i) ≅ j` in `𝒢` **if and only if** the
derived Yekutieli obstruction class `D.obstructionClass ∈ H2 U 𝒜` equals `1`:
- **Backward (`D.obstructionClass = 1 → ∃ i, Nonempty (E.GlobalIsoG (E.mapObj i) j)`):** twists
  `D.overlapLift` by `α⁻¹` into a 1-cocycle in `ℰ`, descends to `i : E.ObjE` via `hDesc`, and
  amalgamates the local trivializations in the `J`-sheaf `E.IsoG (E.mapObj i) j` via
  `Presieve.IsSheaf.amalgamate`!
- **Forward (`(∃ i, Nonempty (E.GlobalIsoG (E.mapObj i) j)) → D.obstructionClass = 1`):** lifts
  the local comparison 1-isomorphisms `F(i)|_{U_k} ⟶ F(locObj k)|_{U_k}` to `ℰ` and extracts the
  trivializing 1-cochain `α` in `𝒜` via `E.exact_ker` and `E.band_central`!

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — Yekutieli Theorem 4.17 stack-level
    lifting criterion for central extensions of gerbes. -/
theorem gerbeLiftExists_iff_obstructionClass_eq_one
    (hU : ∀ T : C, Sieve.ofObjects U T ∈ J T)
    (hDesc : E.StackEffectiveDescentOn U)
    (hLocalComp : ∀ (i : E.ObjE) (φ : E.GlobalIsoG (E.mapObj i) j) (k : I),
      ∃ h : (E.IsoE i (D.locObj k)).obj (op (U k)),
        E.mapIso.app (op (U k)) h = E.compG (φ.app (U k)) (E.invG (D.locIso k))) :
    (∃ i : E.ObjE, Nonempty (E.GlobalIsoG (E.mapObj i) j)) ↔ D.obstructionClass = 1 := by
  rw [obstructionClass, TwoCocycle.class_eq_one_iff IsCommPresheaf.comm]
  constructor
  · rintro ⟨i, ⟨φ⟩⟩
    choose h hh using hLocalComp i φ
    let η : ∀ (k₀ k₁ : I) ⦃T : C⦄ (_ : T ⟶ U k₀) (_ : T ⟶ U k₁),
        (E.IsoE (D.locObj k₀) (D.locObj k₁)).obj (op T) :=
      fun k₀ k₁ _ a b =>
        E.compE (E.invE ((E.IsoE i (D.locObj k₀)).map a.op (h k₀)))
          ((E.IsoE i (D.locObj k₁)).map b.op (h k₁))
    have hη_cocycle : ∀ (k₀ k₁ k₂ : I) ⦃T : C⦄ (a : T ⟶ U k₀) (b : T ⟶ U k₁) (d : T ⟶ U k₂),
        E.compE (η k₀ k₁ a b) (η k₁ k₂ b d) = η k₀ k₂ a d := by
      intro k₀ k₁ k₂ T a b d
      dsimp only [η]
      rw [E.compE_assoc, ← E.compE_assoc ((E.IsoE i (D.locObj k₁)).map b.op (h k₁)),
        E.compE_inv, E.idE_comp]
    have hη_map : ∀ (k₀ k₁ : I) ⦃T : C⦄ (a : T ⟶ U k₀) (b : T ⟶ U k₁),
        E.mapIso.app (op T) (η k₀ k₁ a b) = D.targetTrans k₀ k₁ a b := by
      intro k₀ k₁ T a b
      dsimp only [η, targetTrans]
      have nat₀ := NatTrans.naturality_apply E.mapIso a.op (h k₀)
      have nat₁ := NatTrans.naturality_apply E.mapIso b.op (h k₁)
      try simp only [types_comp_apply] at nat₀ nat₁
      rw [E.mapIso_comp, E.mapIso_inv, nat₀, nat₁, hh k₀, hh k₁,
        E.map_compG, E.map_compG, E.map_invG, E.map_invG,
        φ.natural a, φ.natural b, E.invG_compG, E.invG_invG, E.compG_assoc,
        ← E.compG_assoc (E.invG (φ.app T)) (φ.app T) _, E.inv_compG, E.idG_comp]
    have hmem : ∀ (k₀ k₁ : I) ⦃T : C⦄ (a : T ⟶ U k₀) (b : T ⟶ U k₁),
        ∃ x : 𝒜.obj (op T), (E.bandInl (D.locObj k₀)).app (op T) x =
          E.compE (D.overlapLift k₀ k₁ a b) (E.invE (η k₀ k₁ a b)) := by
      intro k₀ k₁ T a b
      apply (E.exact_ker (D.locObj k₀) (op T) _).mp
      rw [E.mapIso_comp, E.mapIso_inv, D.map_overlapLift, hη_map]
      exact E.compG_inv (D.targetTrans k₀ k₁ a b)
    let α : PresheafOfGroups.OneCochain 𝒜 U :=
      { ev := fun k₀ k₁ _ a b => (hmem k₀ k₁ a b).choose
        ev_precomp := fun k₀ k₁ T T' ψ a b => by
          apply E.bandInl_injective (D.locObj k₀) (op T)
          have nat := NatTrans.naturality_apply (E.bandInl (D.locObj k₀)) ψ.op
            (hmem k₀ k₁ a b).choose
          change (E.bandInl (D.locObj k₀)).app (op T)
              (𝒜.map ψ.op (hmem k₀ k₁ a b).choose) =
            (E.IsoE (D.locObj k₀) (D.locObj k₀)).map ψ.op
              ((E.bandInl (D.locObj k₀)).app (op T') (hmem k₀ k₁ a b).choose) at nat
          have hη_pre : (E.IsoE (D.locObj k₀) (D.locObj k₁)).map ψ.op (η k₀ k₁ a b) =
              η k₀ k₁ (ψ ≫ a) (ψ ≫ b) := by
            dsimp only [η]
            rw [E.map_compE, E.map_invE, ← types_comp_apply, ← Functor.map_comp,
              ← types_comp_apply, ← Functor.map_comp, ← op_comp, ← op_comp]
          rw [nat, (hmem k₀ k₁ a b).choose_spec, (hmem k₀ k₁ (ψ ≫ a) (ψ ≫ b)).choose_spec,
            E.map_compE, E.map_invE, D.overlapLift_precomp, hη_pre] }
    have hα_lift : ∀ (k₀ k₁ : I) ⦃T : C⦄ (a : T ⟶ U k₀) (b : T ⟶ U k₁),
        D.overlapLift k₀ k₁ a b =
          E.compE ((E.bandInl (D.locObj k₀)).app (op T) (α.ev k₀ k₁ a b)) (η k₀ k₁ a b) := by
      intro k₀ k₁ T a b
      change _ = E.compE ((E.bandInl (D.locObj k₀)).app (op T) (hmem k₀ k₁ a b).choose) _
      rw [(hmem k₀ k₁ a b).choose_spec, E.compE_assoc, E.inv_compE, E.comp_idE]
    refine ⟨α, fun k₀ k₁ k₂ T a b d => ?_⟩
    have hs := D.obsCochain_spec k₀ k₁ k₂ a b d
    rw [hα_lift k₀ k₁ a b, hα_lift k₁ k₂ b d, hα_lift k₀ k₂ a d] at hs
    have lhs_eq : E.compE
        (E.compE ((E.bandInl (D.locObj k₀)).app (op T) (α.ev k₀ k₁ a b)) (η k₀ k₁ a b))
        (E.compE ((E.bandInl (D.locObj k₁)).app (op T) (α.ev k₁ k₂ b d)) (η k₁ k₂ b d)) =
        E.compE ((E.bandInl (D.locObj k₀)).app (op T) (α.ev k₀ k₁ a b * α.ev k₁ k₂ b d))
          (η k₀ k₂ a d) := by
      calc E.compE
            (E.compE ((E.bandInl (D.locObj k₀)).app (op T) (α.ev k₀ k₁ a b)) (η k₀ k₁ a b))
            (E.compE ((E.bandInl (D.locObj k₁)).app (op T) (α.ev k₁ k₂ b d)) (η k₁ k₂ b d))
          = E.compE ((E.bandInl (D.locObj k₀)).app (op T) (α.ev k₀ k₁ a b))
              (E.compE (E.compE (η k₀ k₁ a b)
                ((E.bandInl (D.locObj k₁)).app (op T) (α.ev k₁ k₂ b d))) (η k₁ k₂ b d)) := by
            rw [E.compE_assoc ((E.bandInl (D.locObj k₀)).app (op T) (α.ev k₀ k₁ a b))
              (η k₀ k₁ a b),
              ← E.compE_assoc (η k₀ k₁ a b)
                ((E.bandInl (D.locObj k₁)).app (op T) (α.ev k₁ k₂ b d)) (η k₁ k₂ b d)]
        _ = E.compE ((E.bandInl (D.locObj k₀)).app (op T) (α.ev k₀ k₁ a b))
              (E.compE ((E.bandInl (D.locObj k₀)).app (op T) (α.ev k₁ k₂ b d))
                (E.compE (η k₀ k₁ a b) (η k₁ k₂ b d))) := by
            rw [← E.band_central (α.ev k₁ k₂ b d) (η k₀ k₁ a b),
              E.compE_assoc ((E.bandInl (D.locObj k₀)).app (op T) (α.ev k₁ k₂ b d))
                (η k₀ k₁ a b) (η k₁ k₂ b d)]
        _ = E.compE ((E.bandInl (D.locObj k₀)).app (op T) (α.ev k₀ k₁ a b * α.ev k₁ k₂ b d))
              (η k₀ k₂ a d) := by
            rw [hη_cocycle k₀ k₁ k₂ a b d,
              ← E.compE_assoc ((E.bandInl (D.locObj k₀)).app (op T) (α.ev k₀ k₁ a b))
                ((E.bandInl (D.locObj k₀)).app (op T) (α.ev k₁ k₂ b d)) (η k₀ k₂ a d),
              ← E.bandInl_mul]
    have rhs_eq : E.compE ((E.bandInl (D.locObj k₀)).app (op T) (D.obsCochain.ev k₀ k₁ k₂ a b d))
        (E.compE ((E.bandInl (D.locObj k₀)).app (op T) (α.ev k₀ k₂ a d)) (η k₀ k₂ a d)) =
        E.compE ((E.bandInl (D.locObj k₀)).app (op T)
          (D.obsCochain.ev k₀ k₁ k₂ a b d * α.ev k₀ k₂ a d)) (η k₀ k₂ a d) := by
      rw [← E.compE_assoc ((E.bandInl (D.locObj k₀)).app (op T) (D.obsCochain.ev k₀ k₁ k₂ a b d))
        ((E.bandInl (D.locObj k₀)).app (op T) (α.ev k₀ k₂ a d)) (η k₀ k₂ a d),
        ← E.bandInl_mul]
    rw [lhs_eq, rhs_eq] at hs
    have heq := E.bandInl_injective (D.locObj k₀) (op T)
      (E.compE_right_cancel (η k₀ k₂ a d) hs.symm)
    exact eq_mul_inv_of_mul_eq heq
  · rintro ⟨α, hα⟩
    let g' : ∀ (k₀ k₁ : I) ⦃T : C⦄ (_ : T ⟶ U k₀) (_ : T ⟶ U k₁),
        (E.IsoE (D.locObj k₀) (D.locObj k₁)).obj (op T) :=
      fun k₀ k₁ T a b =>
        E.compE ((E.bandInl (D.locObj k₀)).app (op T) ((α.ev k₀ k₁ a b : 𝒜.obj (op T))⁻¹))
          (D.overlapLift k₀ k₁ a b)
    have hg'_pre : ∀ (k₀ k₁ : I) ⦃T T' : C⦄ (φ : T ⟶ T') (a : T' ⟶ U k₀) (b : T' ⟶ U k₁),
        (E.IsoE (D.locObj k₀) (D.locObj k₁)).map φ.op (g' k₀ k₁ a b) =
          g' k₀ k₁ (φ ≫ a) (φ ≫ b) := by
      intro k₀ k₁ T T' φ a b
      dsimp only [g']
      have nat := NatTrans.naturality_apply (E.bandInl (D.locObj k₀)) φ.op
        ((α.ev k₀ k₁ a b : 𝒜.obj (op T'))⁻¹)
      change (E.bandInl (D.locObj k₀)).app (op T)
          (𝒜.map φ.op ((α.ev k₀ k₁ a b : 𝒜.obj (op T'))⁻¹)) =
        (E.IsoE (D.locObj k₀) (D.locObj k₀)).map φ.op
          ((E.bandInl (D.locObj k₀)).app (op T') ((α.ev k₀ k₁ a b : 𝒜.obj (op T'))⁻¹)) at nat
      rw [E.map_compE, ← nat, map_inv, PresheafOfGroups.OneCochain.ev_precomp,
        D.overlapLift_precomp]
    have hg'_cocycle : ∀ (k₀ k₁ k₂ : I) ⦃T : C⦄ (a : T ⟶ U k₀) (b : T ⟶ U k₁) (d : T ⟶ U k₂),
        E.compE (g' k₀ k₁ a b) (g' k₁ k₂ b d) = g' k₀ k₂ a d := by
      intro k₀ k₁ k₂ T a b d
      letI : CommGroup (𝒜.obj (op T)) :=
        { (inferInstance : Group _) with mul_comm := IsCommPresheaf.comm _ }
      have hA : (α.ev k₀ k₁ a b)⁻¹ * (α.ev k₁ k₂ b d)⁻¹ * D.obsCochain.ev k₀ k₁ k₂ a b d =
          (α.ev k₀ k₂ a d)⁻¹ := by
        have hα' : D.obsCochain.ev k₀ k₁ k₂ a b d =
            α.ev k₀ k₁ a b * α.ev k₁ k₂ b d * (α.ev k₀ k₂ a d)⁻¹ :=
          hα k₀ k₁ k₂ a b d
        rw [hα']
        calc (α.ev k₀ k₁ a b)⁻¹ * (α.ev k₁ k₂ b d)⁻¹ *
              (α.ev k₀ k₁ a b * α.ev k₁ k₂ b d * (α.ev k₀ k₂ a d)⁻¹)
            = ((α.ev k₀ k₁ a b)⁻¹ * α.ev k₀ k₁ a b) *
                ((α.ev k₁ k₂ b d)⁻¹ * α.ev k₁ k₂ b d) * (α.ev k₀ k₂ a d)⁻¹ := by
              simp only [mul_assoc, mul_left_comm]
          _ = (α.ev k₀ k₂ a d)⁻¹ := by simp only [inv_mul_cancel, one_mul]
      dsimp only [g']
      calc E.compE
            (E.compE ((E.bandInl (D.locObj k₀)).app (op T) ((α.ev k₀ k₁ a b : 𝒜.obj (op T))⁻¹))
              (D.overlapLift k₀ k₁ a b))
            (E.compE ((E.bandInl (D.locObj k₁)).app (op T) ((α.ev k₁ k₂ b d : 𝒜.obj (op T))⁻¹))
              (D.overlapLift k₁ k₂ b d))
          = E.compE ((E.bandInl (D.locObj k₀)).app (op T) ((α.ev k₀ k₁ a b : 𝒜.obj (op T))⁻¹))
              (E.compE (E.compE (D.overlapLift k₀ k₁ a b)
                ((E.bandInl (D.locObj k₁)).app (op T) ((α.ev k₁ k₂ b d : 𝒜.obj (op T))⁻¹)))
                (D.overlapLift k₁ k₂ b d)) := by
            rw [E.compE_assoc, ← E.compE_assoc (D.overlapLift k₀ k₁ a b)
              ((E.bandInl (D.locObj k₁)).app (op T) ((α.ev k₁ k₂ b d : 𝒜.obj (op T))⁻¹))
              (D.overlapLift k₁ k₂ b d)]
        _ = E.compE ((E.bandInl (D.locObj k₀)).app (op T) ((α.ev k₀ k₁ a b : 𝒜.obj (op T))⁻¹))
              (E.compE ((E.bandInl (D.locObj k₀)).app (op T) ((α.ev k₁ k₂ b d : 𝒜.obj (op T))⁻¹))
                (E.compE (D.overlapLift k₀ k₁ a b) (D.overlapLift k₁ k₂ b d))) := by
            rw [← E.band_central ((α.ev k₁ k₂ b d : 𝒜.obj (op T))⁻¹) (D.overlapLift k₀ k₁ a b),
              E.compE_assoc]
        _ = E.compE ((E.bandInl (D.locObj k₀)).app (op T)
              ((α.ev k₀ k₁ a b)⁻¹ * (α.ev k₁ k₂ b d)⁻¹ * D.obsCochain.ev k₀ k₁ k₂ a b d))
              (D.overlapLift k₀ k₂ a d) := by
            rw [D.obsCochain_spec k₀ k₁ k₂ a b d, ← E.compE_assoc, ← E.bandInl_mul,
              ← E.compE_assoc, ← E.bandInl_mul]
        _ = E.compE ((E.bandInl (D.locObj k₀)).app (op T) ((α.ev k₀ k₂ a d : 𝒜.obj (op T))⁻¹))
              (D.overlapLift k₀ k₂ a d) := by
            rw [hA]
    have hg'_map : ∀ (k₀ k₁ : I) ⦃T : C⦄ (a : T ⟶ U k₀) (b : T ⟶ U k₁),
        E.mapIso.app (op T) (g' k₀ k₁ a b) = D.targetTrans k₀ k₁ a b := by
      intro k₀ k₁ T a b
      dsimp only [g', targetTrans]
      have hker : E.mapIso.app (op T)
          ((E.bandInl (D.locObj k₀)).app (op T) ((α.ev k₀ k₁ a b : 𝒜.obj (op T))⁻¹)) =
          E.idG (E.mapObj (D.locObj k₀)) (op T) :=
        (E.exact_ker (D.locObj k₀) (op T) _).mpr ⟨(α.ev k₀ k₁ a b)⁻¹, rfl⟩
      rw [E.mapIso_comp, hker, E.idG_comp, D.map_overlapLift]
    obtain ⟨i, ψ, hψ⟩ := hDesc D.locObj g' hg'_pre hg'_cocycle
    let θ : ∀ k : I, (E.IsoG (E.mapObj i) j).obj (op (U k)) :=
      fun k => E.compG (E.mapIso.app (op (U k)) (ψ k)) (D.locIso k)
    have hθ_agree : ∀ (k₀ k₁ : I) ⦃V : C⦄ (a : V ⟶ U k₀) (b : V ⟶ U k₁),
        (E.IsoG (E.mapObj i) j).map a.op (θ k₀) =
          (E.IsoG (E.mapObj i) j).map b.op (θ k₁) := by
      intro k₀ k₁ V a b
      dsimp only [θ]
      have nat₀ := NatTrans.naturality_apply E.mapIso a.op (ψ k₀)
      have nat₁ := NatTrans.naturality_apply E.mapIso b.op (ψ k₁)
      try simp only [types_comp_apply] at nat₀ nat₁
      have hloc : (E.IsoG (E.mapObj (D.locObj k₀)) j).map a.op (D.locIso k₀) =
          E.compG (D.targetTrans k₀ k₁ a b)
            ((E.IsoG (E.mapObj (D.locObj k₁)) j).map b.op (D.locIso k₁)) := by
        dsimp only [targetTrans]
        rw [E.compG_assoc, E.inv_compG, E.comp_idG]
      rw [E.map_compG, E.map_compG, ← nat₀, ← nat₁, hloc, ← hg'_map k₀ k₁ a b,
        ← E.compG_assoc, ← E.mapIso_comp, hψ k₀ k₁ a b]
    have hSheaf : Presieve.IsSheaf J (E.IsoG (E.mapObj i) j) :=
      (isSheaf_iff_isSheaf_of_type J _).mp (E.isSheaf_isoG (E.mapObj i) j)
    let fam : ∀ T : C, Presieve.FamilyOfElements (E.IsoG (E.mapObj i) j)
        (Sieve.ofObjects U T).arrows :=
      fun T V _ hh => (E.IsoG (E.mapObj i) j).map hh.choose_spec.some.op (θ hh.choose)
    have hfam_eq : ∀ (T : C) ⦃V : C⦄ (h : V ⟶ T) (hh : (Sieve.ofObjects U T).arrows h)
        (k : I) (a : V ⟶ U k),
        fam T h hh = (E.IsoG (E.mapObj i) j).map a.op (θ k) :=
      fun _ _ _ hh k a => hθ_agree hh.choose k hh.choose_spec.some a
    have hfam_comp : ∀ T : C, (fam T).Compatible := by
      intro T
      rw [Presieve.compatible_iff_sieveCompatible]
      intro V W h φ hh
      obtain ⟨k, ⟨a⟩⟩ := hh
      rw [hfam_eq T (φ ≫ h) ⟨k, ⟨φ ≫ a⟩⟩ k (φ ≫ a), hfam_eq T h ⟨k, ⟨a⟩⟩ k a,
        ← types_comp_apply, ← Functor.map_comp, ← op_comp]
    refine ⟨i, ⟨{
      app := fun T => (hSheaf _ (hU T)).amalgamate (fam T) (hfam_comp T)
      natural := fun T T' f => by
        refine (hSheaf _ (hU T)).isSeparatedFor.ext ?_
        rintro V h ⟨k, ⟨a⟩⟩
        rw [← types_comp_apply, ← Functor.map_comp, ← op_comp,
          (hSheaf _ (hU T')).valid_glue (hfam_comp T') (h ≫ f) ⟨k, ⟨a⟩⟩,
          (hSheaf _ (hU T)).valid_glue (hfam_comp T) h ⟨k, ⟨a⟩⟩] }⟩⟩

end LocalLiftDatum

end StackTheorem417

section BreenLiftingGerbeComparison

variable {C : Type w} [Category.{w} C] {J : GrothendieckTopology C}
variable {I : Type w} {U : I → C} {𝒜 : Cᵒᵖ ⥤ GrpCat.{w}} [IsCommPresheaf 𝒜]
variable {E : StackGerbeCentralExtension.{w, w, w, w} J 𝒜} {j : E.ObjG}

/-- **Breen's lifting `𝒜`-gerbe (Yekutieli Remark 4.19 + `GerbeCentralExtensionAndCocycleComparison`):**
cover-trivialized `𝒜`-banded gerbe reconstructing the obstruction cocycle on `U`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — Breen lifting gerbe of a local lift datum. -/
noncomputable def LocalLiftDatum.breenLiftingGerbe (D : LocalLiftDatum E U j) :
    CoverTrivializedBandedGerbe U 𝒜 :=
  cocycleToBandedGerbe D.obsCocycle

/-- **Breen's Remark 4.19 Classification:** the Breen lifting `𝒜`-gerbe is `𝒜`-equivariantly
1-equivalent over `U` to the trivial `𝒜`-gerbe if and only if `D.obstructionClass = 1`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — triviality of Breen lifting gerbe iff
    obstruction class vanishes. -/
theorem LocalLiftDatum.breenLiftingGerbe_coverEquiv_trivial_iff (D : LocalLiftDatum E U j) :
    D.breenLiftingGerbe.CoverEquiv (cocycleToBandedGerbe 1) ↔ D.obstructionClass = 1 :=
  coverEquiv_iff_gerbeClass_eq IsCommPresheaf.comm D.breenLiftingGerbe (cocycleToBandedGerbe 1)

end BreenLiftingGerbeComparison

/-! ## §3b. Unconstrained Site Torsor-Gerbe Theorem 4.17 (`MulSheafTorsor`) -/

section UnconstrainedSiteTorsorTheorem417

variable {C : Type w} [Category.{w} C] {J : GrothendieckTopology C}
variable {I : Type w} {U : I → C} {𝒜 𝓔 𝒢 : Cᵒᵖ ⥤ GrpCat.{w}}

/-- **Unconstrained Site-Level Yekutieli Theorem 4.17 for Torsor Gerbes:**
For `S : SiteTorsorGerbeCentralExtension J 𝒜 𝓔 𝒢` with `U : I → C` covering `(C, J)` and
`π : 𝓔(U_i) → 𝒢(U_i)` surjective on cover members (`hsurj`), a `𝒢`-sheaf-torsor `P` trivialized
by `s_i ∈ P(U_i)` admits an `𝓔`-sheaf-torsor reduction `LiftAlong` locally inhabited on `U`
(without fixing lifted sections to hit `s_i`) **if and only if** the Yekutieli Čech 2-cocycle
obstruction class `(S.torsorObstructionCocycle P s ξ hξ).class ∈ H2 U 𝒜` equals `1`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — unconstrained torsor-gerbe reduction
    criterion (Yekutieli Thm 4.17 + Ex 3.23). -/
theorem torsorGerbeLiftExists_iff_obstructionClass_eq_one
    (S : SiteTorsorGerbeCentralExtension J 𝒜 𝓔 𝒢)
    (hU : ∀ T : C, Sieve.ofObjects U T ∈ J T)
    (hsurj : ∀ i : I, Function.Surjective (S.ext.π.app (op (U i))))
    (P : MulSheafTorsor J (𝒢 ⋙ forget GrpCat))
    (s : ∀ i : I, P.carrier.obj (op (U i)))
    (ξ : PresheafOfGroups.OneCochain 𝓔 U)
    (hξ : ∀ (i j : I) ⦃T : C⦄ (a : T ⟶ U i) (b : T ⟶ U j),
      S.ext.π.app (op T) (ξ.ev i j a b) =
        (torsCocycleEquivOneCocycle 𝒢 (transition P s)).ev i j a b) :
    (∃ L : LiftAlong (forgetGrpNatTrans S.ext.π) P,
        ∀ i : I, Nonempty (L.torsor.carrier.obj (op (U i)))) ↔
      (S.torsorObstructionCocycle P s ξ hξ).class = (1 : H2 U 𝒜) := by
  rw [← S.mulSheafTorsor_exists_liftAlong_iff_h2_eq_one hU P s ξ hξ]
  constructor
  · rintro ⟨L, hne⟩
    let t₀ : ∀ i : I, L.torsor.carrier.obj (op (U i)) := fun i => (hne i).some
    choose e he using fun i => hsurj i (torsorQuot P (L.hom.app (op (U i)) (t₀ i)) (s i))
    refine ⟨L, fun i => L.torsor.torsor.action.smul (op (U i)) (e i) (t₀ i), fun i => ?_⟩
    rw [L.hom_smul]
    change P.torsor.action.smul (op (U i)) (S.ext.π.app (op (U i)) (e i))
      (L.hom.app (op (U i)) (t₀ i)) = s i
    rw [he i]
    exact torsorQuot_spec P (L.hom.app (op (U i)) (t₀ i)) (s i)
  · rintro ⟨L, t, _⟩
    exact ⟨L, fun i => ⟨t i⟩⟩

end UnconstrainedSiteTorsorTheorem417

/-! ## §4. Pure-Math Tower Lifting Condition & Concrete `ZMod 2`/`ZMod 4` Instantiation -/

section GerbeTowerAndConcreteWitness

/-- Pure-mathematics tower lifting condition (`MathlibExt` counterpart of
`QOU.YekutieliLiftingCondition`), parameterized by an additive commutative obstruction group
`ObstructionSpace` and indexed lift types `LiftType : ℕ → Type*`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — tower lifting obstruction package. -/
structure GerbeTowerLiftingCondition where
  /-- Additive commutative group of obstruction classes across the tower. -/
  ObstructionSpace : Type*
  /-- `AddCommGroup` structure on `ObstructionSpace`. -/
  [addCommGroup : AddCommGroup ObstructionSpace]
  /-- Obstruction class at tower level `n`. -/
  obstruction : ℕ → ObstructionSpace
  /-- Type of lifts at tower level `n`. -/
  LiftType : ℕ → Type*
  /-- Vanishing obstruction implies a lift exists. -/
  lift_of_zero : ∀ n : ℕ, obstruction n = 0 → Nonempty (LiftType n)
  /-- Non-zero obstruction implies no lift exists. -/
  no_lift_of_nonzero : ∀ n : ℕ, obstruction n ≠ 0 → IsEmpty (LiftType n)

attribute [instance] GerbeTowerLiftingCondition.addCommGroup

/-- **Derived `ofAbelianBandedGerbeTower` for a tower of stack-level central extensions of gerbes:**
discharges both `lift_of_zero` and `no_lift_of_nonzero` from
`LocalLiftDatum.gerbeLiftExists_iff_obstructionClass_eq_one` over
`∏ₙ Additive (H2 (U n) (𝒜 n))`, with **zero** self-assuming `iff` fields and without assuming
perpetual non-vanishing across the tower (`qou-533l` / `qou-lx8f`).

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — derived tower lifting instance for
    abelian-banded central extensions of gerbes. -/
noncomputable def GerbeTowerLiftingCondition.ofAbelianBandedGerbeTower
    {C : ℕ → Type u} [∀ n, Category.{v} (C n)]
    {J : ∀ n, GrothendieckTopology (C n)}
    {I : ℕ → Type w'} {U : ∀ n, I n → C n}
    {𝒜 : ∀ n, (C n)ᵒᵖ ⥤ GrpCat.{w}} [∀ n, IsCommPresheaf (𝒜 n)]
    (E : ∀ n, StackGerbeCentralExtension.{w', w, v, u} (J n) (𝒜 n))
    (j : ∀ n, (E n).ObjG)
    (D : ∀ n, LocalLiftDatum (E n) (U n) (j n))
    (hU : ∀ n (T : C n), Sieve.ofObjects (U n) T ∈ (J n) T)
    (hDesc : ∀ n, (E n).StackEffectiveDescentOn (U n))
    (hLocalComp : ∀ n (i : (E n).ObjE) (φ : (E n).GlobalIsoG ((E n).mapObj i) (j n)) (k : I n),
      ∃ h : ((E n).IsoE i ((D n).locObj k)).obj (op (U n k)),
        (E n).mapIso.app (op (U n k)) h =
          (E n).compG (φ.app (U n k)) ((E n).invG ((D n).locIso k))) :
    GerbeTowerLiftingCondition where
  ObstructionSpace := ∀ n, Additive (H2 (U n) (𝒜 n))
  obstruction n := Pi.single n (Additive.ofMul (D n).obstructionClass)
  LiftType n := Σ i : (E n).ObjE, (E n).GlobalIsoG ((E n).mapObj i) (j n)
  lift_of_zero n h := by
    have h₁ : (D n).obstructionClass = 1 := by
      have hn := congrFun h n
      rw [Pi.single_eq_same] at hn
      exact Additive.ofMul.injective hn
    obtain ⟨i, ⟨φ⟩⟩ := ((D n).gerbeLiftExists_iff_obstructionClass_eq_one
      (hU n) (hDesc n) (hLocalComp n)).mpr h₁
    exact ⟨⟨i, φ⟩⟩
  no_lift_of_nonzero n h := by
    refine ⟨fun ⟨i, φ⟩ => h ?_⟩
    have h₁ : (D n).obstructionClass = 1 :=
      ((D n).gerbeLiftExists_iff_obstructionClass_eq_one
        (hU n) (hDesc n) (hLocalComp n)).mp ⟨i, ⟨φ⟩⟩
    rw [h₁]
    simp

/-- **Derived `ofSiteTorsorGerbeTower` for a tower of site-level torsor-gerbe central extensions:**
discharges `GerbeTowerLiftingCondition` via `torsorGerbeLiftExists_iff_obstructionClass_eq_one`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — derived tower lifting instance for
    site-level torsor-gerbe central extensions. -/
noncomputable def GerbeTowerLiftingCondition.ofSiteTorsorGerbeTower
    {C : ℕ → Type w} [∀ n, Category.{w} (C n)]
    {J : ∀ n, GrothendieckTopology (C n)}
    {I : ℕ → Type w} {U : ∀ n, I n → C n}
    {𝒜 𝓔 𝒢 : ∀ n, (C n)ᵒᵖ ⥤ GrpCat.{w}}
    (S : ∀ n, SiteTorsorGerbeCentralExtension (J n) (𝒜 n) (𝓔 n) (𝒢 n))
    (hU : ∀ n (T : C n), Sieve.ofObjects (U n) T ∈ (J n) T)
    (hsurj : ∀ n (k : I n), Function.Surjective ((S n).ext.π.app (op (U n k))))
    (P : ∀ n, MulSheafTorsor (J n) (𝒢 n ⋙ forget GrpCat))
    (s : ∀ n (k : I n), (P n).carrier.obj (op (U n k)))
    (ξ : ∀ n, PresheafOfGroups.OneCochain (𝓔 n) (U n))
    (hξ : ∀ n (k₀ k₁ : I n) ⦃T : C n⦄ (a : T ⟶ U n k₀) (b : T ⟶ U n k₁),
      (S n).ext.π.app (op T) ((ξ n).ev k₀ k₁ a b) =
        (torsCocycleEquivOneCocycle (𝒢 n) (transition (P n) (s n))).ev k₀ k₁ a b) :
    GerbeTowerLiftingCondition := by
  letI : ∀ m, IsCommPresheaf (𝒜 m) := fun m =>
    isCommPresheaf_of_presheafCentralExtension (S m).ext
  exact
    { ObstructionSpace := ∀ m, Additive (H2 (U m) (𝒜 m))
      obstruction := fun n =>
        Pi.single n (Additive.ofMul ((S n).torsorObstructionCocycle (P n) (s n) (ξ n) (hξ n)).class)
      LiftType := fun n => {L : LiftAlong (forgetGrpNatTrans (S n).ext.π) (P n) //
        ∀ k : I n, Nonempty (L.torsor.carrier.obj (op (U n k)))}
      lift_of_zero := fun n h => by
        have h₁ : ((S n).torsorObstructionCocycle (P n) (s n) (ξ n) (hξ n)).class = 1 := by
          have hn := congrFun h n
          rw [Pi.single_eq_same, Pi.zero_apply] at hn
          exact Additive.ofMul.injective hn
        obtain ⟨L, hL⟩ := (torsorGerbeLiftExists_iff_obstructionClass_eq_one
          (S n) (hU n) (hsurj n) (P n) (s n) (ξ n) (hξ n)).mpr h₁
        exact ⟨⟨L, hL⟩⟩
      no_lift_of_nonzero := fun n h => by
        refine ⟨fun ⟨L, hL⟩ => h ?_⟩
        have h₁ : ((S n).torsorObstructionCocycle (P n) (s n) (ξ n) (hξ n)).class = 1 :=
          (torsorGerbeLiftExists_iff_obstructionClass_eq_one
            (S n) (hU n) (hsurj n) (P n) (s n) (ξ n) (hξ n)).mp ⟨L, hL⟩
        rw [h₁]
        simp }

/-! ### Concrete Non-Vacuous `1 → Multiplicative (ZMod 2) → Multiplicative (ZMod 4) → Multiplicative (ZMod 2) → 1` Witness -/

/-- Single-object delooping groupoid `BG` of a group `H` with diagram-order composition
`f ≫ g = f * g`, realizing homogeneous bar-resolution group cohomology as Čech cohomology on the
1-object cover `Unit → DeloopingGroupoid H`.

    TODO upstream: `Mathlib.CategoryTheory.SingleObj` — diagram-order delooping category. -/
inductive DeloopingGroupoid (H : Type w) : Type w
  | star : DeloopingGroupoid H

/-- `Category` structure on `DeloopingGroupoid H` with `Hom _ _ = H` and `f ≫ g = f * g`.

    TODO upstream: `Mathlib.CategoryTheory.SingleObj` — category instance on `DeloopingGroupoid`. -/
instance instCategoryDeloopingGroupoid {H : Type w} [Group H] :
    Category.{w} (DeloopingGroupoid H) where
  Hom _ _ := H
  id _ := (1 : H)
  comp (f g : H) := (f * g : H)
  id_comp f := one_mul f
  comp_id f := mul_one f
  assoc f g h := mul_assoc f g h

/-- Constant presheaf of groups on `C` with fiber `K`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1` — constant `GrpCat`
    presheaf. -/
abbrev constGrpPresheaf (C : Type u) [Category.{v} C] (K : Type w) [Group K] :
    Cᵒᵖ ⥤ GrpCat.{w} where
  obj _ := GrpCat.of K
  map _ := GrpCat.ofHom (MonoidHom.id K)

/-- `IsCommPresheaf` instance for `constGrpPresheaf C K` when `K` is commutative.

    TODO upstream: `Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1` — `IsCommPresheaf` on
    constant commutative presheaf. -/
instance instIsCommPresheafConst (C : Type u) [Category.{v} C] (K : Type w) [CommGroup K] :
    IsCommPresheaf (constGrpPresheaf C K) where
  comm _ x y := @mul_comm K _ x y

/-- Additive kernel inclusion `ZMod 2 →+ ZMod 4` (`x ↦ 2 * x.val`).

    TODO upstream: `Mathlib.Data.ZMod.Basic` — canonical order-2 subgroup inclusion `ZMod 2 →+ ZMod 4`. -/
def zmod2InlAdd : ZMod 2 →+ ZMod 4 where
  toFun x := if x = 0 then 0 else 2
  map_zero' := rfl
  map_add' := by decide

/-- Additive quotient projection `ZMod 4 →+ ZMod 2` (`y ↦ y.val`).

    TODO upstream: `Mathlib.Data.ZMod.Basic` — canonical mod-2 reduction `ZMod 4 →+ ZMod 2`. -/
def zmod4ProjAdd : ZMod 4 →+ ZMod 2 where
  toFun y := (y.val : ZMod 2)
  map_zero' := by decide
  map_add' := by decide

/-- Multiplicative kernel inclusion `Multiplicative (ZMod 2) →* Multiplicative (ZMod 4)`.

    TODO upstream: `Mathlib.Data.ZMod.Basic` — multiplicative `ZMod 2 →* ZMod 4` inclusion. -/
def zmod2InlMul : Multiplicative (ZMod 2) →* Multiplicative (ZMod 4) where
  toFun a := Multiplicative.ofAdd (zmod2InlAdd (Multiplicative.toAdd a))
  map_one' := by change Multiplicative.ofAdd (zmod2InlAdd 0) = 1; rw [map_zero]; rfl
  map_mul' a b := by
    change Multiplicative.ofAdd (zmod2InlAdd (Multiplicative.toAdd a + Multiplicative.toAdd b)) = _
    rw [map_add]
    rfl

/-- Multiplicative quotient projection `Multiplicative (ZMod 4) →* Multiplicative (ZMod 2)`.

    TODO upstream: `Mathlib.Data.ZMod.Basic` — multiplicative `ZMod 4 →* ZMod 2` projection. -/
def zmod4ProjMul : Multiplicative (ZMod 4) →* Multiplicative (ZMod 2) where
  toFun e := Multiplicative.ofAdd (zmod4ProjAdd (Multiplicative.toAdd e))
  map_one' := by change Multiplicative.ofAdd (zmod4ProjAdd 0) = 1; rw [map_zero]; rfl
  map_mul' e₁ e₂ := by
    change Multiplicative.ofAdd (zmod4ProjAdd (Multiplicative.toAdd e₁ + Multiplicative.toAdd e₂)) = _
    rw [map_add]
    rfl

/-- Base delooping groupoid `B(Multiplicative (ZMod 2))` for the concrete finite witness.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — finite `ZMod 2` test site for `H2`. -/
abbrev ZMod2Site : Type := DeloopingGroupoid (Multiplicative (ZMod 2))

/-- Single-member cover `Unit → ZMod2Site`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — universal point cover of `B(ZMod 2)`. -/
def zmod2Cover : Unit → ZMod2Site := fun _ => DeloopingGroupoid.star

/-- Concrete central extension `1 → Multiplicative (ZMod 2) → Multiplicative (ZMod 4) → Multiplicative (ZMod 2) → 1`
of constant presheaves on `ZMod2Site`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — `ZMod 2`/`ZMod 4` presheaf central extension. -/
def zmod2PresheafCentralExt :
    PresheafCentralExtension
      (constGrpPresheaf ZMod2Site (Multiplicative (ZMod 2)))
      (constGrpPresheaf ZMod2Site (Multiplicative (ZMod 4)))
      (constGrpPresheaf ZMod2Site (Multiplicative (ZMod 2))) where
  ι := { app := fun _ => GrpCat.ofHom zmod2InlMul }
  π := { app := fun _ => GrpCat.ofHom zmod4ProjMul }
  injective _ a₁ a₂ h := by
    have h' : zmod2InlAdd (Multiplicative.toAdd a₁) = zmod2InlAdd (Multiplicative.toAdd a₂) :=
      Multiplicative.ofAdd.injective h
    have hinj : ∀ x y : ZMod 2, zmod2InlAdd x = zmod2InlAdd y → x = y := by decide
    exact Multiplicative.toAdd.injective (hinj _ _ h')
  exact _ e := by
    constructor
    · intro h
      have h' : zmod4ProjAdd (Multiplicative.toAdd e) = 0 := Multiplicative.ofAdd.injective h
      have hex : ∀ y : ZMod 4, zmod4ProjAdd y = 0 → ∃ x : ZMod 2, zmod2InlAdd x = y := by decide
      obtain ⟨x, hx⟩ := hex _ h'
      exact ⟨Multiplicative.ofAdd x, congrArg Multiplicative.ofAdd hx⟩
    · rintro ⟨a, rfl⟩
      have hker : ∀ x : ZMod 2, zmod4ProjAdd (zmod2InlAdd x) = 0 := by decide
      exact congrArg Multiplicative.ofAdd (hker (Multiplicative.toAdd a))
  central _ a e := @mul_comm (Multiplicative (ZMod 4)) _ (zmod2InlMul a) e
  comm _ x y := @mul_comm (Multiplicative (ZMod 2)) _ x y

/-- Underlying group element of a morphism in `ZMod2Site`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — morphism extraction on `ZMod2Site`. -/
abbrev zmod2Hom {X Y : ZMod2Site} (f : X ⟶ Y) : Multiplicative (ZMod 2) := f

/-- Unobstructed trivial 1-cocycle on `zmod2Cover`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — trivial 1-cocycle on `B(ZMod 2)`. -/
def zmod2TrivialCocycle :
    PresheafOfGroups.OneCocycle
      (constGrpPresheaf ZMod2Site (Multiplicative (ZMod 2))) zmod2Cover where
  ev _ _ _ _ _ := 1
  ev_precomp _ _ _ _ _ _ _ := rfl
  ev_trans _ _ _ _ _ _ _ := mul_one 1

/-- Trivial 1-cochain lift of `zmod2TrivialCocycle`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — trivial 1-cochain lift on `B(ZMod 2)`. -/
def zmod2TrivialLift :
    PresheafOfGroups.OneCochain
      (constGrpPresheaf ZMod2Site (Multiplicative (ZMod 4))) zmod2Cover where
  ev _ _ _ _ _ := 1
  ev_precomp _ _ _ _ _ _ _ := rfl

/-- `zmod2TrivialLift` projects onto `zmod2TrivialCocycle`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — projection of `zmod2TrivialLift`. -/
theorem zmod2TrivialLift_proj (i j : Unit) {T : ZMod2Site}
    (a : T ⟶ zmod2Cover i) (b : T ⟶ zmod2Cover j) :
    zmod2PresheafCentralExt.π.app (op T) (zmod2TrivialLift.ev i j a b) =
      zmod2TrivialCocycle.ev i j a b :=
  map_one _

/-- Obstructed parity 1-cocycle `γ(a, b) = a⁻¹ * b` on `zmod2Cover`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — non-liftable `ZMod 2` 1-cocycle on `B(ZMod 2)`. -/
def zmod2ParityCocycle :
    PresheafOfGroups.OneCocycle
      (constGrpPresheaf ZMod2Site (Multiplicative (ZMod 2))) zmod2Cover where
  ev _ _ _ a b := (zmod2Hom a)⁻¹ * zmod2Hom b
  ev_precomp _ _ _ _ φ a b := by
    change (zmod2Hom a)⁻¹ * zmod2Hom b = (zmod2Hom φ * zmod2Hom a)⁻¹ * (zmod2Hom φ * zmod2Hom b)
    group
  ev_trans _ _ _ _ a b d := by
    change ((zmod2Hom a)⁻¹ * zmod2Hom b) * ((zmod2Hom b)⁻¹ * zmod2Hom d) = (zmod2Hom a)⁻¹ * zmod2Hom d
    group

/-- Set-theoretic section `Multiplicative (ZMod 2) → Multiplicative (ZMod 4)` sending `0 ↦ 0, 1 ↦ 1`.

    TODO upstream: `Mathlib.Data.ZMod.Basic` — set-theoretic section of `ZMod 4 → ZMod 2`. -/
def zmod2Section (g : Multiplicative (ZMod 2)) : Multiplicative (ZMod 4) :=
  Multiplicative.ofAdd (if Multiplicative.toAdd g = 0 then (0 : ZMod 4) else 1)

/-- Overlap 1-cochain lift `ξ(a, b) = zmod2Section (a⁻¹ * b)` of `zmod2ParityCocycle`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — overlap section lift of `zmod2ParityCocycle`. -/
def zmod2ParityLift :
    PresheafOfGroups.OneCochain
      (constGrpPresheaf ZMod2Site (Multiplicative (ZMod 4))) zmod2Cover where
  ev _ _ _ a b := zmod2Section ((zmod2Hom a)⁻¹ * zmod2Hom b)
  ev_precomp _ _ _ _ φ a b := by
    change zmod2Section ((zmod2Hom a)⁻¹ * zmod2Hom b) =
      zmod2Section ((zmod2Hom φ * zmod2Hom a)⁻¹ * (zmod2Hom φ * zmod2Hom b))
    congr 1
    group

/-- `zmod2ParityLift` projects onto `zmod2ParityCocycle` under `zmod2PresheafCentralExt.π`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — projection property of `zmod2ParityLift`. -/
theorem zmod2ParityLift_proj (i j : Unit) {T : ZMod2Site}
    (a : T ⟶ zmod2Cover i) (b : T ⟶ zmod2Cover j) :
    zmod2PresheafCentralExt.π.app (op T) (zmod2ParityLift.ev i j a b) =
      zmod2ParityCocycle.ev i j a b := by
  have hsec : ∀ z : ZMod 2, zmod4ProjAdd (if z = 0 then (0 : ZMod 4) else 1) = z := by decide
  exact congrArg Multiplicative.ofAdd (hsec (Multiplicative.toAdd ((zmod2Hom a)⁻¹ * zmod2Hom b)))

/-- Obstruction 2-cocycle of `zmod2TrivialCocycle` in `TwoCocycle zmod2Cover _`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — trivial obstruction cocycle on `B(ZMod 2)`. -/
noncomputable def zmod2TrivialObsCocycle :
    TwoCocycle zmod2Cover (constGrpPresheaf ZMod2Site (Multiplicative (ZMod 2))) where
  toTwoCochain := zmod2PresheafCentralExt.obstruction zmod2TrivialCocycle zmod2TrivialLift
    zmod2TrivialLift_proj
  cocycle := zmod2PresheafCentralExt.obstruction_cocycle zmod2TrivialCocycle zmod2TrivialLift
    zmod2TrivialLift_proj

/-- Obstruction 2-cocycle of `zmod2ParityCocycle` in `TwoCocycle zmod2Cover _`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — non-trivial obstruction cocycle on `B(ZMod 2)`. -/
noncomputable def zmod2ParityObsCocycle :
    TwoCocycle zmod2Cover (constGrpPresheaf ZMod2Site (Multiplicative (ZMod 2))) where
  toTwoCochain := zmod2PresheafCentralExt.obstruction zmod2ParityCocycle zmod2ParityLift
    zmod2ParityLift_proj
  cocycle := zmod2PresheafCentralExt.obstruction_cocycle zmod2ParityCocycle zmod2ParityLift
    zmod2ParityLift_proj

/-- **Unobstructed witness (`obstructionClass = 1`):** `zmod2TrivialObsCocycle.class = 1`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — vanishing obstruction of trivial cocycle. -/
theorem zmod2TrivialObsCocycle_class_eq_one :
    zmod2TrivialObsCocycle.class =
      (1 : H2 zmod2Cover (constGrpPresheaf ZMod2Site (Multiplicative (ZMod 2)))) := by
  rw [TwoCocycle.class_eq_one_iff IsCommPresheaf.comm]
  refine ⟨1, fun i j k T a b d => ?_⟩
  apply zmod2PresheafCentralExt.injective (op T)
  have hs := zmod2PresheafCentralExt.obstruction_spec zmod2TrivialCocycle zmod2TrivialLift
    zmod2TrivialLift_proj i j k a b d
  dsimp only [zmod2TrivialLift] at hs
  simp only [mul_one, PresheafOfGroups.OneCochain.one_ev, inv_one, map_one] at hs ⊢
  exact hs.symm

/-- **Obstructed witness (`obstructionClass ≠ 1`):** the `ZMod 2` parity cocycle on `B(ZMod 2)`
has **non-trivial** Čech/gerbe obstruction class in `H2 zmod2Cover (Multiplicative (ZMod 2))`!

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — non-vanishing `H²(B(Z/2), Z/2)` class
    of `1 → Z/2 → Z/4 → Z/2 → 1`. -/
theorem zmod2ParityObsCocycle_class_ne_one :
    zmod2ParityObsCocycle.class ≠
      (1 : H2 zmod2Cover (constGrpPresheaf ZMod2Site (Multiplicative (ZMod 2)))) := by
  intro htriv
  rw [TwoCocycle.class_eq_one_iff IsCommPresheaf.comm] at htriv
  rcases htriv with ⟨α, hα⟩
  let s : ZMod2Site := DeloopingGroupoid.star
  let g₀ : s ⟶ zmod2Cover () := Multiplicative.ofAdd (0 : ZMod 2)
  let g₁ : s ⟶ zmod2Cover () := Multiplicative.ofAdd (1 : ZMod 2)
  have hl00 : zmod2ParityLift.ev () () g₀ g₀ = 1 := by
    change zmod2Section ((zmod2Hom g₀)⁻¹ * zmod2Hom g₀) = 1
    rw [inv_mul_cancel]
    rfl
  have hc000 : zmod2ParityObsCocycle.ev () () () g₀ g₀ g₀ = Multiplicative.ofAdd (0 : ZMod 2) := by
    apply zmod2PresheafCentralExt.injective (op s)
    have hs := zmod2PresheafCentralExt.obstruction_spec zmod2ParityCocycle zmod2ParityLift
      zmod2ParityLift_proj () () () g₀ g₀ g₀
    change zmod2ParityLift.ev () () g₀ g₀ * zmod2ParityLift.ev () () g₀ g₀ =
      zmod2PresheafCentralExt.ι.app (op s) (zmod2ParityObsCocycle.ev () () () g₀ g₀ g₀) *
        zmod2ParityLift.ev () () g₀ g₀ at hs
    rw [hl00, mul_one, mul_one] at hs
    exact hs.symm
  have hc010 : zmod2ParityObsCocycle.ev () () () g₀ g₁ g₀ = Multiplicative.ofAdd (1 : ZMod 2) := by
    apply zmod2PresheafCentralExt.injective (op s)
    have hs := zmod2PresheafCentralExt.obstruction_spec zmod2ParityCocycle zmod2ParityLift
      zmod2ParityLift_proj () () () g₀ g₁ g₀
    change zmod2ParityLift.ev () () g₀ g₁ * zmod2ParityLift.ev () () g₁ g₀ =
      zmod2PresheafCentralExt.ι.app (op s) (zmod2ParityObsCocycle.ev () () () g₀ g₁ g₀) *
        zmod2ParityLift.ev () () g₀ g₀ at hs
    have hl01 : zmod2ParityLift.ev () () g₀ g₁ = Multiplicative.ofAdd (1 : ZMod 4) := by
      have hsub : (zmod2Hom g₀)⁻¹ * zmod2Hom g₁ = Multiplicative.ofAdd (1 : ZMod 2) :=
        congrArg Multiplicative.ofAdd (by decide : -(0 : ZMod 2) + 1 = 1)
      change zmod2Section ((zmod2Hom g₀)⁻¹ * zmod2Hom g₁) = _
      rw [hsub]
      rfl
    have hl10 : zmod2ParityLift.ev () () g₁ g₀ = Multiplicative.ofAdd (1 : ZMod 4) := by
      have hsub : (zmod2Hom g₁)⁻¹ * zmod2Hom g₀ = Multiplicative.ofAdd (1 : ZMod 2) :=
        congrArg Multiplicative.ofAdd (by decide : -(1 : ZMod 2) + 0 = 1)
      change zmod2Section ((zmod2Hom g₁)⁻¹ * zmod2Hom g₀) = _
      rw [hsub]
      rfl
    rw [hl00, hl01, hl10, mul_one] at hs
    have htwo : Multiplicative.ofAdd (1 : ZMod 4) * Multiplicative.ofAdd (1 : ZMod 4) =
        zmod2PresheafCentralExt.ι.app (op s) (Multiplicative.ofAdd (1 : ZMod 2)) :=
      congrArg Multiplicative.ofAdd (by decide : (1 : ZMod 4) + 1 = zmod2InlAdd 1)
    exact hs.symm.trans htwo
  have hα00 : α.ev () () g₀ g₀ = 1 := by
    have e := hα () () () g₀ g₀ g₀
    rw [hc000] at e
    change (1 : Multiplicative (ZMod 2)) =
      α.ev () () g₀ g₀ * α.ev () () g₀ g₀ * (α.ev () () g₀ g₀)⁻¹ at e
    rw [mul_inv_cancel_right] at e
    exact e.symm
  have hα_symm : α.ev () () g₁ g₀ = α.ev () () g₀ g₁ := by
    have hpre := α.ev_precomp () () g₁ g₀ g₁
    change α.ev () () g₀ g₁ = α.ev () () (g₁ ≫ g₀) (g₁ ≫ g₁) at hpre
    have hg10 : (g₁ ≫ g₀) = g₁ :=
      congrArg Multiplicative.ofAdd (by decide : (1 : ZMod 2) + 0 = 1)
    have hg11 : (g₁ ≫ g₁) = g₀ :=
      congrArg Multiplicative.ofAdd (by decide : (1 : ZMod 2) + 1 = 0)
    rw [hg10, hg11] at hpre
    exact hpre.symm
  have e010 := hα () () () g₀ g₁ g₀
  rw [hc010, hα00, hα_symm, inv_one, mul_one] at e010
  have hsq : ∀ x : Multiplicative (ZMod 2), x * x = 1 := by
    intro x
    have hadd : ∀ z : ZMod 2, z + z = 0 := by decide
    exact congrArg Multiplicative.ofAdd (hadd (Multiplicative.toAdd x))
  rw [hsq] at e010
  have hne : Multiplicative.ofAdd (1 : ZMod 2) ≠ (1 : Multiplicative (ZMod 2)) := by
    intro h
    have h' : (1 : ZMod 2) = 0 := Multiplicative.ofAdd.injective h
    exact absurd h' (by decide)
  exact hne e010

/-- `H2 zmod2Cover (constGrpPresheaf ZMod2Site (Multiplicative (ZMod 2)))` is genuinely `Nontrivial`.

    TODO upstream: `Mathlib.CategoryTheory.Sites.Gerbe` — non-triviality of `H²(B(Z/2), Z/2)`. -/
theorem nontrivial_h2_zmod2Site :
    Nontrivial (H2 zmod2Cover (constGrpPresheaf ZMod2Site (Multiplicative (ZMod 2)))) :=
  ⟨zmod2ParityObsCocycle.class, 1, zmod2ParityObsCocycle_class_ne_one⟩

end GerbeTowerAndConcreteWitness

end MathlibExt.StackGerbeCentralExtensionTheorem417
