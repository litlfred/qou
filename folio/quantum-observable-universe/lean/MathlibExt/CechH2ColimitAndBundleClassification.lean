/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.CechColimitConverse
import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.Algebra.Category.Grp.Basic
import Mathlib.Topology.ContinuousMap.Algebra
import Mathlib.Topology.Sets.Opens
import Mathlib.Topology.FiberBundle.Basic
import Mathlib.CategoryTheory.Category.Preorder

/-!
# Čech $\check{H}^2(\mathcal{U}; A)$ Group, Refinement Colimit, and Principal $G$-Bundle Classification

Drains open items **4(b)** and **4(c)** (general topological group $G$) of bean `qou-bvxd`
(parent `qou-533l`) with `0 sorry`, `0` custom axioms, and `0` transcendental/analytic imports
(so this module stays 100% pure across the strangler boundary; the $G = U(1)$ / `expExtension`
and good-cover `CechLocalLog` specialization lives in
`QOU/Transcendental/MathlibExt/CechChernGoodCoverLift.lean`):

1. **§1 — Item 4(b): Additive Čech $\check{H}^2(\mathcal{U}; A)$ Group, Prism Homotopy, and Filtered Colimit:**
   - Defines locally constant sections `LocConstMap V A` (`AddCommGroup` for any `[AddCommGroup A]`
     with no topology required on `A`), Čech cochain groups `CechOneCochain U A`,
     `CechTwoCochain U A`, `CechThreeCochain U A`, differentials `cechD1` and `cechD2` with
     `cechD2_comp_cechD1 : (cechD2 U A).comp (cechD1 U A) = 0`, cocycle subgroup
     `CechTwoCocycle U A`, coboundary subgroup `CechTwoCoboundary U A`, and quotient abelian
     group `CechH2 U A` (`AddCommGroup (CechH2 U A)`).
   - Proves **Prism Homotopy Independence (`refinementPullback_indep_of_map`):** any two
     refinement maps `ρ, ρ' : CoverRefinement V U` induce **identical** group homomorphisms
     `cechH2Pull ρ = cechH2Pull ρ' : CechH2 U A →+ CechH2 V A` via the explicit prism 1-cochain
     homotopy `(h c)_{ab} = c_{ρ(a), ρ'(a), ρ'(b)} - c_{ρ(a), ρ(b), ρ'(b)}`.
   - Constructs the directed preorder of open covers `OpenCoverPreorder X`, assembles the functor
     `cechH2Functor X A : OpenCoverPreorder X ⥤ AddCommGrpCat`, and constructs the filtered
     colimit abelian group `CechH2Colim X A` (`AddCommGroup (CechH2Colim X A)`) together with
     canonical `AddMonoidHom` cocone maps `toCechH2Colim`, universal property `CechH2Colim.desc`,
     and filtered vanishing characterization `toCechH2Colim_eq_zero_iff`.

2. **§2 — Item 4(c): Principal $G$-Bundle Transition Cocycles, `CechH1 U G`, Glued Total Space, and `FiberBundleCore`:**
   - Defines `TransitionCocycle U G` ($g_{ij} : C(U_i \cap U_j, G)$ with $g_{ij} g_{jk} = g_{ik}$,
     deriving $g_{ii} = 1$ and $g_{ji} = g_{ij}^{-1}$), gauge equivalence `GaugeEquiv`
     ($g'_{ij} = h_i g_{ij} h_j^{-1}$), and the Čech cohomology set `CechH1 U G` (upgraded to
     `CommGroup (CechH1 U G)` when `[CommGroup G]`).
   - Proves exact bijections `transitionCocycleEquivOneCocycle` with
     `PresheafOfGroups.OneCocycle (contGrpPresheaf X G) U` and `cechH1EquivNonabelianH1` with
     Mathlib's `PresheafOfGroups.H1 (contGrpPresheaf X G) U`.
   - Constructs the explicit glued total space `GluedPrincipalBundle c := Quotient (gluingSetoid c)`
     on `Σ i, U i × G`, its base projection `proj`, free and transitive right principal `G`-action
     on fibers, local trivialization bijections `localTrivEquiv` recovering `c.g i j`,
     gauge-equivalence bundle isomorphism `gluedBundleEquivOfGauge`, and Mathlib's
     `toFiberBundleCore : FiberBundleCore I X G`.

-- Ref: [yekutieli2010] A. Yekutieli, Central Extensions of Gerbes, Adv. Math. 225 (2010), arXiv:0801.0083.
-- Ref: [manuscript] lifting-and-descent, thm:qu-to-qou items 2-3 (bean qou-bvxd)
-/

set_option autoImplicit false

universe u v w w'

namespace MathlibExt.CechH2ColimitAndBundleClassification

open CategoryTheory Opposite TopologicalSpace
open _root_.CentralExtension
open CentralExtension.CechGerbe

/-! ## §1. Additive Čech $\check{H}^2(\mathcal{U}; A)$, Prism Homotopy, and Filtered Colimit -/

section LocConst

variable {X : Type u} [TopologicalSpace X]

/-- Locally constant `A`-valued functions on an open subset `V : Opens X`.
Requires no topology on `A`, vanishes on `⊥ : Opens X`, and agrees with continuous functions
`C(V, A)` whenever `A` carries the discrete topology. -/
@[ext]
structure LocConstMap (V : Opens X) (A : Type v) where
  /-- Underlying function on the open set `V`. -/
  toFun : V → A
  /-- Local constancy on open neighborhoods in `X`. -/
  isLocConst : ∀ x : V, ∃ W : Opens X, x.1 ∈ W ∧ ∀ y : V, y.1 ∈ W → toFun y = toFun x

namespace LocConstMap

instance instCoeFun (V : Opens X) (A : Type v) : CoeFun (LocConstMap V A) (fun _ => V → A) where
  coe := LocConstMap.toFun

section AddCommGroup

variable {V : Opens X} {A : Type v} [AddCommGroup A]

instance instZero : Zero (LocConstMap V A) where
  zero := ⟨fun _ => 0, fun _ => ⟨⊤, trivial, fun _ _ => rfl⟩⟩

instance instAdd : Add (LocConstMap V A) where
  add f g :=
    { toFun := fun x => f x + g x
      isLocConst := fun x => by
        obtain ⟨W₁, hx₁, h₁⟩ := f.isLocConst x
        obtain ⟨W₂, hx₂, h₂⟩ := g.isLocConst x
        exact ⟨W₁ ⊓ W₂, ⟨hx₁, hx₂⟩, fun y hy => by rw [h₁ y hy.1, h₂ y hy.2]⟩ }

instance instNeg : Neg (LocConstMap V A) where
  neg f :=
    { toFun := fun x => -f x
      isLocConst := fun x => by
        obtain ⟨W, hx, h⟩ := f.isLocConst x
        exact ⟨W, hx, fun y hy => by rw [h y hy]⟩ }

instance instSub : Sub (LocConstMap V A) where
  sub f g :=
    { toFun := fun x => f x - g x
      isLocConst := fun x => by
        obtain ⟨W₁, hx₁, h₁⟩ := f.isLocConst x
        obtain ⟨W₂, hx₂, h₂⟩ := g.isLocConst x
        exact ⟨W₁ ⊓ W₂, ⟨hx₁, hx₂⟩, fun y hy => by rw [h₁ y hy.1, h₂ y hy.2]⟩ }

@[simp] theorem zero_apply (x : V) : (0 : LocConstMap V A) x = 0 := rfl
@[simp] theorem add_apply (f g : LocConstMap V A) (x : V) : (f + g) x = f x + g x := rfl
@[simp] theorem neg_apply (f : LocConstMap V A) (x : V) : (-f) x = -f x := rfl
@[simp] theorem sub_apply (f g : LocConstMap V A) (x : V) : (f - g) x = f x - g x := rfl

instance instAddCommGroup : AddCommGroup (LocConstMap V A) where
  add_assoc f g h := by ext x; exact add_assoc (f x) (g x) (h x)
  zero_add f := by ext x; exact zero_add (f x)
  add_zero f := by ext x; exact add_zero (f x)
  neg_add_cancel f := by ext x; exact neg_add_cancel (f x)
  add_comm f g := by ext x; exact add_comm (f x) (g x)
  sub_eq_add_neg f g := by ext x; exact sub_eq_add_neg (f x) (g x)
  nsmul := nsmulRec
  zsmul := zsmulRec

/-- Restriction of locally constant functions along an inclusion `Z ≤ Y` of opens, as an
`AddMonoidHom`. -/
def restrict {Y Z : Opens X} (h : Z ≤ Y) : LocConstMap Y A →+ LocConstMap Z A where
  toFun f :=
    { toFun := fun z => f ⟨z.1, h z.2⟩
      isLocConst := fun z => by
        obtain ⟨W, hzW, hfW⟩ := f.isLocConst ⟨z.1, h z.2⟩
        exact ⟨W, hzW, fun y hy => hfW ⟨y.1, h y.2⟩ hy⟩ }
  map_zero' := by ext z; rfl
  map_add' _ _ := by ext z; rfl

@[simp] theorem restrict_apply {Y Z : Opens X} (h : Z ≤ Y) (f : LocConstMap Y A) (z : Z) :
    restrict h f z = f ⟨z.1, h z.2⟩ := rfl

@[simp] theorem restrict_id (Y : Opens X) (f : LocConstMap Y A) :
    restrict (le_refl Y) f = f := by
  ext y; rfl

theorem restrict_comp {Y Z W : Opens X} (h₁ : W ≤ Z) (h₂ : Z ≤ Y) (f : LocConstMap Y A) :
    restrict h₁ (restrict h₂ f) = restrict (h₁.trans h₂) f := by
  ext w; rfl

/-- Constant section on `V` associated to an element `a : A`. -/
def const (V : Opens X) (a : A) : LocConstMap V A where
  toFun _ := a
  isLocConst _ := ⟨⊤, trivial, fun _ _ => rfl⟩

end AddCommGroup

end LocConstMap

end LocConst

section AdditiveCechH2

variable {X : Type u} [TopologicalSpace X]

/-- Čech 1-cochains on `U : I → Opens X` with values in locally constant `A`-sections on
pairwise overlaps `U i ⊓ U j`. -/
abbrev CechOneCochain {I : Type w} (U : I → Opens X) (A : Type v) :=
  ∀ i j : I, LocConstMap (U i ⊓ U j) A

/-- Čech 2-cochains on `U : I → Opens X` with values in locally constant `A`-sections on
triple overlaps `U i ⊓ U j ⊓ U k`. -/
abbrev CechTwoCochain {I : Type w} (U : I → Opens X) (A : Type v) :=
  ∀ i j k : I, LocConstMap (U i ⊓ U j ⊓ U k) A

/-- Čech 3-cochains on `U : I → Opens X` with values in locally constant `A`-sections on
quadruple overlaps `U i ⊓ U j ⊓ U k ⊓ U l`. -/
abbrev CechThreeCochain {I : Type w} (U : I → Opens X) (A : Type v) :=
  ∀ i j k l : I, LocConstMap (U i ⊓ U j ⊓ U k ⊓ U l) A

/-- First Čech coboundary `δ₁ : C¹(U; A) →+ C²(U; A)`,
`(δ₁ α)_{ijk} = α_{ij}|_{U_{ijk}} + α_{jk}|_{U_{ijk}} - α_{ik}|_{U_{ijk}}`. -/
def cechD1 {I : Type w} (U : I → Opens X) (A : Type v) [AddCommGroup A] :
    CechOneCochain U A →+ CechTwoCochain U A where
  toFun α i j k :=
    LocConstMap.restrict inf_le_left (α i j) +
      LocConstMap.restrict (le_inf (inf_le_left.trans inf_le_right) inf_le_right) (α j k) -
      LocConstMap.restrict (le_inf (inf_le_left.trans inf_le_left) inf_le_right) (α i k)
  map_zero' := by
    funext i j k; ext x
    simp
  map_add' α β := by
    funext i j k; ext x
    simp only [Pi.add_apply, LocConstMap.add_apply, LocConstMap.sub_apply,
      LocConstMap.restrict_apply]
    abel

@[simp] theorem cechD1_apply {I : Type w} (U : I → Opens X) {A : Type v} [AddCommGroup A]
    (α : CechOneCochain U A) (i j k : I) (x : (U i ⊓ U j ⊓ U k : Opens X)) :
    cechD1 U A α i j k x =
      α i j ⟨x.1, x.2.1⟩ + α j k ⟨x.1, x.2.1.2, x.2.2⟩ - α i k ⟨x.1, x.2.1.1, x.2.2⟩ := rfl

/-- Second Čech coboundary `δ₂ : C²(U; A) →+ C³(U; A)`,
`(δ₂ c)_{ijkl} = c_{jkl} - c_{ikl} + c_{ijl} - c_{ijk}`. -/
def cechD2 {I : Type w} (U : I → Opens X) (A : Type v) [AddCommGroup A] :
    CechTwoCochain U A →+ CechThreeCochain U A where
  toFun c i j k l :=
    LocConstMap.restrict
        (le_inf (le_inf ((inf_le_left.trans inf_le_left).trans inf_le_right)
          (inf_le_left.trans inf_le_right)) inf_le_right) (c j k l) -
      LocConstMap.restrict
        (le_inf (le_inf ((inf_le_left.trans inf_le_left).trans inf_le_left)
          (inf_le_left.trans inf_le_right)) inf_le_right) (c i k l) +
      LocConstMap.restrict
        (le_inf (inf_le_left.trans inf_le_left) inf_le_right) (c i j l) -
      LocConstMap.restrict inf_le_left (c i j k)
  map_zero' := by
    funext i j k l; ext x
    simp
  map_add' c₁ c₂ := by
    funext i j k l; ext x
    simp only [Pi.add_apply, LocConstMap.add_apply, LocConstMap.sub_apply,
      LocConstMap.restrict_apply]
    abel

@[simp] theorem cechD2_apply {I : Type w} (U : I → Opens X) {A : Type v} [AddCommGroup A]
    (c : CechTwoCochain U A) (i j k l : I) (x : (U i ⊓ U j ⊓ U k ⊓ U l : Opens X)) :
    cechD2 U A c i j k l x =
      c j k l ⟨x.1, ⟨x.2.1.1.2, x.2.1.2⟩, x.2.2⟩ -
        c i k l ⟨x.1, ⟨x.2.1.1.1, x.2.1.2⟩, x.2.2⟩ +
        c i j l ⟨x.1, x.2.1.1, x.2.2⟩ -
        c i j k ⟨x.1, x.2.1⟩ := rfl

/-- **Cochain complex identity `δ₂ ∘ δ₁ = 0`.** -/
theorem cechD2_comp_cechD1 {I : Type w} (U : I → Opens X) (A : Type v) [AddCommGroup A] :
    (cechD2 U A).comp (cechD1 U A) = 0 := by
  ext α i j k l x
  simp only [AddMonoidHom.comp_apply, AddMonoidHom.zero_apply, Pi.zero_apply,
    LocConstMap.zero_apply, cechD2_apply, cechD1_apply]
  abel

/-- Subgroup of Čech 2-cocycles `Z²(U; A) = ker δ₂ ≤ C²(U; A)`. -/
def CechTwoCocycle {I : Type w} (U : I → Opens X) (A : Type v) [AddCommGroup A] :
    AddSubgroup (CechTwoCochain U A) :=
  (cechD2 U A).ker

theorem mem_cechTwoCocycle_iff {I : Type w} {U : I → Opens X} {A : Type v} [AddCommGroup A]
    (c : CechTwoCochain U A) :
    c ∈ CechTwoCocycle U A ↔
      ∀ (i j k l : I) (x : X) (hi : x ∈ U i) (hj : x ∈ U j) (hk : x ∈ U k) (hl : x ∈ U l),
        c i j k ⟨x, ⟨hi, hj⟩, hk⟩ + c i k l ⟨x, ⟨hi, hk⟩, hl⟩ =
          c j k l ⟨x, ⟨hj, hk⟩, hl⟩ + c i j l ⟨x, ⟨hi, hj⟩, hl⟩ := by
  rw [CechTwoCocycle, AddMonoidHom.mem_ker]
  constructor
  · intro hc i j k l x hi hj hk hl
    have hx := congrArg (fun f : CechThreeCochain U A => f i j k l ⟨x, ⟨⟨hi, hj⟩, hk⟩, hl⟩) hc
    simp only [cechD2_apply, Pi.zero_apply, LocConstMap.zero_apply] at hx
    rw [← sub_eq_zero]
    calc (c i j k ⟨x, ⟨hi, hj⟩, hk⟩ + c i k l ⟨x, ⟨hi, hk⟩, hl⟩) -
          (c j k l ⟨x, ⟨hj, hk⟩, hl⟩ + c i j l ⟨x, ⟨hi, hj⟩, hl⟩)
        = -(c j k l ⟨x, ⟨hj, hk⟩, hl⟩ - c i k l ⟨x, ⟨hi, hk⟩, hl⟩ +
              c i j l ⟨x, ⟨hi, hj⟩, hl⟩ - c i j k ⟨x, ⟨hi, hj⟩, hk⟩) := by abel
      _ = 0 := by rw [hx, neg_zero]
  · intro hc
    funext i j k l; ext ⟨x, ⟨⟨hi, hj⟩, hk⟩, hl⟩
    simp only [cechD2_apply, Pi.zero_apply, LocConstMap.zero_apply]
    have h := hc i j k l x hi hj hk hl
    calc c j k l ⟨x, ⟨hj, hk⟩, hl⟩ - c i k l ⟨x, ⟨hi, hk⟩, hl⟩ +
          c i j l ⟨x, ⟨hi, hj⟩, hl⟩ - c i j k ⟨x, ⟨hi, hj⟩, hk⟩
        = (c j k l ⟨x, ⟨hj, hk⟩, hl⟩ + c i j l ⟨x, ⟨hi, hj⟩, hl⟩) -
            (c i j k ⟨x, ⟨hi, hj⟩, hk⟩ + c i k l ⟨x, ⟨hi, hk⟩, hl⟩) := by abel
      _ = 0 := sub_eq_zero.mpr h.symm

/-- Coboundary map `δ₁` landing inside `CechTwoCocycle U A` (using `δ₂ ∘ δ₁ = 0`). -/
def cechD1ToCocycle {I : Type w} (U : I → Opens X) (A : Type v) [AddCommGroup A] :
    CechOneCochain U A →+ CechTwoCocycle U A where
  toFun α := ⟨cechD1 U A α, by
    rw [CechTwoCocycle, AddMonoidHom.mem_ker, ← AddMonoidHom.comp_apply, cechD2_comp_cechD1]
    rfl⟩
  map_zero' := Subtype.ext (map_zero _)
  map_add' α β := Subtype.ext (map_add _ α β)

/-- Subgroup of Čech 2-coboundaries `B²(U; A) = range(δ₁) ≤ Z²(U; A)`. -/
def CechTwoCoboundary {I : Type w} (U : I → Opens X) (A : Type v) [AddCommGroup A] :
    AddSubgroup (CechTwoCocycle U A) :=
  (cechD1ToCocycle U A).range

/-- **Čech $\check{H}^2(\mathcal{U}; A)$ abelian group**: quotient `Z²(U; A) ⧸ B²(U; A)`. -/
abbrev CechH2 {I : Type w} (U : I → Opens X) (A : Type v) [AddCommGroup A] : Type (max u v w) :=
  CechTwoCocycle U A ⧸ CechTwoCoboundary U A

/-- Canonical quotient homomorphism `Z²(U; A) →+ Ȟ²(U; A)`. -/
def cechH2Mk {I : Type w} (U : I → Opens X) (A : Type v) [AddCommGroup A] :
    CechTwoCocycle U A →+ CechH2 U A :=
  QuotientAddGroup.mk' (CechTwoCoboundary U A)

theorem cechH2Mk_eq_zero_iff {I : Type w} {U : I → Opens X} {A : Type v} [AddCommGroup A]
    (c : CechTwoCocycle U A) :
    cechH2Mk U A c = 0 ↔ ∃ α : CechOneCochain U A, cechD1 U A α = c.1 := by
  rw [cechH2Mk, ← AddMonoidHom.mem_ker, QuotientAddGroup.ker_mk', CechTwoCoboundary,
    AddMonoidHom.mem_range]
  exact ⟨fun ⟨α, hα⟩ => ⟨α, congrArg Subtype.val hα⟩, fun ⟨α, hα⟩ => ⟨α, Subtype.ext hα⟩⟩

/-! ### Cover refinements and the explicit prism homotopy -/

/-- A refinement map from `V : J → Opens X` into `U : I → Opens X`: an index map `idx : J → I`
with `V j ≤ U (idx j)` for all `j : J`. -/
structure CoverRefinement {I : Type w} {J : Type w'} (V : J → Opens X) (U : I → Opens X) where
  /-- Index refinement map `J → I`. -/
  idx : J → I
  /-- Inclusion `V j ≤ U (idx j)` for each `j`. -/
  le : ∀ j : J, V j ≤ U (idx j)

namespace CoverRefinement

/-- Identity refinement of an open family `U`. -/
def id {I : Type w} (U : I → Opens X) : CoverRefinement U U where
  idx i := i
  le _ := le_rfl

/-- Composition of cover refinements. -/
def comp {I : Type w} {J : Type w'} {K : Type*} {W : K → Opens X} {V : J → Opens X}
    {U : I → Opens X} (σ : CoverRefinement W V) (ρ : CoverRefinement V U) :
    CoverRefinement W U where
  idx k := ρ.idx (σ.idx k)
  le k := (σ.le k).trans (ρ.le (σ.idx k))

end CoverRefinement

/-- Pullback of Čech 1-cochains along a refinement `ρ : CoverRefinement V U`. -/
def pullOneCochainAdd {I : Type w} {J : Type w'} {V : J → Opens X} {U : I → Opens X}
    {A : Type v} [AddCommGroup A] (ρ : CoverRefinement V U) :
    CechOneCochain U A →+ CechOneCochain V A where
  toFun α a b :=
    LocConstMap.restrict (inf_le_inf (ρ.le a) (ρ.le b)) (α (ρ.idx a) (ρ.idx b))
  map_zero' := by funext a b; ext x; rfl
  map_add' _ _ := by funext a b; ext x; rfl

/-- Pullback of Čech 2-cochains along a refinement `ρ : CoverRefinement V U`. -/
def pullTwoCochainAdd {I : Type w} {J : Type w'} {V : J → Opens X} {U : I → Opens X}
    {A : Type v} [AddCommGroup A] (ρ : CoverRefinement V U) :
    CechTwoCochain U A →+ CechTwoCochain V A where
  toFun c a b d :=
    LocConstMap.restrict (inf_le_inf (inf_le_inf (ρ.le a) (ρ.le b)) (ρ.le d))
      (c (ρ.idx a) (ρ.idx b) (ρ.idx d))
  map_zero' := by funext a b d; ext x; rfl
  map_add' _ _ := by funext a b d; ext x; rfl

theorem pullTwoCochainAdd_cechD1 {I : Type w} {J : Type w'} {V : J → Opens X} {U : I → Opens X}
    {A : Type v} [AddCommGroup A] (ρ : CoverRefinement V U) (α : CechOneCochain U A) :
    pullTwoCochainAdd ρ (cechD1 U A α) = cechD1 V A (pullOneCochainAdd ρ α) := by
  funext a b d; ext x; rfl

/-- Pullback of Čech 2-cocycles along a refinement `ρ : CoverRefinement V U`. -/
def pullTwoCocycle {I : Type w} {J : Type w'} {V : J → Opens X} {U : I → Opens X}
    {A : Type v} [AddCommGroup A] (ρ : CoverRefinement V U) :
    CechTwoCocycle U A →+ CechTwoCocycle V A where
  toFun c := ⟨pullTwoCochainAdd ρ c.1, by
    rw [mem_cechTwoCocycle_iff]
    intro a b k d x ha hb hk hd
    exact (mem_cechTwoCocycle_iff c.1).mp c.2 (ρ.idx a) (ρ.idx b) (ρ.idx k) (ρ.idx d) x
      (ρ.le a ha) (ρ.le b hb) (ρ.le k hk) (ρ.le d hd)⟩
  map_zero' := Subtype.ext (map_zero _)
  map_add' c₁ c₂ := Subtype.ext (map_add _ c₁.1 c₂.1)

/-- Induced refinement pullback homomorphism `ρ^* : Ȟ²(U; A) →+ Ȟ²(V; A)`. -/
def cechH2Pull {I : Type w} {J : Type w'} {V : J → Opens X} {U : I → Opens X}
    {A : Type v} [AddCommGroup A] (ρ : CoverRefinement V U) :
    CechH2 U A →+ CechH2 V A :=
  QuotientAddGroup.lift (CechTwoCoboundary U A)
    ((cechH2Mk V A).comp (pullTwoCocycle ρ))
    (by
      rintro _ ⟨α, rfl⟩
      rw [AddMonoidHom.mem_ker, AddMonoidHom.comp_apply, cechH2Mk_eq_zero_iff]
      exact ⟨pullOneCochainAdd ρ α, (pullTwoCochainAdd_cechD1 ρ α).symm⟩)

@[simp] theorem cechH2Pull_mk {I : Type w} {J : Type w'} {V : J → Opens X} {U : I → Opens X}
    {A : Type v} [AddCommGroup A] (ρ : CoverRefinement V U) (c : CechTwoCocycle U A) :
    cechH2Pull ρ (cechH2Mk U A c) = cechH2Mk V A (pullTwoCocycle ρ c) := rfl

@[simp] theorem cechH2Pull_id {I : Type w} (U : I → Opens X) (A : Type v) [AddCommGroup A] :
    cechH2Pull (A := A) (CoverRefinement.id U) = AddMonoidHom.id (CechH2 U A) := by
  apply AddMonoidHom.ext
  intro q
  exact Quotient.inductionOn q fun _ => rfl

theorem cechH2Pull_comp {I : Type w} {J : Type w'} {K : Type*}
    {W : K → Opens X} {V : J → Opens X} {U : I → Opens X} {A : Type v} [AddCommGroup A]
    (σ : CoverRefinement W V) (ρ : CoverRefinement V U) :
    cechH2Pull (A := A) (σ.comp ρ) = (cechH2Pull σ).comp (cechH2Pull ρ) := by
  apply AddMonoidHom.ext
  intro q
  exact Quotient.inductionOn q fun _ => rfl

/-- **Explicit Prism 1-Cochain Homotopy (`prismHomotopy`):**
For two refinements `ρ, ρ' : CoverRefinement V U` and a 2-cocycle `c ∈ Z²(U; A)`,
`(h c)_{ab} := c_{ρ(a), ρ'(a), ρ'(b)}|_{V_{ab}} - c_{ρ(a), ρ(b), ρ'(b)}|_{V_{ab}}`. -/
def prismHomotopy {I : Type w} {J : Type w'} {V : J → Opens X} {U : I → Opens X}
    {A : Type v} [AddCommGroup A] (ρ ρ' : CoverRefinement V U) :
    CechTwoCocycle U A →+ CechOneCochain V A where
  toFun c a b :=
    LocConstMap.restrict
        (le_inf (le_inf (inf_le_left.trans (ρ.le a)) (inf_le_left.trans (ρ'.le a)))
          (inf_le_right.trans (ρ'.le b)))
        (c.1 (ρ.idx a) (ρ'.idx a) (ρ'.idx b)) -
      LocConstMap.restrict
        (le_inf (inf_le_inf (ρ.le a) (ρ.le b)) (inf_le_right.trans (ρ'.le b)))
        (c.1 (ρ.idx a) (ρ.idx b) (ρ'.idx b))
  map_zero' := by
    funext a b; ext x; simp
  map_add' c₁ c₂ := by
    funext a b; ext x
    simp only [AddSubgroup.coe_add, Pi.add_apply, LocConstMap.add_apply,
      LocConstMap.sub_apply, LocConstMap.restrict_apply]
    abel

/-- **Prism Cochain Homotopy Identity:**
`δ₁(h c) = ρ'^* c - ρ^* c` on `V_a ⊓ V_b ⊓ V_d` for every unnormalized 2-cocycle `c`. -/
theorem cechD1_prismHomotopy {I : Type w} {J : Type w'} {V : J → Opens X} {U : I → Opens X}
    {A : Type v} [AddCommGroup A] (ρ ρ' : CoverRefinement V U) (c : CechTwoCocycle U A) :
    cechD1 V A (prismHomotopy ρ ρ' c) = (pullTwoCocycle ρ' c).1 - (pullTwoCocycle ρ c).1 := by
  have hcoc := (mem_cechTwoCocycle_iff c.1).mp c.2
  funext a b d; ext ⟨x, ⟨ha, hb⟩, hd⟩
  simp only [cechD1_apply, prismHomotopy, AddMonoidHom.coe_mk, ZeroHom.coe_mk,
    LocConstMap.sub_apply, LocConstMap.restrict_apply, pullTwoCocycle, pullTwoCochainAdd,
    Pi.sub_apply]
  have s1 := hcoc (ρ.idx a) (ρ'.idx a) (ρ'.idx b) (ρ'.idx d) x
    (ρ.le a ha) (ρ'.le a ha) (ρ'.le b hb) (ρ'.le d hd)
  have s2 := hcoc (ρ.idx a) (ρ.idx b) (ρ'.idx b) (ρ'.idx d) x
    (ρ.le a ha) (ρ.le b hb) (ρ'.le b hb) (ρ'.le d hd)
  have s3 := hcoc (ρ.idx a) (ρ.idx b) (ρ.idx d) (ρ'.idx d) x
    (ρ.le a ha) (ρ.le b hb) (ρ.le d hd) (ρ'.le d hd)
  have hcomb :
      (c.1 (ρ.idx a) (ρ'.idx a) (ρ'.idx b) ⟨x, ⟨ρ.le a ha, ρ'.le a ha⟩, ρ'.le b hb⟩ +
        c.1 (ρ.idx a) (ρ'.idx b) (ρ'.idx d) ⟨x, ⟨ρ.le a ha, ρ'.le b hb⟩, ρ'.le d hd⟩) +
      (c.1 (ρ.idx b) (ρ'.idx b) (ρ'.idx d) ⟨x, ⟨ρ.le b hb, ρ'.le b hb⟩, ρ'.le d hd⟩ +
        c.1 (ρ.idx a) (ρ.idx b) (ρ'.idx d) ⟨x, ⟨ρ.le a ha, ρ.le b hb⟩, ρ'.le d hd⟩) +
      (c.1 (ρ.idx a) (ρ.idx b) (ρ.idx d) ⟨x, ⟨ρ.le a ha, ρ.le b hb⟩, ρ.le d hd⟩ +
        c.1 (ρ.idx a) (ρ.idx d) (ρ'.idx d) ⟨x, ⟨ρ.le a ha, ρ.le d hd⟩, ρ'.le d hd⟩) =
      (c.1 (ρ'.idx a) (ρ'.idx b) (ρ'.idx d) ⟨x, ⟨ρ'.le a ha, ρ'.le b hb⟩, ρ'.le d hd⟩ +
        c.1 (ρ.idx a) (ρ'.idx a) (ρ'.idx d) ⟨x, ⟨ρ.le a ha, ρ'.le a ha⟩, ρ'.le d hd⟩) +
      (c.1 (ρ.idx a) (ρ.idx b) (ρ'.idx b) ⟨x, ⟨ρ.le a ha, ρ.le b hb⟩, ρ'.le b hb⟩ +
        c.1 (ρ.idx a) (ρ'.idx b) (ρ'.idx d) ⟨x, ⟨ρ.le a ha, ρ'.le b hb⟩, ρ'.le d hd⟩) +
      (c.1 (ρ.idx b) (ρ.idx d) (ρ'.idx d) ⟨x, ⟨ρ.le b hb, ρ.le d hd⟩, ρ'.le d hd⟩ +
        c.1 (ρ.idx a) (ρ.idx b) (ρ'.idx d) ⟨x, ⟨ρ.le a ha, ρ.le b hb⟩, ρ'.le d hd⟩) := by
    rw [s1, ← s2, s3]
  have hzero := sub_eq_zero.mpr hcomb
  calc (c.1 (ρ.idx a) (ρ'.idx a) (ρ'.idx b) ⟨x, ⟨ρ.le a ha, ρ'.le a ha⟩, ρ'.le b hb⟩ -
          c.1 (ρ.idx a) (ρ.idx b) (ρ'.idx b) ⟨x, ⟨ρ.le a ha, ρ.le b hb⟩, ρ'.le b hb⟩) +
        (c.1 (ρ.idx b) (ρ'.idx b) (ρ'.idx d) ⟨x, ⟨ρ.le b hb, ρ'.le b hb⟩, ρ'.le d hd⟩ -
          c.1 (ρ.idx b) (ρ.idx d) (ρ'.idx d) ⟨x, ⟨ρ.le b hb, ρ.le d hd⟩, ρ'.le d hd⟩) -
        (c.1 (ρ.idx a) (ρ'.idx a) (ρ'.idx d) ⟨x, ⟨ρ.le a ha, ρ'.le a ha⟩, ρ'.le d hd⟩ -
          c.1 (ρ.idx a) (ρ.idx d) (ρ'.idx d) ⟨x, ⟨ρ.le a ha, ρ.le d hd⟩, ρ'.le d hd⟩)
      = ((c.1 (ρ.idx a) (ρ'.idx a) (ρ'.idx b) ⟨x, ⟨ρ.le a ha, ρ'.le a ha⟩, ρ'.le b hb⟩ +
            c.1 (ρ.idx a) (ρ'.idx b) (ρ'.idx d) ⟨x, ⟨ρ.le a ha, ρ'.le b hb⟩, ρ'.le d hd⟩) +
          (c.1 (ρ.idx b) (ρ'.idx b) (ρ'.idx d) ⟨x, ⟨ρ.le b hb, ρ'.le b hb⟩, ρ'.le d hd⟩ +
            c.1 (ρ.idx a) (ρ.idx b) (ρ'.idx d) ⟨x, ⟨ρ.le a ha, ρ.le b hb⟩, ρ'.le d hd⟩) +
          (c.1 (ρ.idx a) (ρ.idx b) (ρ.idx d) ⟨x, ⟨ρ.le a ha, ρ.le b hb⟩, ρ.le d hd⟩ +
            c.1 (ρ.idx a) (ρ.idx d) (ρ'.idx d) ⟨x, ⟨ρ.le a ha, ρ.le d hd⟩, ρ'.le d hd⟩) -
         ((c.1 (ρ'.idx a) (ρ'.idx b) (ρ'.idx d) ⟨x, ⟨ρ'.le a ha, ρ'.le b hb⟩, ρ'.le d hd⟩ +
            c.1 (ρ.idx a) (ρ'.idx a) (ρ'.idx d) ⟨x, ⟨ρ.le a ha, ρ'.le a ha⟩, ρ'.le d hd⟩) +
          (c.1 (ρ.idx a) (ρ.idx b) (ρ'.idx b) ⟨x, ⟨ρ.le a ha, ρ.le b hb⟩, ρ'.le b hb⟩ +
            c.1 (ρ.idx a) (ρ'.idx b) (ρ'.idx d) ⟨x, ⟨ρ.le a ha, ρ'.le b hb⟩, ρ'.le d hd⟩) +
          (c.1 (ρ.idx b) (ρ.idx d) (ρ'.idx d) ⟨x, ⟨ρ.le b hb, ρ.le d hd⟩, ρ'.le d hd⟩ +
            c.1 (ρ.idx a) (ρ.idx b) (ρ'.idx d) ⟨x, ⟨ρ.le a ha, ρ.le b hb⟩, ρ'.le d hd⟩))) +
        (c.1 (ρ'.idx a) (ρ'.idx b) (ρ'.idx d) ⟨x, ⟨ρ'.le a ha, ρ'.le b hb⟩, ρ'.le d hd⟩ -
          c.1 (ρ.idx a) (ρ.idx b) (ρ.idx d) ⟨x, ⟨ρ.le a ha, ρ.le b hb⟩, ρ.le d hd⟩) := by
          abel
    _ = c.1 (ρ'.idx a) (ρ'.idx b) (ρ'.idx d) ⟨x, ⟨ρ'.le a ha, ρ'.le b hb⟩, ρ'.le d hd⟩ -
          c.1 (ρ.idx a) (ρ.idx b) (ρ.idx d) ⟨x, ⟨ρ.le a ha, ρ.le b hb⟩, ρ.le d hd⟩ := by
          rw [hzero, zero_add]

/-- **Independence of Refinement Map (`refinementPullback_indep_of_map`, Bean `qou-bvxd` 4b):**
Any two refinement maps `ρ, ρ' : CoverRefinement V U` induce the **exact same** abelian group
homomorphism `Ȟ²(U; A) →+ Ȟ²(V; A)`. -/
theorem refinementPullback_indep_of_map {I : Type w} {J : Type w'}
    {V : J → Opens X} {U : I → Opens X} {A : Type v} [AddCommGroup A]
    (ρ ρ' : CoverRefinement V U) :
    cechH2Pull (A := A) ρ = cechH2Pull (A := A) ρ' := by
  apply AddMonoidHom.ext
  intro q
  refine Quotient.inductionOn q fun c => ?_
  change cechH2Pull ρ (cechH2Mk U A c) = cechH2Pull ρ' (cechH2Mk U A c)
  rw [cechH2Pull_mk, cechH2Pull_mk]
  symm
  rw [← sub_eq_zero, ← map_sub, cechH2Mk_eq_zero_iff]
  exact ⟨prismHomotopy ρ ρ' c, cechD1_prismHomotopy ρ ρ' c⟩

/-! ### Directed Preorder of Open Covers, `cechH2Functor`, and Filtered Colimit `CechH2Colim` -/

/-- Small directed preorder of open covers of `X` (`S : Set (Opens X)` covering `X`), ordered by
refinement (`𝒰 ≤ 𝒱` iff every open of `𝒱` is contained in some open of `𝒰`). -/
structure OpenCoverPreorder (X : Type u) [TopologicalSpace X] : Type u where
  /-- Underlying set of opens in the cover. -/
  sets : Set (Opens X)
  /-- Covering condition: every `x : X` belongs to some `U ∈ sets`. -/
  covers : ∀ x : X, ∃ U ∈ sets, x ∈ U

namespace OpenCoverPreorder

/-- Canonical open family `↑𝒰.sets → Opens X` associated to `𝒰 : OpenCoverPreorder X`. -/
def idxFn (𝒰 : OpenCoverPreorder X) : 𝒰.sets → Opens X := Subtype.val

instance instPreorder : Preorder (OpenCoverPreorder X) where
  le 𝒰 𝒱 := ∀ V ∈ 𝒱.sets, ∃ U ∈ 𝒰.sets, V ≤ U
  le_refl 𝒰 V hV := ⟨V, hV, le_rfl⟩
  le_trans 𝒰 𝒱 𝒲 h₁ h₂ W hW := by
    obtain ⟨V, hV, hWV⟩ := h₂ W hW
    obtain ⟨U, hU, hVU⟩ := h₁ V hV
    exact ⟨U, hU, hWV.trans hVU⟩

/-- Chosen `CoverRefinement` witnessing `h : 𝒰 ≤ 𝒱`. -/
noncomputable def chosenRefinement {𝒰 𝒱 : OpenCoverPreorder X} (h : 𝒰 ≤ 𝒱) :
    CoverRefinement 𝒱.idxFn 𝒰.idxFn where
  idx v := ⟨Classical.choose (h v.1 v.2), (Classical.choose_spec (h v.1 v.2)).1⟩
  le v := (Classical.choose_spec (h v.1 v.2)).2

/-- Trivial coarse cover `{⊤}` of `X`. -/
def topCover (X : Type u) [TopologicalSpace X] : OpenCoverPreorder X where
  sets := {⊤}
  covers _ := ⟨⊤, Set.mem_singleton _, trivial⟩

/-- Common pairwise-intersection cover `𝒰.inter 𝒱 = { U ⊓ V | U ∈ 𝒰, V ∈ 𝒱 }`. -/
def inter (𝒰 𝒱 : OpenCoverPreorder X) : OpenCoverPreorder X where
  sets := { W : Opens X | ∃ U ∈ 𝒰.sets, ∃ V ∈ 𝒱.sets, W = U ⊓ V }
  covers x := by
    obtain ⟨U, hU, hxU⟩ := 𝒰.covers x
    obtain ⟨V, hV, hxV⟩ := 𝒱.covers x
    exact ⟨U ⊓ V, ⟨U, hU, V, hV, rfl⟩, ⟨hxU, hxV⟩⟩

theorem le_inter_left (𝒰 𝒱 : OpenCoverPreorder X) : 𝒰 ≤ 𝒰.inter 𝒱 := by
  rintro W ⟨U, hU, _, _, rfl⟩
  exact ⟨U, hU, inf_le_left⟩

theorem le_inter_right (𝒰 𝒱 : OpenCoverPreorder X) : 𝒱 ≤ 𝒰.inter 𝒱 := by
  rintro W ⟨_, _, V, hV, rfl⟩
  exact ⟨V, hV, inf_le_right⟩

/-- `OpenCoverPreorder X` is directed under refinement (`IsDirected`). -/
instance instIsDirected : IsDirected (OpenCoverPreorder X) (· ≤ ·) where
  directed 𝒰 𝒱 := ⟨𝒰.inter 𝒱, le_inter_left 𝒰 𝒱, le_inter_right 𝒰 𝒱⟩

/-- Canonical `OpenCoverPreorder X` image `Set.range U` of any indexed open cover `(I, U, hU)`. -/
def ofIndexed {I : Type w} (U : I → Opens X) (hU : ∀ x : X, ∃ i : I, x ∈ U i) :
    OpenCoverPreorder X where
  sets := Set.range U
  covers x := by
    obtain ⟨i, hi⟩ := hU x
    exact ⟨U i, ⟨i, rfl⟩, hi⟩

/-- Canonical refinement from `ofIndexed U hU` back to `U`. -/
noncomputable def ofIndexedRefinement {I : Type w} (U : I → Opens X)
    (hU : ∀ x : X, ∃ i : I, x ∈ U i) :
    CoverRefinement (ofIndexed U hU).idxFn U where
  idx v := Classical.choose v.2
  le v := le_of_eq (Classical.choose_spec v.2).symm

/-- Canonical refinement from `U` to `ofIndexed U hU`. -/
def toOfIndexedRefinement {I : Type w} (U : I → Opens X)
    (hU : ∀ x : X, ∃ i : I, x ∈ U i) :
    CoverRefinement U (ofIndexed U hU).idxFn where
  idx i := ⟨U i, ⟨i, rfl⟩⟩
  le _ := le_rfl

end OpenCoverPreorder

/-- Transition homomorphism `Ȟ²(𝒰; A) →+ Ȟ²(𝒱; A)` for `h : 𝒰 ≤ 𝒱`, independent of the chosen
refinement map by `refinementPullback_indep_of_map`. -/
noncomputable def cechH2Transition {A : Type v} [AddCommGroup A]
    {𝒰 𝒱 : OpenCoverPreorder X} (h : 𝒰 ≤ 𝒱) :
    CechH2 𝒰.idxFn A →+ CechH2 𝒱.idxFn A :=
  cechH2Pull (OpenCoverPreorder.chosenRefinement h)

@[simp] theorem cechH2Transition_refl {A : Type v} [AddCommGroup A] (𝒰 : OpenCoverPreorder X) :
    cechH2Transition (A := A) (le_refl 𝒰) = AddMonoidHom.id (CechH2 𝒰.idxFn A) := by
  rw [cechH2Transition,
    refinementPullback_indep_of_map (OpenCoverPreorder.chosenRefinement (le_refl 𝒰))
      (CoverRefinement.id 𝒰.idxFn),
    cechH2Pull_id]

theorem cechH2Transition_trans {A : Type v} [AddCommGroup A]
    {𝒰 𝒱 𝒲 : OpenCoverPreorder X} (h₁ : 𝒰 ≤ 𝒱) (h₂ : 𝒱 ≤ 𝒲) :
    cechH2Transition (A := A) (h₁.trans h₂) =
      (cechH2Transition h₂).comp (cechH2Transition h₁) := by
  rw [cechH2Transition, cechH2Transition, cechH2Transition, ← cechH2Pull_comp,
    refinementPullback_indep_of_map]

theorem cechH2Transition_apply_trans {A : Type v} [AddCommGroup A]
    {𝒰 𝒱 𝒲 : OpenCoverPreorder X} (h₁ : 𝒰 ≤ 𝒱) (h₂ : 𝒱 ≤ 𝒲) (x : CechH2 𝒰.idxFn A) :
    cechH2Transition h₂ (cechH2Transition h₁ x) = cechH2Transition (h₁.trans h₂) x := by
  rw [cechH2Transition_trans h₁ h₂, AddMonoidHom.comp_apply]

/-- **Čech $\check{H}^2$ Functor (`cechH2Functor`, Bean `qou-bvxd` 4b):**
Functor from the directed preorder category `OpenCoverPreorder X` to `AddCommGrpCat`. -/
noncomputable def cechH2Functor (X : Type u) [TopologicalSpace X] (A : Type v) [AddCommGroup A] :
    OpenCoverPreorder X ⥤ AddCommGrpCat.{max u v} where
  obj 𝒰 := AddCommGrpCat.of (CechH2 𝒰.idxFn A)
  map {𝒰 𝒱} f := AddCommGrpCat.ofHom (cechH2Transition (leOfHom f))
  map_id 𝒰 := by
    rw [show leOfHom (𝟙 𝒰) = le_refl 𝒰 from rfl, cechH2Transition_refl]
    rfl
  map_comp {𝒰 𝒱 𝒲} f g := by
    rw [show leOfHom (f ≫ g) = (leOfHom f).trans (leOfHom g) from rfl, cechH2Transition_trans]
    rfl

/-! ### Explicit Filtered Colimit Abelian Group `CechH2Colim X A` -/

/-- Raw elements of the filtered colimit: pairs `⟨𝒰, x⟩` with `x ∈ Ȟ²(𝒰; A)`. -/
abbrev CechH2ColimRaw (X : Type u) [TopologicalSpace X] (A : Type v) [AddCommGroup A] :=
  Σ 𝒰 : OpenCoverPreorder X, CechH2 𝒰.idxFn A

/-- Filtered colimit equivalence relation on `CechH2ColimRaw X A`. -/
def CechH2ColimRel {A : Type v} [AddCommGroup A] (p q : CechH2ColimRaw X A) : Prop :=
  ∃ (𝒲 : OpenCoverPreorder X) (hp : p.1 ≤ 𝒲) (hq : q.1 ≤ 𝒲),
    cechH2Transition hp p.2 = cechH2Transition hq q.2

theorem cechH2ColimRel_equivalence (X : Type u) [TopologicalSpace X] (A : Type v)
    [AddCommGroup A] : Equivalence (CechH2ColimRel (X := X) (A := A)) where
  refl p := ⟨p.1, le_rfl, le_rfl, rfl⟩
  symm := fun ⟨𝒲, hp, hq, heq⟩ => ⟨𝒲, hq, hp, heq.symm⟩
  trans := by
    rintro p q r ⟨𝒲₁, hp₁, hq₁, heq₁⟩ ⟨𝒲₂, hq₂, hr₂, heq₂⟩
    let 𝒲 := 𝒲₁.inter 𝒲₂
    have hL : 𝒲₁ ≤ 𝒲 := OpenCoverPreorder.le_inter_left 𝒲₁ 𝒲₂
    have hR : 𝒲₂ ≤ 𝒲 := OpenCoverPreorder.le_inter_right 𝒲₁ 𝒲₂
    refine ⟨𝒲, hp₁.trans hL, hr₂.trans hR, ?_⟩
    calc cechH2Transition (hp₁.trans hL) p.2
        = cechH2Transition hL (cechH2Transition hp₁ p.2) :=
            (cechH2Transition_apply_trans hp₁ hL p.2).symm
      _ = cechH2Transition hL (cechH2Transition hq₁ q.2) := by rw [heq₁]
      _ = cechH2Transition (hq₁.trans hL) q.2 := cechH2Transition_apply_trans hq₁ hL q.2
      _ = cechH2Transition (hq₂.trans hR) q.2 := rfl
      _ = cechH2Transition hR (cechH2Transition hq₂ q.2) :=
            (cechH2Transition_apply_trans hq₂ hR q.2).symm
      _ = cechH2Transition hR (cechH2Transition hr₂ r.2) := by rw [heq₂]
      _ = cechH2Transition (hr₂.trans hR) r.2 := cechH2Transition_apply_trans hr₂ hR r.2

/-- Setoid on `CechH2ColimRaw X A` defining the filtered colimit `Ȟ²(X; A)`. -/
def cechH2ColimSetoid (X : Type u) [TopologicalSpace X] (A : Type v) [AddCommGroup A] :
    Setoid (CechH2ColimRaw X A) where
  r := CechH2ColimRel
  iseqv := cechH2ColimRel_equivalence X A

/-- **Cover-independent Čech cohomology group `CechH2Colim X A = colim_𝒰 Ȟ²(𝒰; A)`
(Bean `qou-bvxd` 4b).** -/
def CechH2Colim (X : Type u) [TopologicalSpace X] (A : Type v) [AddCommGroup A] :
    Type (max u v) :=
  Quotient (cechH2ColimSetoid X A)

namespace CechH2Colim

variable {A : Type v} [AddCommGroup A]

/-- Raw addition on `CechH2ColimRaw X A` via the canonical intersection cover `p.1.inter q.1`. -/
noncomputable def rawAdd (p q : CechH2ColimRaw X A) : CechH2ColimRaw X A :=
  ⟨p.1.inter q.1,
    cechH2Transition (OpenCoverPreorder.le_inter_left p.1 q.1) p.2 +
      cechH2Transition (OpenCoverPreorder.le_inter_right p.1 q.1) q.2⟩

theorem rawAdd_rel {p p' q q' : CechH2ColimRaw X A}
    (hp : CechH2ColimRel p p') (hq : CechH2ColimRel q q') :
    CechH2ColimRel (rawAdd p q) (rawAdd p' q') := by
  obtain ⟨𝒲₁, hp₁, hp₁', heqp⟩ := hp
  obtain ⟨𝒲₂, hq₂, hq₂', heqq⟩ := hq
  let 𝒵 := ((p.1.inter q.1).inter (p'.1.inter q'.1)).inter (𝒲₁.inter 𝒲₂)
  have hL1 : p.1.inter q.1 ≤ 𝒵 :=
    (OpenCoverPreorder.le_inter_left _ _).trans (OpenCoverPreorder.le_inter_left _ _)
  have hL2 : p'.1.inter q'.1 ≤ 𝒵 :=
    (OpenCoverPreorder.le_inter_right _ _).trans (OpenCoverPreorder.le_inter_left _ _)
  have hW1 : 𝒲₁ ≤ 𝒵 :=
    (OpenCoverPreorder.le_inter_left _ _).trans (OpenCoverPreorder.le_inter_right _ _)
  have hW2 : 𝒲₂ ≤ 𝒵 :=
    (OpenCoverPreorder.le_inter_right _ _).trans (OpenCoverPreorder.le_inter_right _ _)
  refine ⟨𝒵, hL1, hL2, ?_⟩
  dsimp only [rawAdd]
  rw [map_add, map_add]
  have e1 : cechH2Transition hL1 (cechH2Transition (OpenCoverPreorder.le_inter_left p.1 q.1) p.2) =
      cechH2Transition hL2 (cechH2Transition (OpenCoverPreorder.le_inter_left p'.1 q'.1) p'.2) := by
    calc cechH2Transition hL1 (cechH2Transition (OpenCoverPreorder.le_inter_left p.1 q.1) p.2)
        = cechH2Transition ((OpenCoverPreorder.le_inter_left p.1 q.1).trans hL1) p.2 :=
            cechH2Transition_apply_trans _ hL1 p.2
      _ = cechH2Transition (hp₁.trans hW1) p.2 := rfl
      _ = cechH2Transition hW1 (cechH2Transition hp₁ p.2) :=
            (cechH2Transition_apply_trans hp₁ hW1 p.2).symm
      _ = cechH2Transition hW1 (cechH2Transition hp₁' p'.2) := by rw [heqp]
      _ = cechH2Transition (hp₁'.trans hW1) p'.2 := cechH2Transition_apply_trans hp₁' hW1 p'.2
      _ = cechH2Transition ((OpenCoverPreorder.le_inter_left p'.1 q'.1).trans hL2) p'.2 := rfl
      _ = cechH2Transition hL2
            (cechH2Transition (OpenCoverPreorder.le_inter_left p'.1 q'.1) p'.2) :=
            (cechH2Transition_apply_trans _ hL2 p'.2).symm
  have e2 : cechH2Transition hL1 (cechH2Transition (OpenCoverPreorder.le_inter_right p.1 q.1) q.2) =
      cechH2Transition hL2
        (cechH2Transition (OpenCoverPreorder.le_inter_right p'.1 q'.1) q'.2) := by
    calc cechH2Transition hL1 (cechH2Transition (OpenCoverPreorder.le_inter_right p.1 q.1) q.2)
        = cechH2Transition ((OpenCoverPreorder.le_inter_right p.1 q.1).trans hL1) q.2 :=
            cechH2Transition_apply_trans _ hL1 q.2
      _ = cechH2Transition (hq₂.trans hW2) q.2 := rfl
      _ = cechH2Transition hW2 (cechH2Transition hq₂ q.2) :=
            (cechH2Transition_apply_trans hq₂ hW2 q.2).symm
      _ = cechH2Transition hW2 (cechH2Transition hq₂' q'.2) := by rw [heqq]
      _ = cechH2Transition (hq₂'.trans hW2) q'.2 := cechH2Transition_apply_trans hq₂' hW2 q'.2
      _ = cechH2Transition ((OpenCoverPreorder.le_inter_right p'.1 q'.1).trans hL2) q'.2 := rfl
      _ = cechH2Transition hL2
            (cechH2Transition (OpenCoverPreorder.le_inter_right p'.1 q'.1) q'.2) :=
            (cechH2Transition_apply_trans _ hL2 q'.2).symm
  exact congrArg₂ (· + ·) e1 e2

instance instZero : Zero (CechH2Colim X A) where
  zero := Quotient.mk (cechH2ColimSetoid X A) ⟨OpenCoverPreorder.topCover X, 0⟩

noncomputable instance instAdd : Add (CechH2Colim X A) where
  add := Quotient.lift₂
    (fun p q => Quotient.mk (cechH2ColimSetoid X A) (rawAdd p q))
    (fun _ _ _ _ hp hq => Quotient.sound (rawAdd_rel hp hq))

instance instNeg : Neg (CechH2Colim X A) where
  neg := Quotient.lift
    (fun p => Quotient.mk (cechH2ColimSetoid X A) ⟨p.1, -p.2⟩)
    (fun _ _ ⟨𝒲, hp, hq, heq⟩ => Quotient.sound ⟨𝒲, hp, hq, by rw [map_neg, map_neg, heq]⟩)

noncomputable instance instSub : Sub (CechH2Colim X A) where
  sub x y := x + -y

/-- **Abelian group structure on the cover-refinement colimit `CechH2Colim X A`.** -/
noncomputable instance instAddCommGroup : AddCommGroup (CechH2Colim X A) where
  add_assoc a b c := by
    refine Quotient.inductionOn₃ a b c fun p q r => Quotient.sound ?_
    let 𝒵 := ((p.1.inter q.1).inter r.1).inter (p.1.inter (q.1.inter r.1))
    have hL : (p.1.inter q.1).inter r.1 ≤ 𝒵 := OpenCoverPreorder.le_inter_left _ _
    have hR : p.1.inter (q.1.inter r.1) ≤ 𝒵 := OpenCoverPreorder.le_inter_right _ _
    refine ⟨𝒵, hL, hR, ?_⟩
    change cechH2Transition hL
        (cechH2Transition (OpenCoverPreorder.le_inter_left (p.1.inter q.1) r.1)
            (cechH2Transition (OpenCoverPreorder.le_inter_left p.1 q.1) p.2 +
              cechH2Transition (OpenCoverPreorder.le_inter_right p.1 q.1) q.2) +
          cechH2Transition (OpenCoverPreorder.le_inter_right (p.1.inter q.1) r.1) r.2) =
      cechH2Transition hR
        (cechH2Transition (OpenCoverPreorder.le_inter_left p.1 (q.1.inter r.1)) p.2 +
          cechH2Transition (OpenCoverPreorder.le_inter_right p.1 (q.1.inter r.1))
            (cechH2Transition (OpenCoverPreorder.le_inter_left q.1 r.1) q.2 +
              cechH2Transition (OpenCoverPreorder.le_inter_right q.1 r.1) r.2))
    simp only [map_add, cechH2Transition_apply_trans]
    exact add_assoc _ _ _
  zero_add a := by
    refine Quotient.inductionOn a fun p => Quotient.sound ?_
    refine ⟨(OpenCoverPreorder.topCover X).inter p.1, le_rfl,
      OpenCoverPreorder.le_inter_right _ _, ?_⟩
    dsimp only [rawAdd]
    rw [map_zero, zero_add, cechH2Transition_refl]
    rfl
  add_zero a := by
    refine Quotient.inductionOn a fun p => Quotient.sound ?_
    refine ⟨p.1.inter (OpenCoverPreorder.topCover X), le_rfl,
      OpenCoverPreorder.le_inter_left _ _, ?_⟩
    dsimp only [rawAdd]
    rw [map_zero, add_zero, cechH2Transition_refl]
    rfl
  neg_add_cancel a := by
    refine Quotient.inductionOn a fun p => Quotient.sound ?_
    let 𝒵 := (p.1.inter p.1).inter (OpenCoverPreorder.topCover X)
    have hL : p.1.inter p.1 ≤ 𝒵 := OpenCoverPreorder.le_inter_left _ _
    have hR : OpenCoverPreorder.topCover X ≤ 𝒵 := OpenCoverPreorder.le_inter_right _ _
    refine ⟨𝒵, hL, hR, ?_⟩
    change cechH2Transition hL
        (cechH2Transition (OpenCoverPreorder.le_inter_left p.1 p.1) (-p.2) +
          cechH2Transition (OpenCoverPreorder.le_inter_right p.1 p.1) p.2) =
      cechH2Transition hR 0
    rw [map_zero, map_add, map_neg, map_neg,
      cechH2Transition_apply_trans (OpenCoverPreorder.le_inter_left p.1 p.1) hL p.2]
    exact neg_add_cancel _
  add_comm a b := by
    refine Quotient.inductionOn₂ a b fun p q => Quotient.sound ?_
    let 𝒵 := (p.1.inter q.1).inter (q.1.inter p.1)
    refine ⟨𝒵, OpenCoverPreorder.le_inter_left _ _, OpenCoverPreorder.le_inter_right _ _, ?_⟩
    change cechH2Transition (OpenCoverPreorder.le_inter_left (p.1.inter q.1) (q.1.inter p.1))
        (cechH2Transition (OpenCoverPreorder.le_inter_left p.1 q.1) p.2 +
          cechH2Transition (OpenCoverPreorder.le_inter_right p.1 q.1) q.2) =
      cechH2Transition (OpenCoverPreorder.le_inter_right (p.1.inter q.1) (q.1.inter p.1))
        (cechH2Transition (OpenCoverPreorder.le_inter_left q.1 p.1) q.2 +
          cechH2Transition (OpenCoverPreorder.le_inter_right q.1 p.1) p.2)
    simp only [map_add, cechH2Transition_apply_trans]
    exact add_comm _ _
  sub_eq_add_neg _ _ := rfl
  nsmul := nsmulRec
  zsmul := zsmulRec

/-- Canonical cocone homomorphism `Ȟ²(𝒰; A) →+ CechH2Colim X A` for `𝒰 : OpenCoverPreorder X`. -/
def ofCover (𝒰 : OpenCoverPreorder X) : CechH2 𝒰.idxFn A →+ CechH2Colim X A where
  toFun x := Quotient.mk (cechH2ColimSetoid X A) ⟨𝒰, x⟩
  map_zero' := Quotient.sound
    ⟨𝒰.inter (OpenCoverPreorder.topCover X), OpenCoverPreorder.le_inter_left _ _,
      OpenCoverPreorder.le_inter_right _ _, by rw [map_zero, map_zero]⟩
  map_add' x y := Quotient.sound
    ⟨𝒰.inter 𝒰, OpenCoverPreorder.le_inter_left 𝒰 𝒰, le_rfl, by
      dsimp only [rawAdd]
      rw [cechH2Transition_refl]
      exact map_add _ x y⟩

theorem ofCover_transition {𝒰 𝒱 : OpenCoverPreorder X} (h : 𝒰 ≤ 𝒱) :
    (ofCover 𝒱).comp (cechH2Transition (A := A) h) = ofCover 𝒰 := by
  apply AddMonoidHom.ext
  intro x
  exact Quotient.sound ⟨𝒱, le_rfl, h, by rw [cechH2Transition_refl]; rfl⟩

/-- Universal property of `CechH2Colim X A`: a compatible family of `AddMonoidHom`s out of
`Ȟ²(𝒰; A)` descends to a single `AddMonoidHom` on `CechH2Colim X A`. -/
def desc {M : Type*} [AddCommGroup M]
    (φ : ∀ 𝒰 : OpenCoverPreorder X, CechH2 𝒰.idxFn A →+ M)
    (hφ : ∀ ⦃𝒰 𝒱 : OpenCoverPreorder X⦄ (h : 𝒰 ≤ 𝒱), (φ 𝒱).comp (cechH2Transition h) = φ 𝒰) :
    CechH2Colim X A →+ M where
  toFun := Quotient.lift (fun p => φ p.1 p.2) (by
    rintro p q ⟨𝒲, hp, hq, heq⟩
    rw [← hφ hp, ← hφ hq, AddMonoidHom.comp_apply, AddMonoidHom.comp_apply, heq])
  map_zero' := map_zero (φ (OpenCoverPreorder.topCover X))
  map_add' a b := by
    refine Quotient.inductionOn₂ a b fun p q => ?_
    change φ (p.1.inter q.1)
        (cechH2Transition (OpenCoverPreorder.le_inter_left p.1 q.1) p.2 +
          cechH2Transition (OpenCoverPreorder.le_inter_right p.1 q.1) q.2) =
      φ p.1 p.2 + φ q.1 q.2
    rw [map_add, ← AddMonoidHom.comp_apply, hφ, ← AddMonoidHom.comp_apply, hφ]

@[simp] theorem desc_comp_ofCover {M : Type*} [AddCommGroup M]
    (φ : ∀ 𝒰 : OpenCoverPreorder X, CechH2 𝒰.idxFn A →+ M)
    (hφ : ∀ ⦃𝒰 𝒱 : OpenCoverPreorder X⦄ (h : 𝒰 ≤ 𝒱), (φ 𝒱).comp (cechH2Transition h) = φ 𝒰)
    (𝒰 : OpenCoverPreorder X) :
    (desc φ hφ).comp (ofCover 𝒰) = φ 𝒰 := by
  apply AddMonoidHom.ext
  intro _
  rfl

theorem hom_ext {M : Type*} [AddCommGroup M] {f g : CechH2Colim X A →+ M}
    (h : ∀ 𝒰 : OpenCoverPreorder X, f.comp (ofCover 𝒰) = g.comp (ofCover 𝒰)) :
    f = g := by
  apply AddMonoidHom.ext
  intro a
  refine Quotient.inductionOn a fun p => ?_
  exact DFunLike.congr_fun (h p.1) p.2

/-- Canonical cocone homomorphism `toCechH2Colim U hU : Ȟ²(U; A) →+ CechH2Colim X A` for any
indexed open cover `U : I → Opens X`. -/
noncomputable def toCechH2Colim {I : Type w} (U : I → Opens X) (hU : ∀ x : X, ∃ i : I, x ∈ U i) :
    CechH2 U A →+ CechH2Colim X A :=
  (ofCover (OpenCoverPreorder.ofIndexed U hU)).comp
    (cechH2Pull (OpenCoverPreorder.ofIndexedRefinement U hU))

theorem toCechH2Colim_pull {I : Type w} {J : Type w'} {U : I → Opens X} {V : J → Opens X}
    (hU : ∀ x : X, ∃ i : I, x ∈ U i) (hV : ∀ x : X, ∃ j : J, x ∈ V j)
    (ρ : CoverRefinement V U) :
    (toCechH2Colim (A := A) V hV).comp (cechH2Pull ρ) = toCechH2Colim U hU := by
  have hle : OpenCoverPreorder.ofIndexed U hU ≤ OpenCoverPreorder.ofIndexed V hV := by
    rintro W ⟨j, rfl⟩
    exact ⟨U (ρ.idx j), ⟨ρ.idx j, rfl⟩, ρ.le j⟩
  apply AddMonoidHom.ext
  intro x
  dsimp only [toCechH2Colim, AddMonoidHom.comp_apply]
  have hpull_eq :
      (cechH2Pull (A := A) (OpenCoverPreorder.ofIndexedRefinement V hV)).comp
          (cechH2Pull (A := A) ρ) =
        (cechH2Transition (A := A) hle).comp
          (cechH2Pull (A := A) (OpenCoverPreorder.ofIndexedRefinement U hU)) := by
    rw [cechH2Transition, ← cechH2Pull_comp, ← cechH2Pull_comp]
    exact refinementPullback_indep_of_map _ _
  calc ofCover (OpenCoverPreorder.ofIndexed V hV)
        (cechH2Pull (OpenCoverPreorder.ofIndexedRefinement V hV) (cechH2Pull ρ x))
      = ofCover (OpenCoverPreorder.ofIndexed V hV)
          (((cechH2Pull (OpenCoverPreorder.ofIndexedRefinement V hV)).comp (cechH2Pull ρ)) x) := rfl
    _ = ofCover (OpenCoverPreorder.ofIndexed V hV)
          (((cechH2Transition hle).comp
            (cechH2Pull (OpenCoverPreorder.ofIndexedRefinement U hU))) x) := by rw [hpull_eq]
    _ = ((ofCover (OpenCoverPreorder.ofIndexed V hV)).comp (cechH2Transition hle))
          (cechH2Pull (OpenCoverPreorder.ofIndexedRefinement U hU) x) := rfl
    _ = ofCover (OpenCoverPreorder.ofIndexed U hU)
          (cechH2Pull (OpenCoverPreorder.ofIndexedRefinement U hU) x) := by
          rw [ofCover_transition hle]

/-- **Filtered Vanishing Criterion (`toCechH2Colim_eq_zero_iff`):**
A class `x ∈ Ȟ²(U; A)` vanishes in the filtered colimit `CechH2Colim X A` if and only if it
becomes zero upon pullback to some open refinement of `U`. -/
theorem toCechH2Colim_eq_zero_iff {I : Type w} (U : I → Opens X)
    (hU : ∀ x : X, ∃ i : I, x ∈ U i) (x : CechH2 U A) :
    toCechH2Colim U hU x = 0 ↔
      ∃ (𝒲 : OpenCoverPreorder X) (ρ : CoverRefinement 𝒲.idxFn U),
        cechH2Pull ρ x = 0 := by
  constructor
  · intro h
    change Quotient.mk (cechH2ColimSetoid X A)
        ⟨OpenCoverPreorder.ofIndexed U hU,
          cechH2Pull (OpenCoverPreorder.ofIndexedRefinement U hU) x⟩ =
      Quotient.mk (cechH2ColimSetoid X A) ⟨OpenCoverPreorder.topCover X, 0⟩ at h
    obtain ⟨𝒲, h1, _, heq⟩ := Quotient.exact h
    rw [map_zero] at heq
    refine ⟨𝒲, (OpenCoverPreorder.chosenRefinement h1).comp
      (OpenCoverPreorder.ofIndexedRefinement U hU), ?_⟩
    rw [cechH2Pull_comp, AddMonoidHom.comp_apply]
    exact heq
  · rintro ⟨𝒲, ρ, hρ⟩
    have hWcov : ∀ z : X, ∃ j : 𝒲.sets, z ∈ 𝒲.idxFn j := fun z =>
      let ⟨V₀, hV₀, hz⟩ := 𝒲.covers z
      ⟨⟨V₀, hV₀⟩, hz⟩
    rw [← toCechH2Colim_pull hU hWcov ρ, AddMonoidHom.comp_apply, hρ, map_zero]

end CechH2Colim

end AdditiveCechH2

/-! ## §2. Principal $G$-Bundle Transition Cocycles, `CechH1 U G`, Glued Total Space, and `FiberBundleCore` -/

section PrincipalBundles

variable {X : Type u} [TopologicalSpace X] {I : Type w}

/-- **Principal $G$-bundle transition cocycle (`TransitionCocycle U G`, Bean `qou-bvxd` 4c):**
Continuous transition maps `g_{ij} : C(U_i ⊓ U_j, G)` satisfying the Čech cocycle identity
`g_{ij}(x) * g_{jk}(x) = g_{ik}(x)` on every triple overlap `U_i ∩ U_j ∩ U_k`. -/
@[ext]
structure TransitionCocycle (U : I → Opens X) (G : Type v) [TopologicalSpace G] [Group G] where
  /-- Pairwise transition maps `g_{ij} : C(U_i ⊓ U_j, G)`. -/
  g : ∀ i j : I, C((U i ⊓ U j : Opens X), G)
  /-- Cocycle law `g_{ij}(x) * g_{jk}(x) = g_{ik}(x)` on `U_i ∩ U_j ∩ U_k`. -/
  cocycle : ∀ (i j k : I) (x : X) (hi : x ∈ U i) (hj : x ∈ U j) (hk : x ∈ U k),
    g i j ⟨x, hi, hj⟩ * g j k ⟨x, hj, hk⟩ = g i k ⟨x, hi, hk⟩

namespace TransitionCocycle

section Group

variable {U : I → Opens X} {G : Type v} [TopologicalSpace G] [Group G]

/-- Derived normalization `g_{ii}(x) = 1` on `U_i`. -/
@[simp] theorem g_self (c : TransitionCocycle U G) (i : I) (x : X) (hi : x ∈ U i) :
    c.g i i ⟨x, hi, hi⟩ = 1 :=
  mul_eq_right.mp (c.cocycle i i i x hi hi hi)

/-- Derived skew-symmetry `g_{ji}(x) = (g_{ij}(x))⁻¹` on `U_i ∩ U_j`. -/
theorem g_symm (c : TransitionCocycle U G) (i j : I) (x : X) (hi : x ∈ U i) (hj : x ∈ U j) :
    c.g j i ⟨x, hj, hi⟩ = (c.g i j ⟨x, hi, hj⟩)⁻¹ := by
  apply mul_left_cancel (a := c.g i j ⟨x, hi, hj⟩)
  rw [c.cocycle i j i x hi hj hi, c.g_self i x hi, mul_inv_cancel]

/-- Trivial principal $G$-bundle transition cocycle `g_{ij} = 1`. -/
def trivial (U : I → Opens X) (G : Type v) [TopologicalSpace G] [Group G] :
    TransitionCocycle U G where
  g _ _ := ContinuousMap.const _ 1
  cocycle _ _ _ _ _ _ _ := mul_one 1

instance instOne : One (TransitionCocycle U G) where
  one := trivial U G

end Group

section CommGroup

variable {U : I → Opens X} {G : Type v} [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G]

instance instMul : Mul (TransitionCocycle U G) where
  mul c₁ c₂ :=
    { g := fun i j => c₁.g i j * c₂.g i j
      cocycle := fun i j k x hi hj hk => by
        change (c₁.g i j ⟨x, hi, hj⟩ * c₂.g i j ⟨x, hi, hj⟩) *
            (c₁.g j k ⟨x, hj, hk⟩ * c₂.g j k ⟨x, hj, hk⟩) =
          c₁.g i k ⟨x, hi, hk⟩ * c₂.g i k ⟨x, hi, hk⟩
        rw [← c₁.cocycle i j k x hi hj hk, ← c₂.cocycle i j k x hi hj hk]
        ac_rfl }

instance instInv : Inv (TransitionCocycle U G) where
  inv c :=
    { g := fun i j => (c.g i j)⁻¹
      cocycle := fun i j k x hi hj hk => by
        change (c.g i j ⟨x, hi, hj⟩)⁻¹ * (c.g j k ⟨x, hj, hk⟩)⁻¹ = (c.g i k ⟨x, hi, hk⟩)⁻¹
        rw [← mul_inv, c.cocycle i j k x hi hj hk] }

instance instCommGroup : CommGroup (TransitionCocycle U G) where
  mul_assoc a b c := by ext i j x; exact mul_assoc _ _ _
  one_mul a := by ext i j x; exact one_mul _
  mul_one a := by ext i j x; exact mul_one _
  inv_mul_cancel a := by ext i j x; exact inv_mul_cancel _
  mul_comm a b := by ext i j x; exact mul_comm _ _

end CommGroup

end TransitionCocycle

/-- **Gauge equivalence (`GaugeEquiv`)** of transition cocycles via local gauge transformations
`h_i : C(U_i, G)` with `g'_{ij}(x) = h_i(x) * g_{ij}(x) * (h_j(x))⁻¹`. -/
def GaugeEquiv {U : I → Opens X} {G : Type v} [TopologicalSpace G] [Group G]
    (c₁ c₂ : TransitionCocycle U G) : Prop :=
  ∃ h : ∀ i : I, C(U i, G),
    ∀ (i j : I) (x : X) (hi : x ∈ U i) (hj : x ∈ U j),
      c₂.g i j ⟨x, hi, hj⟩ = h i ⟨x, hi⟩ * c₁.g i j ⟨x, hi, hj⟩ * (h j ⟨x, hj⟩)⁻¹

theorem gaugeEquiv_equivalence (U : I → Opens X) (G : Type v)
    [TopologicalSpace G] [Group G] [IsTopologicalGroup G] :
    Equivalence (GaugeEquiv (U := U) (G := G)) where
  refl _ := ⟨fun _ => ContinuousMap.const _ 1, fun _ _ _ _ _ => by simp⟩
  symm := by
    rintro c₁ c₂ ⟨h, hh⟩
    refine ⟨fun i => (h i)⁻¹, fun i j x hi hj => ?_⟩
    change c₁.g i j ⟨x, hi, hj⟩ =
      (h i ⟨x, hi⟩)⁻¹ * c₂.g i j ⟨x, hi, hj⟩ * ((h j ⟨x, hj⟩)⁻¹)⁻¹
    rw [hh i j x hi hj]
    group
  trans := by
    rintro c₁ c₂ c₃ ⟨h, hh⟩ ⟨h', hh'⟩
    refine ⟨fun i => h' i * h i, fun i j x hi hj => ?_⟩
    change c₃.g i j ⟨x, hi, hj⟩ =
      (h' i ⟨x, hi⟩ * h i ⟨x, hi⟩) * c₁.g i j ⟨x, hi, hj⟩ * (h' j ⟨x, hj⟩ * h j ⟨x, hj⟩)⁻¹
    rw [hh' i j x hi hj, hh i j x hi hj]
    group

/-- Setoid of gauge equivalence on `TransitionCocycle U G`. -/
def gaugeSetoid (U : I → Opens X) (G : Type v)
    [TopologicalSpace G] [Group G] [IsTopologicalGroup G] :
    Setoid (TransitionCocycle U G) where
  r := GaugeEquiv
  iseqv := gaugeEquiv_equivalence U G

/-- **Čech 1-cohomology `CechH1 U G` (`Ȟ¹(U; G)`):** gauge equivalence classes of principal
$G$-bundle transition cocycles on `U`. -/
def CechH1 (U : I → Opens X) (G : Type v)
    [TopologicalSpace G] [Group G] [IsTopologicalGroup G] : Type (max u v w) :=
  Quotient (gaugeSetoid U G)

namespace CechH1

section Group

variable {U : I → Opens X} {G : Type v} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]

/-- Cohomology class `[c] ∈ CechH1 U G` of a transition cocycle. -/
def mk (c : TransitionCocycle U G) : CechH1 U G :=
  Quotient.mk (gaugeSetoid U G) c

instance instOne : One (CechH1 U G) where
  one := mk 1

theorem mk_eq_mk_iff (c₁ c₂ : TransitionCocycle U G) :
    mk c₁ = mk c₂ ↔ GaugeEquiv c₁ c₂ :=
  Quotient.eq (r := gaugeSetoid U G)

end Group

section CommGroup

variable {U : I → Opens X} {G : Type v} [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G]

instance instMul : Mul (CechH1 U G) where
  mul := Quotient.lift₂ (fun c₁ c₂ => mk (c₁ * c₂)) (by
    rintro a₁ a₂ b₁ b₂ ⟨h₁, hh₁⟩ ⟨h₂, hh₂⟩
    apply Quotient.sound
    refine ⟨fun i => h₁ i * h₂ i, fun i j x hi hj => ?_⟩
    change b₁.g i j ⟨x, hi, hj⟩ * b₂.g i j ⟨x, hi, hj⟩ =
      (h₁ i ⟨x, hi⟩ * h₂ i ⟨x, hi⟩) * (a₁.g i j ⟨x, hi, hj⟩ * a₂.g i j ⟨x, hi, hj⟩) *
        (h₁ j ⟨x, hj⟩ * h₂ j ⟨x, hj⟩)⁻¹
    rw [hh₁ i j x hi hj, hh₂ i j x hi hj, mul_inv]
    ac_rfl)

instance instInv : Inv (CechH1 U G) where
  inv := Quotient.lift (fun c => mk c⁻¹) (by
    rintro a b ⟨h, hh⟩
    apply Quotient.sound
    refine ⟨fun i => (h i)⁻¹, fun i j x hi hj => ?_⟩
    change (b.g i j ⟨x, hi, hj⟩)⁻¹ =
      (h i ⟨x, hi⟩)⁻¹ * (a.g i j ⟨x, hi, hj⟩)⁻¹ * ((h j ⟨x, hj⟩)⁻¹)⁻¹
    rw [hh i j x hi hj, mul_inv, mul_inv, inv_inv])

/-- **Abelian group structure `CommGroup (CechH1 U G)`** for commutative topological groups `G`. -/
instance instCommGroup : CommGroup (CechH1 U G) where
  mul_assoc a b c := Quotient.inductionOn₃ a b c fun x y z => congrArg mk (mul_assoc x y z)
  one_mul a := Quotient.inductionOn a fun x => congrArg mk (one_mul x)
  mul_one a := Quotient.inductionOn a fun x => congrArg mk (mul_one x)
  inv_mul_cancel a := Quotient.inductionOn a fun x => congrArg mk (inv_mul_cancel x)
  mul_comm a b := Quotient.inductionOn₂ a b fun x y => congrArg mk (mul_comm x y)

/-- Quotient group homomorphism `TransitionCocycle U G →* CechH1 U G`. -/
def mkMonoidHom : TransitionCocycle U G →* CechH1 U G where
  toFun := mk
  map_one' := rfl
  map_mul' _ _ := rfl

end CommGroup

end CechH1

/-! ### Exact Bijection with Mathlib's `PresheafOfGroups.OneCocycle` and `PresheafOfGroups.H1` -/

section PresheafComparison

/-- Presheaf of continuous `G`-valued maps `V ↦ C(V, G)` on `(Opens X)ᵒᵖ` (universe-polymorphic,
matching `CechChernClass.contPresheaf` definitionally when `u = v`). -/
def contGrpPresheaf (X : Type u) [TopologicalSpace X] (G : Type u)
    [TopologicalSpace G] [Group G] [IsTopologicalGroup G] :
    (Opens X)ᵒᵖ ⥤ GrpCat.{u} where
  obj V := GrpCat.of C(V.unop, G)
  map f := GrpCat.ofHom (ContinuousMap.compMonoidHom'
    ⟨Set.inclusion (leOfHom f.unop), continuous_inclusion _⟩)
  map_id _ := by ext; rfl
  map_comp _ _ := by ext; rfl

/-- Extensionality for `PresheafOfGroups.OneCocycle` via its underlying `OneCochain`. -/
theorem oneCocycle_ext {C : Type*} [Category C] {F : Cᵒᵖ ⥤ GrpCat} {J : Type*} {V : J → C}
    {γ₁ γ₂ : PresheafOfGroups.OneCocycle F V} (h : γ₁.toOneCochain = γ₂.toOneCochain) :
    γ₁ = γ₂ := by
  rcases γ₁ with ⟨tc₁, _⟩
  rcases γ₂ with ⟨tc₂, _⟩
  dsimp only at h
  subst h
  rfl

/-- **Exact Bijection `TransitionCocycle U G ≃ PresheafOfGroups.OneCocycle (contGrpPresheaf X G) U`
(Bean `qou-bvxd` 4c):**
Because `Opens X` has canonical meets `U i ⊓ U j`, a presheaf 1-cocycle is uniquely determined
by its overlap maps `g_{ij} : C(U_i ⊓ U_j, G)`. -/
def transitionCocycleEquivOneCocycle {I : Type u} (U : I → Opens X) (G : Type u)
    [TopologicalSpace G] [Group G] [IsTopologicalGroup G] :
    TransitionCocycle U G ≃ PresheafOfGroups.OneCocycle (contGrpPresheaf X G) U where
  toFun c :=
    { ev := fun i j _ a b =>
        (c.g i j).comp ⟨Set.inclusion (le_inf (leOfHom a) (leOfHom b)), continuous_inclusion _⟩
      ev_precomp := fun _ _ _ _ _ _ _ => ContinuousMap.ext fun _ => rfl
      ev_trans := fun i j k _ a b d =>
        ContinuousMap.ext fun x => c.cocycle i j k x.1 (a.le x.2) (b.le x.2) (d.le x.2) }
  invFun γ :=
    { g := fun i j => γ.ev i j (homOfLE inf_le_left) (homOfLE inf_le_right)
      cocycle := fun i j k x hi hj hk => by
        let T : Opens X := U i ⊓ U j ⊓ U k
        let pt : T := ⟨x, ⟨hi, hj⟩, hk⟩
        have h1 := γ.ev_precomp i j
          (homOfLE (inf_le_left : T ≤ U i ⊓ U j)) (homOfLE inf_le_left) (homOfLE inf_le_right)
        have h2 := γ.ev_precomp j k
          (homOfLE (le_inf (inf_le_left.trans inf_le_right) inf_le_right : T ≤ U j ⊓ U k))
          (homOfLE inf_le_left) (homOfLE inf_le_right)
        have h3 := γ.ev_precomp i k
          (homOfLE (le_inf (inf_le_left.trans inf_le_left) inf_le_right : T ≤ U i ⊓ U k))
          (homOfLE inf_le_left) (homOfLE inf_le_right)
        have htr := γ.ev_trans i j k
          (homOfLE ((inf_le_left : T ≤ U i ⊓ U j).trans inf_le_left))
          (homOfLE ((inf_le_left : T ≤ U i ⊓ U j).trans inf_le_right))
          (homOfLE (inf_le_right : T ≤ U k))
        have e1 := congrArg (fun F : C(T, G) => F pt) h1
        have e2 := congrArg (fun F : C(T, G) => F pt) h2
        have e3 := congrArg (fun F : C(T, G) => F pt) h3
        have etr := congrArg (fun F : C(T, G) => F pt) htr
        exact (congrArg₂ (· * ·) e1 e2).trans (etr.trans e3.symm) }
  left_inv c := by
    ext i j x
    rfl
  right_inv γ := by
    apply oneCocycle_ext
    ext i j T a b
    have hT : T ≤ U i ⊓ U j := le_inf (leOfHom a) (leOfHom b)
    exact γ.ev_precomp i j (homOfLE hT) (homOfLE inf_le_left) (homOfLE inf_le_right)

/-- **Exact Cohomology Bijection `CechH1 U G ≃ PresheafOfGroups.H1 (contGrpPresheaf X G) U`.** -/
def cechH1EquivNonabelianH1 {I : Type u} (U : I → Opens X) (G : Type u)
    [TopologicalSpace G] [Group G] [IsTopologicalGroup G] :
    CechH1 U G ≃ PresheafOfGroups.H1 (contGrpPresheaf X G) U where
  toFun := Quotient.lift
    (fun c => Quot.mk _ (transitionCocycleEquivOneCocycle U G c))
    (by
      rintro c₁ c₂ ⟨h, hh⟩
      apply Quot.sound
      refine ⟨h, fun i j T a b => ContinuousMap.ext fun x => ?_⟩
      change h i ⟨x.1, a.le x.2⟩ * c₁.g i j ⟨x.1, a.le x.2, b.le x.2⟩ =
        c₂.g i j ⟨x.1, a.le x.2, b.le x.2⟩ * h j ⟨x.1, b.le x.2⟩
      rw [hh i j x.1 (a.le x.2) (b.le x.2)]
      group)
  invFun := Quot.lift
    (fun γ => CechH1.mk ((transitionCocycleEquivOneCocycle U G).symm γ))
    (by
      rintro γ₁ γ₂ ⟨h, hh⟩
      rw [CechH1.mk_eq_mk_iff]
      let hMap : ∀ i : I, C(U i, G) := fun i => h i
      refine ⟨hMap, fun i j x hi hj => ?_⟩
      have e := congrArg (fun F : C((U i ⊓ U j : Opens X), G) => F ⟨x, hi, hj⟩)
        (hh i j (homOfLE inf_le_left) (homOfLE inf_le_right))
      change hMap i ⟨x, hi⟩ *
          ((transitionCocycleEquivOneCocycle U G).symm γ₁).g i j ⟨x, hi, hj⟩ =
        ((transitionCocycleEquivOneCocycle U G).symm γ₂).g i j ⟨x, hi, hj⟩ *
          hMap j ⟨x, hj⟩ at e
      exact eq_mul_inv_of_mul_eq e.symm)
  left_inv q := Quotient.inductionOn q fun c => by
    change CechH1.mk ((transitionCocycleEquivOneCocycle U G).symm
      (transitionCocycleEquivOneCocycle U G c)) = CechH1.mk c
    rw [Equiv.symm_apply_apply]
  right_inv := Quot.ind fun γ => by
    change Quot.mk _ (transitionCocycleEquivOneCocycle U G
      ((transitionCocycleEquivOneCocycle U G).symm γ)) = Quot.mk _ γ
    rw [Equiv.apply_symm_apply]

end PresheafComparison

/-! ### Explicit Gluing `(∐ i, U_i × G) / ~` and Mathlib `FiberBundleCore` Instantiation -/

section GluedBundle

variable {U : I → Opens X} {G : Type v} [TopologicalSpace G] [Group G]

/-- Disjoint union `∐ i, U_i × G` before gluing along transition cocycles. -/
abbrev RawBundleTotal (U : I → Opens X) (G : Type v) :=
  Σ i : I, U i × G

/-- Gluing relation on `∐ i, U_i × G`: `⟨i, (x, γ₁)⟩ ~ ⟨j, (y, γ₂)⟩` iff `x = y` and
`γ₂ = g_{ji}(x) * γ₁`. -/
def GluingRel (c : TransitionCocycle U G) (p q : RawBundleTotal U G) : Prop :=
  ∃ hxy : p.2.1.1 = q.2.1.1,
    q.2.2 = c.g q.1 p.1 ⟨p.2.1.1, hxy ▸ q.2.1.2, p.2.1.2⟩ * p.2.2

theorem gluingRel_equivalence (c : TransitionCocycle U G) :
    Equivalence (GluingRel c) where
  refl p := ⟨rfl, by rw [c.g_self p.1 p.2.1.1 p.2.1.2, one_mul]⟩
  symm := by
    rintro ⟨i, ⟨x, hi⟩, γ₁⟩ ⟨j, ⟨y, hj⟩, γ₂⟩ ⟨hxy, hγ⟩
    dsimp only at hxy hγ
    subst hxy
    refine ⟨rfl, ?_⟩
    dsimp only
    rw [hγ, ← mul_assoc, c.cocycle i j i x hi hj hi, c.g_self i x hi, one_mul]
  trans := by
    rintro ⟨i, ⟨x, hi⟩, γ₁⟩ ⟨j, ⟨y, hj⟩, γ₂⟩ ⟨k, ⟨z, hk⟩, γ₃⟩ ⟨hxy, h₁₂⟩ ⟨hyz, h₂₃⟩
    dsimp only at hxy hyz h₁₂ h₂₃
    subst hxy
    subst hyz
    refine ⟨rfl, ?_⟩
    dsimp only
    rw [h₂₃, h₁₂, ← mul_assoc, c.cocycle k j i x hk hj hi]

/-- Gluing setoid on `∐ i, U_i × G`. -/
def gluingSetoid (c : TransitionCocycle U G) : Setoid (RawBundleTotal U G) where
  r := GluingRel c
  iseqv := gluingRel_equivalence c

/-- **Glued Principal $G$-Bundle Total Space `(∐ i, U_i × G) / ~` (Bean `qou-bvxd` 4c).** -/
def GluedPrincipalBundle (c : TransitionCocycle U G) : Type (max u v w) :=
  Quotient (gluingSetoid c)

namespace GluedPrincipalBundle

/-- Quotient constructor `⟦⟨i, ⟨x, hi⟩, γ⟩⟧ ∈ GluedPrincipalBundle c`. -/
def mk (c : TransitionCocycle U G) (i : I) (x : U i) (γ : G) : GluedPrincipalBundle c :=
  Quotient.mk (gluingSetoid c) ⟨i, x, γ⟩

/-- Base projection `π : GluedPrincipalBundle c → X`. -/
def proj (c : TransitionCocycle U G) : GluedPrincipalBundle c → X :=
  Quotient.lift (fun p => p.2.1.1) (fun _ _ ⟨hxy, _⟩ => hxy)

@[simp] theorem proj_mk (c : TransitionCocycle U G) (i : I) (x : U i) (γ : G) :
    proj c (mk c i x γ) = x.1 := rfl

theorem mk_gluing (c : TransitionCocycle U G) (i j : I) (x : X) (hi : x ∈ U i) (hj : x ∈ U j)
    (γ : G) :
    mk c j ⟨x, hj⟩ (c.g j i ⟨x, hj, hi⟩ * γ) = mk c i ⟨x, hi⟩ γ := by
  symm
  exact Quotient.sound (s := gluingSetoid c) ⟨rfl, rfl⟩

/-- Right principal `G`-action `(p, g₀) ↦ p • g₀` on `GluedPrincipalBundle c`. -/
def psmul (c : TransitionCocycle U G) (p : GluedPrincipalBundle c) (g₀ : G) :
    GluedPrincipalBundle c :=
  Quotient.liftOn p (fun r => mk c r.1 r.2.1 (r.2.2 * g₀)) (by
    rintro ⟨i, ⟨x, hi⟩, γ₁⟩ ⟨j, ⟨y, hj⟩, γ₂⟩ ⟨hxy, hγ⟩
    dsimp only at hxy hγ ⊢
    subst hxy
    apply Quotient.sound
    exact ⟨rfl, by dsimp only; rw [hγ, mul_assoc]⟩)

@[simp] theorem psmul_mk (c : TransitionCocycle U G) (i : I) (x : U i) (γ g₀ : G) :
    psmul c (mk c i x γ) g₀ = mk c i x (γ * g₀) := rfl

@[simp] theorem psmul_one (c : TransitionCocycle U G) (p : GluedPrincipalBundle c) :
    psmul c p 1 = p :=
  Quotient.inductionOn p fun ⟨i, x, γ⟩ => congrArg (mk c i x) (mul_one γ)

theorem psmul_mul (c : TransitionCocycle U G) (p : GluedPrincipalBundle c) (g₁ g₂ : G) :
    psmul c (psmul c p g₁) g₂ = psmul c p (g₁ * g₂) :=
  Quotient.inductionOn p fun ⟨i, x, γ⟩ => congrArg (mk c i x) (mul_assoc γ g₁ g₂)

@[simp] theorem proj_psmul (c : TransitionCocycle U G) (p : GluedPrincipalBundle c) (g₀ : G) :
    proj c (psmul c p g₀) = proj c p :=
  Quotient.inductionOn p fun _ => rfl

/-- **Freeness on fibers:** the right `G`-action on `GluedPrincipalBundle c` is free at every point. -/
theorem psmul_right_injective (c : TransitionCocycle U G) (p : GluedPrincipalBundle c) :
    Function.Injective (psmul c p) := by
  refine Quotient.inductionOn p fun ⟨i, ⟨x, hi⟩, γ⟩ g₁ g₂ heq => ?_
  obtain ⟨_, hγ⟩ := Quotient.exact heq
  dsimp only at hγ
  rw [c.g_self i x hi, one_mul] at hγ
  exact mul_left_cancel hγ.symm

/-- **Transitivity on fibers:** any two points in the same fiber `π⁻¹(x)` are related by a unique
element of `G`. -/
theorem fiber_transitive (c : TransitionCocycle U G) (p q : GluedPrincipalBundle c)
    (hpq : proj c p = proj c q) :
    ∃! g₀ : G, psmul c p g₀ = q := by
  refine Quotient.inductionOn₂ p q (fun ⟨i, ⟨x, hi⟩, γ₁⟩ ⟨j, ⟨y, hj⟩, γ₂⟩ hpq => ?_) hpq
  dsimp only [proj] at hpq
  subst hpq
  refine ⟨γ₁⁻¹ * (c.g i j ⟨x, hi, hj⟩ * γ₂), ?_, fun g₀ hg₀ => ?_⟩
  · change mk c i ⟨x, hi⟩ (γ₁ * (γ₁⁻¹ * (c.g i j ⟨x, hi, hj⟩ * γ₂))) = mk c j ⟨x, hj⟩ γ₂
    rw [← mul_assoc, mul_inv_cancel, one_mul]
    exact mk_gluing c j i x hj hi γ₂
  · apply psmul_right_injective c (mk c i ⟨x, hi⟩ γ₁)
    change psmul c (mk c i ⟨x, hi⟩ γ₁) g₀ = mk c j ⟨x, hj⟩ γ₂ at hg₀
    rw [hg₀]
    change mk c j ⟨x, hj⟩ γ₂ = mk c i ⟨x, hi⟩ (γ₁ * (γ₁⁻¹ * (c.g i j ⟨x, hi, hj⟩ * γ₂)))
    rw [← mul_assoc, mul_inv_cancel, one_mul]
    exact (mk_gluing c j i x hj hi γ₂).symm

/-- **Local trivialization bijection over `U i` (`localTrivEquiv`):**
`π⁻¹(U_i) ≃ U_i × G`, recovering the transition cocycle `c.g i j` on overlaps `U_i ∩ U_j`. -/
noncomputable def localTrivEquiv (c : TransitionCocycle U G) (i : I) :
    { p : GluedPrincipalBundle c // proj c p ∈ U i } ≃ U i × G := by
  classical
  exact
    { toFun := fun p =>
        (⟨proj c p.1, p.2⟩,
          Quotient.liftOn p.1
            (fun r =>
              if hx : r.2.1.1 ∈ U i then c.g i r.1 ⟨r.2.1.1, hx, r.2.1.2⟩ * r.2.2 else 1)
            (by
              rintro ⟨j, ⟨x, hj⟩, γ₁⟩ ⟨k, ⟨y, hk⟩, γ₂⟩ ⟨hxy, hγ⟩
              dsimp only at hxy hγ ⊢
              subst hxy
              split_ifs with hx
              · rw [hγ, ← mul_assoc, c.cocycle i k j x hx hk hj]
              · rfl))
      invFun := fun q => ⟨mk c i q.1 q.2, q.1.2⟩
      left_inv := fun p => by
        rcases p with ⟨p, hp⟩
        refine Subtype.ext ?_
        refine Quotient.inductionOn p (fun ⟨j, ⟨x, hj⟩, γ⟩ hp => ?_) hp
        have hx : x ∈ U i := hp
        change mk c i ⟨x, hx⟩
          (if hx' : x ∈ U i then c.g i j ⟨x, hx', hj⟩ * γ else 1) = mk c j ⟨x, hj⟩ γ
        rw [dif_pos hx]
        exact mk_gluing c j i x hj hx γ
      right_inv := fun q => by
        rcases q with ⟨⟨x, hi⟩, γ⟩
        ext1
        · rfl
        · change (if hx : x ∈ U i then c.g i i ⟨x, hx, hi⟩ * γ else 1) = γ
          rw [dif_pos hi, c.g_self i x hi, one_mul] }

/-- Local trivializations over `U_j` and `U_i` transform by left multiplication by `c.g i j`. -/
theorem localTrivEquiv_trans (c : TransitionCocycle U G) (i j : I) (x : X)
    (hi : x ∈ U i) (hj : x ∈ U j) (γ : G) :
    localTrivEquiv c i ⟨mk c j ⟨x, hj⟩ γ, hi⟩ = (⟨x, hi⟩, c.g i j ⟨x, hi, hj⟩ * γ) := by
  ext1
  · rfl
  · dsimp only [localTrivEquiv, mk]
    exact dif_pos hi

/-- **Gauge-Equivalent Cocycles Yield Isomorphic Glued Principal Bundles:**
A gauge transformation `g'_{ij} = h_i g_{ij} h_j⁻¹` induces a base-preserving, right-`G`-equivariant
bijection `GluedPrincipalBundle c₁ ≃ GluedPrincipalBundle c₂`. -/
def gluedBundleEquivOfGauge {c₁ c₂ : TransitionCocycle U G} (h : ∀ i : I, C(U i, G))
    (hh : ∀ (i j : I) (x : X) (hi : x ∈ U i) (hj : x ∈ U j),
      c₂.g i j ⟨x, hi, hj⟩ = h i ⟨x, hi⟩ * c₁.g i j ⟨x, hi, hj⟩ * (h j ⟨x, hj⟩)⁻¹) :
    GluedPrincipalBundle c₁ ≃ GluedPrincipalBundle c₂ where
  toFun := Quotient.lift (fun r => mk c₂ r.1 r.2.1 (h r.1 r.2.1 * r.2.2)) (by
    rintro ⟨i, ⟨x, hi⟩, γ₁⟩ ⟨j, ⟨y, hj⟩, γ₂⟩ ⟨hxy, hγ⟩
    dsimp only at hxy hγ ⊢
    subst hxy
    apply Quotient.sound
    refine ⟨rfl, ?_⟩
    dsimp only
    rw [hγ, hh j i x hj hi]
    group)
  invFun := Quotient.lift (fun r => mk c₁ r.1 r.2.1 ((h r.1 r.2.1)⁻¹ * r.2.2)) (by
    rintro ⟨i, ⟨x, hi⟩, γ₁⟩ ⟨j, ⟨y, hj⟩, γ₂⟩ ⟨hxy, hγ⟩
    dsimp only at hxy hγ ⊢
    subst hxy
    apply Quotient.sound
    refine ⟨rfl, ?_⟩
    dsimp only
    rw [hγ, hh j i x hj hi]
    group)
  left_inv p := Quotient.inductionOn p fun ⟨i, x, γ⟩ => by
    change mk c₁ i x ((h i x)⁻¹ * (h i x * γ)) = mk c₁ i x γ
    rw [inv_mul_cancel_left]
  right_inv p := Quotient.inductionOn p fun ⟨i, x, γ⟩ => by
    change mk c₂ i x (h i x * ((h i x)⁻¹ * γ)) = mk c₂ i x γ
    rw [mul_inv_cancel_left]

@[simp] theorem gluedBundleEquivOfGauge_proj {c₁ c₂ : TransitionCocycle U G}
    (h : ∀ i : I, C(U i, G))
    (hh : ∀ (i j : I) (x : X) (hi : x ∈ U i) (hj : x ∈ U j),
      c₂.g i j ⟨x, hi, hj⟩ = h i ⟨x, hi⟩ * c₁.g i j ⟨x, hi, hj⟩ * (h j ⟨x, hj⟩)⁻¹)
    (p : GluedPrincipalBundle c₁) :
    proj c₂ (gluedBundleEquivOfGauge h hh p) = proj c₁ p :=
  Quotient.inductionOn p fun _ => rfl

@[simp] theorem gluedBundleEquivOfGauge_psmul {c₁ c₂ : TransitionCocycle U G}
    (h : ∀ i : I, C(U i, G))
    (hh : ∀ (i j : I) (x : X) (hi : x ∈ U i) (hj : x ∈ U j),
      c₂.g i j ⟨x, hi, hj⟩ = h i ⟨x, hi⟩ * c₁.g i j ⟨x, hi, hj⟩ * (h j ⟨x, hj⟩)⁻¹)
    (p : GluedPrincipalBundle c₁) (g₀ : G) :
    gluedBundleEquivOfGauge h hh (psmul c₁ p g₀) =
      psmul c₂ (gluedBundleEquivOfGauge h hh p) g₀ :=
  Quotient.inductionOn p fun ⟨i, x, γ⟩ => by
    change mk c₂ i x (h i x * (γ * g₀)) = mk c₂ i x (h i x * γ * g₀)
    rw [mul_assoc]

end GluedPrincipalBundle

/-! ### Instantiation of Mathlib's `FiberBundleCore` -/

/-- Coordinate-change function on `X → G → G` associated to `c : TransitionCocycle U G`. -/
noncomputable def transitionCoordChange (c : TransitionCocycle U G) (i j : I) (x : X) (v : G) :
    G := by
  classical
  exact (if hx : x ∈ (U i ⊓ U j : Opens X) then c.g j i ⟨x, hx.2, hx.1⟩ else 1) * v

/-- **Mathlib `FiberBundleCore` Instantiation (`toFiberBundleCore`, Bean `qou-bvxd` 4c):**
Every `TransitionCocycle U G` on an open cover `U` of `X` constructs a genuine Mathlib
`FiberBundleCore I X G` whose coordinate changes recover `c.g j i`. -/
noncomputable def TransitionCocycle.toFiberBundleCore [IsTopologicalGroup G]
    (c : TransitionCocycle U G) (hU : ∀ x : X, ∃ i : I, x ∈ U i) :
    FiberBundleCore I X G := by
  classical
  exact
    { baseSet := fun i => U i
      isOpen_baseSet := fun i => (U i).isOpen
      indexAt := fun x => Classical.choose (hU x)
      mem_baseSet_at := fun x => Classical.choose_spec (hU x)
      coordChange := transitionCoordChange c
      coordChange_self := fun i x hx v => by
        dsimp only [transitionCoordChange]
        have hxx : x ∈ (U i ⊓ U i : Opens X) := ⟨hx, hx⟩
        rw [dif_pos hxx, c.g_self i x hx, one_mul]
      continuousOn_coordChange := fun i j => by
        dsimp only [transitionCoordChange]
        refine ContinuousOn.mul ?_ continuousOn_snd
        refine ContinuousOn.comp
          (g := fun x : X => if hx : x ∈ (U i ⊓ U j : Opens X) then c.g j i ⟨x, hx.2, hx.1⟩ else 1)
          (s := ((U i : Set X) ∩ (U j : Set X)) ×ˢ (Set.univ : Set G))
          (t := (U i : Set X) ∩ (U j : Set X)) ?_ continuousOn_fst (fun _ hp => hp.1)
        rw [continuousOn_iff_continuous_restrict]
        have hfun : Set.restrict ((U i : Set X) ∩ (U j : Set X))
            (fun x : X =>
              if hx : x ∈ (U i ⊓ U j : Opens X) then c.g j i ⟨x, hx.2, hx.1⟩ else 1) =
            fun x : ↑((U i : Set X) ∩ (U j : Set X)) => c.g j i ⟨x.1, x.2.2, x.2.1⟩ := by
          funext x
          exact dif_pos x.2
        rw [hfun]
        exact (c.g j i).continuous.comp
          (continuous_subtype_val.subtype_mk fun x => ⟨x.2.2, x.2.1⟩)
      coordChange_comp := fun i j k x hx v => by
        rcases hx with ⟨⟨hi, hj⟩, hk⟩
        dsimp only [transitionCoordChange]
        have hij : x ∈ (U i ⊓ U j : Opens X) := ⟨hi, hj⟩
        have hjk : x ∈ (U j ⊓ U k : Opens X) := ⟨hj, hk⟩
        have hik : x ∈ (U i ⊓ U k : Opens X) := ⟨hi, hk⟩
        rw [dif_pos hij, dif_pos hjk, dif_pos hik, ← mul_assoc, c.cocycle k j i x hk hj hi] }

@[simp] theorem TransitionCocycle.toFiberBundleCore_coordChange [IsTopologicalGroup G]
    (c : TransitionCocycle U G) (hU : ∀ x : X, ∃ i : I, x ∈ U i)
    (i j : I) (x : X) (hi : x ∈ U i) (hj : x ∈ U j) (v : G) :
    (c.toFiberBundleCore hU).coordChange i j x v = c.g j i ⟨x, hj, hi⟩ * v := by
  classical
  dsimp only [TransitionCocycle.toFiberBundleCore, transitionCoordChange]
  have hij : x ∈ (U i ⊓ U j : Opens X) := ⟨hi, hj⟩
  rw [dif_pos hij]

end GluedBundle

end PrincipalBundles

end MathlibExt.CechH2ColimitAndBundleClassification
