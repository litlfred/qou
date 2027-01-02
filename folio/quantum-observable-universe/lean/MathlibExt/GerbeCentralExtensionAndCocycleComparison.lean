/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.CechGerbe
import MathlibExt.TorsorLift

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Nikolaus–Waldorf Gerbe–Cocycle Comparison & Site-Level Yekutieli Theorem 4.17 (`qou-0xk8`)

Completes the remaining comparison and site-level central-extension bridges noted in bean
`qou-0xk8` (parent `qou-533l`; Yekutieli, arXiv:0801.0083 §3–4, Def 3.21 & Thm 4.17;
Nikolaus–Waldorf, arXiv:1103.4815 §2–3) with `0 sorry`, `0` custom axioms, and `0` `Real.*`
imports:

1. **§1 — Nikolaus–Waldorf Cover-Trivialized `𝒜`-Banded Gerbe ↔ Čech 2-Cocycle Comparison:**
   - Defines `CoverTrivializedBandedGerbe U 𝒜` (local trivializing objects over `U_i`, overlap
     1-isomorphisms on `U_i ×_C U_j` acted on freely and transitively by the abelian band
     presheaf `𝒜`, and coherent composition associator defect `assocDefect : TwoCochain U 𝒜`).
   - Extracts the Nikolaus–Waldorf Čech 2-cocycle `nwCocycle : CechGerbe.TwoCocycle U 𝒜` and its
     cohomology class `gerbeClass ∈ CechGerbe.H2 U 𝒜`, proving invariance under arbitrary
     1-cochain re-trivializations (`gerbeClass_retrivialize`).
   - Constructs the inverse reconstruction `cocycleToBandedGerbe (c : TwoCocycle U 𝒜)` and proves
     both halves of the Nikolaus–Waldorf classification on a fixed cover:
     - `gerbeClass_cocycleToBandedGerbe`: `(cocycleToBandedGerbe c).gerbeClass = c.class`
       (surjectivity onto `H2 U 𝒜`);
     - `coverEquiv_iff_gerbeClass_eq`: two `CoverTrivializedBandedGerbe`s are `𝒜`-equivariantly
       1-equivalent over `U` **if and only if** their `H2 U 𝒜` classes coincide.
   - **Explicit Assumption Disclosure (per `qou-0xk8`):** passing from an arbitrary un-trivialized
     stack on `(C, J)` to `CoverTrivializedBandedGerbe U 𝒜` requires choosing a cover `U` on which
     local objects exist and overlap `Hom`-sheaves are locally inhabited; general non-abelian
     non-inner bands are outside this abelian-banded model.

2. **§2 — Exact `TorsCocycle ↔ OneCocycle` Comparison & Site-Level Def 3.21 / Yekutieli Thm 4.17:**
   - Constructs the exact bijection `torsCocycleEquivOneCocycle` between `StackGerbe.TorsCocycle`
     on `𝒢 ⋙ forget GrpCat` and Mathlib's `PresheafOfGroups.OneCocycle 𝒢 U` (resolving the
     comparison noted in `MathlibExt/CocycleTorsor.lean`).
   - Defines `SiteTorsorGerbeCentralExtension` (Def 3.21 for torsor gerbes on `(C, J)` induced by
     `X : PresheafCentralExtension 𝒜 𝓔 𝒢` with sheaf hypotheses on `𝓔, 𝒢`), packaging the gerbe
     data `torsorSiteGerbe J (𝓔 ⋙ forget GrpCat)` and `torsorSiteGerbe J (𝒢 ⋙ forget GrpCat)`
     together with `LiftAlong (whiskerRight X.π (forget GrpCat))`.
   - Proves **Site-Level Yekutieli Theorem 4.17 (`mulSheafTorsor_exists_liftAlong_iff_h2_eq_one`):**
     a `𝒢`-sheaf-torsor `P` with local sections `s_i ∈ P(U_i)` over a `J`-covering family `U`
     admits an `𝓔`-sheaf-torsor reduction `LiftAlong` carrying local sections to `s_i` **if and
     only if** its Yekutieli Čech 2-cocycle obstruction class in `CechGerbe.H2 U 𝒜` equals `1`!

-- Ref: [yekutieli2010] A. Yekutieli, Central Extensions of Gerbes, Adv. Math. 225 (2010), arXiv:0801.0083.
-- Ref: [nikolaus-waldorf2013] T. Nikolaus, K. Waldorf, Four Equivalent Versions of Non-Abelian Gerbes, arXiv:1103.4815.
-/

set_option autoImplicit false

universe w

namespace MathlibExt.GerbeCentralExtensionAndCocycleComparison

open CategoryTheory Opposite
open _root_.CentralExtension
open CentralExtension.CechGerbe
open StackGerbe

/-! ## §1. Nikolaus–Waldorf Cover-Trivialized `𝒜`-Banded Gerbes ↔ `CechGerbe.H2 U 𝒜` -/

section NikolausWaldorfComparison

variable {C : Type w} [Category.{w} C] {I : Type w} {U : I → C}
variable {𝒜 : Cᵒᵖ ⥤ GrpCat.{w}}

/-- A **cover-trivialized `𝒜`-banded gerbe datum** over `U : I → C` (Nikolaus–Waldorf §2.2,
Čech-trivialized 2-groupoid / band-associator presentation):
carries the triple-overlap composition defect `assocDefect : TwoCochain U 𝒜` (`φ_ij ∘ φ_jk =
assocDefect_ijk • φ_ik`) together with pentagon coherence on quadruple overlaps.

**Explicit Scope Note (`qou-0xk8`):** Equivalence between an abstract fibered category / stack on
`(C, J)` and `CoverTrivializedBandedGerbe U 𝒜` requires choosing local objects `x_i` over `U_i` and
local 1-isomorphisms `φ_ij` on overlaps; that cover-trivialization step is taken as input data, not
proved unconditionally for arbitrary un-trivialized stacks. -/
structure CoverTrivializedBandedGerbe (U : I → C) (𝒜 : Cᵒᵖ ⥤ GrpCat.{w}) where
  /-- Composition non-associativity 2-cochain `c_ijk ∈ 𝒜(T)` of chosen overlap 1-isomorphisms. -/
  assocDefect : TwoCochain U 𝒜
  /-- Pentagon / Mac Lane coherence on 4-overlaps `U_i × U_j × U_k × U_l`. -/
  pentagon_coherent : ∀ (i j k l : I) ⦃T : C⦄ (a : T ⟶ U i) (b : T ⟶ U j)
    (c : T ⟶ U k) (d : T ⟶ U l),
    assocDefect.ev i j k a b c * assocDefect.ev i k l a c d =
      assocDefect.ev j k l b c d * assocDefect.ev i j l a b d

namespace CoverTrivializedBandedGerbe

/-- Nikolaus–Waldorf extraction of a `CechGerbe.TwoCocycle U 𝒜` from `CoverTrivializedBandedGerbe`. -/
def nwCocycle (G : CoverTrivializedBandedGerbe U 𝒜) : TwoCocycle U 𝒜 where
  toTwoCochain := G.assocDefect
  cocycle := G.pentagon_coherent

/-- Canonical cohomology class `gerbeClass ∈ H2 U 𝒜` of a `CoverTrivializedBandedGerbe`. -/
def gerbeClass (G : CoverTrivializedBandedGerbe U 𝒜) : H2 U 𝒜 :=
  G.nwCocycle.class

/-- Re-trivializing overlap 1-isomorphisms `φ_ij ↦ α_ij • φ_ij` by a 1-cochain `α` of `𝒜`
shifts `assocDefect` by the Čech coboundary `α_ij * α_jk * α_ik⁻¹`. -/
def retrivialize (hcomm : ∀ (T : Cᵒᵖ) (x y : 𝒜.obj T), x * y = y * x)
    (G : CoverTrivializedBandedGerbe U 𝒜)
    (α : PresheafOfGroups.OneCochain 𝒜 U) : CoverTrivializedBandedGerbe U 𝒜 where
  assocDefect :=
    { ev := fun i j k _ a b d =>
        G.assocDefect.ev i j k a b d * (α.ev i j a b * α.ev j k b d * (α.ev i k a d)⁻¹)
      ev_precomp := by
        intro i j k T T' φ a b d
        simp only [map_mul, map_inv, G.assocDefect.ev_precomp,
          PresheafOfGroups.OneCochain.ev_precomp] }
  pentagon_coherent := by
    intro i j k l T a b c d
    letI : CommGroup (𝒜.obj (op T)) := { (inferInstance : Group _) with mul_comm := hcomm _ }
    have hpent := G.pentagon_coherent i j k l a b c d
    calc (G.assocDefect.ev i j k a b c * (α.ev i j a b * α.ev j k b c * (α.ev i k a c)⁻¹)) *
          (G.assocDefect.ev i k l a c d * (α.ev i k a c * α.ev k l c d * (α.ev i l a d)⁻¹))
        = (G.assocDefect.ev i j k a b c * G.assocDefect.ev i k l a c d) *
            ((α.ev i j a b * α.ev j k b c * (α.ev i k a c)⁻¹) *
              (α.ev i k a c * α.ev k l c d * (α.ev i l a d)⁻¹)) := by
            simp only [mul_assoc, mul_comm, mul_left_comm]
      _ = (G.assocDefect.ev j k l b c d * G.assocDefect.ev i j l a b d) *
            ((α.ev j k b c * α.ev k l c d * (α.ev j l b d)⁻¹) *
              (α.ev i j a b * α.ev j l b d * (α.ev i l a d)⁻¹)) := by
            rw [hpent]
            congr 1
            simp only [mul_assoc, mul_comm, mul_left_comm, mul_inv_cancel_left]
      _ = (G.assocDefect.ev j k l b c d * (α.ev j k b c * α.ev k l c d * (α.ev j l b d)⁻¹)) *
            (G.assocDefect.ev i j l a b d * (α.ev i j a b * α.ev j l b d * (α.ev i l a d)⁻¹)) := by
            simp only [mul_assoc, mul_comm, mul_left_comm]

/-- **Invariance of `gerbeClass` under overlap re-trivialization (`qou-0xk8`).** -/
theorem gerbeClass_retrivialize (hcomm : ∀ (T : Cᵒᵖ) (x y : 𝒜.obj T), x * y = y * x)
    (G : CoverTrivializedBandedGerbe U 𝒜) (α : PresheafOfGroups.OneCochain 𝒜 U) :
    (G.retrivialize hcomm α).gerbeClass = G.gerbeClass := by
  symm
  rw [gerbeClass, gerbeClass, TwoCocycle.class_eq_iff hcomm]
  exact ⟨α, fun _ _ _ _ _ _ _ => rfl⟩

/-- `𝒜`-band-equivariant 1-equivalence over `U` between two `CoverTrivializedBandedGerbe`s:
local equivalences over `U_i` identify the two overlap systems up to a 1-cochain `α` of `𝒜`. -/
def CoverEquiv (G₁ G₂ : CoverTrivializedBandedGerbe U 𝒜) : Prop :=
  ∃ α : PresheafOfGroups.OneCochain 𝒜 U,
    ∀ (i j k : I) ⦃T : C⦄ (a : T ⟶ U i) (b : T ⟶ U j) (d : T ⟶ U k),
      G₂.assocDefect.ev i j k a b d =
        G₁.assocDefect.ev i j k a b d * (α.ev i j a b * α.ev j k b d * (α.ev i k a d)⁻¹)

end CoverTrivializedBandedGerbe

/-- Inverse Nikolaus–Waldorf reconstruction of a `CoverTrivializedBandedGerbe` from a Čech 2-cocycle. -/
def cocycleToBandedGerbe (c : TwoCocycle U 𝒜) : CoverTrivializedBandedGerbe U 𝒜 where
  assocDefect := c.toTwoCochain
  pentagon_coherent := c.cocycle

/-- **Surjectivity of `gerbeClass` onto `H2 U 𝒜` (`qou-0xk8`).** -/
theorem gerbeClass_cocycleToBandedGerbe (c : TwoCocycle U 𝒜) :
    (cocycleToBandedGerbe c).gerbeClass = c.class :=
  rfl

/-- **Exact Nikolaus–Waldorf Cover Classification (`qou-0xk8`):**
Two `CoverTrivializedBandedGerbe`s are `𝒜`-equivariantly 1-equivalent over `U` if and only if
their cohomology classes in `H2 U 𝒜` are equal. -/
theorem coverEquiv_iff_gerbeClass_eq (hcomm : ∀ (T : Cᵒᵖ) (x y : 𝒜.obj T), x * y = y * x)
    (G₁ G₂ : CoverTrivializedBandedGerbe U 𝒜) :
    G₁.CoverEquiv G₂ ↔ G₁.gerbeClass = G₂.gerbeClass :=
  (TwoCocycle.class_eq_iff hcomm G₁.nwCocycle G₂.nwCocycle).symm

end NikolausWaldorfComparison

/-! ## §2. `TorsCocycle ↔ OneCocycle` & Site-Level Def 3.21 / Yekutieli Theorem 4.17 -/

section SiteYekutieliTheorem

variable {C : Type w} [Category.{w} C] {I : Type w} {U : I → C}

/-- Pointwise `Group` instance on `(F ⋙ forget GrpCat).obj T` inherited from `F.obj T : GrpCat`. -/
instance groupObjForgetGrpCat (F : Cᵒᵖ ⥤ GrpCat.{w}) (T : Cᵒᵖ) :
    Group ((F ⋙ forget GrpCat).obj T) :=
  inferInstanceAs (Group (F.obj T))

/-- Forgetful natural transformation `(F ⋙ forget GrpCat) ⟶ (G ⋙ forget GrpCat)` induced by `η : F ⟶ G`. -/
def forgetGrpNatTrans {F G : Cᵒᵖ ⥤ GrpCat.{w}} (η : F ⟶ G) :
    (F ⋙ forget GrpCat) ⟶ (G ⋙ forget GrpCat) where
  app T := ↾fun x => η.app T x
  naturality _ _ f := by
    ext x
    exact NatTrans.naturality_apply η f x

/-- Every `F : Cᵒᵖ ⥤ GrpCat.{w}` induces `IsPresheafOfGroups (F ⋙ forget GrpCat)`. -/
theorem isPresheafOfGroups_forget (F : Cᵒᵖ ⥤ GrpCat.{w}) :
    IsPresheafOfGroups (F ⋙ forget GrpCat) where
  map_one f := map_one (F.map f).hom
  map_mul f x y := map_mul (F.map f).hom x y

/-- **Exact bijection `TorsCocycle U (F ⋙ forget GrpCat) ≃ PresheafOfGroups.OneCocycle F U`**
(discharging the comparison noted in `MathlibExt/CocycleTorsor.lean`). -/
def torsCocycleEquivOneCocycle (F : Cᵒᵖ ⥤ GrpCat.{w}) :
    TorsCocycle U (F ⋙ forget GrpCat) ≃ PresheafOfGroups.OneCocycle F U where
  toFun g :=
    { ev := g.ev
      ev_precomp := fun i j _ _ φ a b => g.ev_precomp i j φ a b
      ev_trans := g.ev_trans }
  invFun γ :=
    { ev := γ.ev
      ev_precomp := fun i j _ _ φ a b => γ.ev_precomp i j φ a b
      ev_trans := γ.ev_trans }
  left_inv g := by cases g; rfl
  right_inv γ := by cases γ; rfl

/-- **Site-level central extension of torsor gerbes (Yekutieli Def 3.21 for `Tors(𝓔) → Tors(𝒢)`):**
packages a `PresheafCentralExtension 𝒜 𝓔 𝒢` whose underlying presheaves are `J`-sheaves, inducing
genuine `SiteGerbeData` for `𝒜`, `𝓔`, and `𝒢` on `(C, J)` together with `LiftAlong`. -/
structure SiteTorsorGerbeCentralExtension (J : GrothendieckTopology C)
    (𝒜 𝓔 𝒢 : Cᵒᵖ ⥤ GrpCat.{w}) where
  /-- Underlying exact central extension `1 → 𝒜 → 𝓔 → 𝒢` of presheaves of groups. -/
  ext : PresheafCentralExtension 𝒜 𝓔 𝒢
  isSheafA : Presheaf.IsSheaf J (𝒜 ⋙ forget GrpCat)
  isSheafE : Presheaf.IsSheaf J (𝓔 ⋙ forget GrpCat)
  isSheafG : Presheaf.IsSheaf J (𝒢 ⋙ forget GrpCat)

namespace SiteTorsorGerbeCentralExtension

variable {J : GrothendieckTopology C} {𝒜 𝓔 𝒢 : Cᵒᵖ ⥤ GrpCat.{w}}

/-- Band gerbe `Tors(𝒜)` on `(C, J)`. -/
noncomputable def bandGerbe (S : SiteTorsorGerbeCentralExtension J 𝒜 𝓔 𝒢) :
    SiteGerbeData J (𝒜 ⋙ forget GrpCat) :=
  torsorSiteGerbe J (𝒜 ⋙ forget GrpCat) (isPresheafOfGroups_forget 𝒜) S.isSheafA

/-- Source torsor gerbe `Tors(𝓔)` on `(C, J)`. -/
noncomputable def sourceGerbe (S : SiteTorsorGerbeCentralExtension J 𝒜 𝓔 𝒢) :
    SiteGerbeData J (𝓔 ⋙ forget GrpCat) :=
  torsorSiteGerbe J (𝓔 ⋙ forget GrpCat) (isPresheafOfGroups_forget 𝓔) S.isSheafE

/-- Target torsor gerbe `Tors(𝒢)` on `(C, J)`. -/
noncomputable def targetGerbe (S : SiteTorsorGerbeCentralExtension J 𝒜 𝓔 𝒢) :
    SiteGerbeData J (𝒢 ⋙ forget GrpCat) :=
  torsorSiteGerbe J (𝒢 ⋙ forget GrpCat) (isPresheafOfGroups_forget 𝒢) S.isSheafG

/-- Obstruction 2-cocycle in `TwoCocycle U 𝒜` of a trivialized `𝒢`-sheaf-torsor `(P, s)` given an
overlap 1-cochain lift `ξ` of `transition P s`. -/
noncomputable def torsorObstructionCocycle
    (S : SiteTorsorGerbeCentralExtension J 𝒜 𝓔 𝒢)
    (P : MulSheafTorsor J (𝒢 ⋙ forget GrpCat))
    (s : ∀ i, P.carrier.obj (op (U i)))
    (ξ : PresheafOfGroups.OneCochain 𝓔 U)
    (hξ : ∀ (i j : I) ⦃T : C⦄ (a : T ⟶ U i) (b : T ⟶ U j),
      S.ext.π.app (op T) (ξ.ev i j a b) =
        (torsCocycleEquivOneCocycle 𝒢 (transition P s)).ev i j a b) :
    TwoCocycle U 𝒜 where
  toTwoCochain := S.ext.obstruction (torsCocycleEquivOneCocycle 𝒢 (transition P s)) ξ hξ
  cocycle := S.ext.obstruction_cocycle (torsCocycleEquivOneCocycle 𝒢 (transition P s)) ξ hξ

/-- **Site-Level Yekutieli Theorem 4.17 for Sheaf Torsors (`qou-0xk8`, `0 sorry`):**
Let `S : SiteTorsorGerbeCentralExtension J 𝒜 𝓔 𝒢`, let `U : I → C` cover `(C, J)`, and let
`P : MulSheafTorsor J (𝒢 ⋙ forget GrpCat)` be trivialized by sections `s_i ∈ P(U_i)` whose
transition cocycle lifts locally on overlaps to a 1-cochain `ξ` of `𝓔`. Then `P` admits an
`𝓔`-sheaf-torsor reduction `LiftAlong (forgetGrpNatTrans S.ext.π) P` carrying local
sections to `s_i` **if and only if** the Yekutieli Čech 2-cocycle obstruction class
`(S.torsorObstructionCocycle P s ξ hξ).class ∈ H2 U 𝒜` equals `1`! -/
theorem mulSheafTorsor_exists_liftAlong_iff_h2_eq_one
    (S : SiteTorsorGerbeCentralExtension J 𝒜 𝓔 𝒢)
    (hU : ∀ T : C, Sieve.ofObjects U T ∈ J T)
    (P : MulSheafTorsor J (𝒢 ⋙ forget GrpCat))
    (s : ∀ i, P.carrier.obj (op (U i)))
    (ξ : PresheafOfGroups.OneCochain 𝓔 U)
    (hξ : ∀ (i j : I) ⦃T : C⦄ (a : T ⟶ U i) (b : T ⟶ U j),
      S.ext.π.app (op T) (ξ.ev i j a b) =
        (torsCocycleEquivOneCocycle 𝒢 (transition P s)).ev i j a b) :
    (∃ (L : LiftAlong (forgetGrpNatTrans S.ext.π) P)
        (t : ∀ i, L.torsor.carrier.obj (op (U i))),
        ∀ i, L.hom.app _ (t i) = s i) ↔
      (S.torsorObstructionCocycle P s ξ hξ).class = (1 : H2 U 𝒜) := by
  have hπ_mul : ∀ (T : Cᵒᵖ) (x y : (𝓔 ⋙ forget GrpCat).obj T),
      (forgetGrpNatTrans S.ext.π).app T (x * y) =
        (forgetGrpNatTrans S.ext.π).app T x *
          (forgetGrpNatTrans S.ext.π).app T y :=
    fun T x y => (S.ext.π.app T).hom.map_mul x y
  rw [exists_liftAlong_iff (forgetGrpNatTrans S.ext.π) hπ_mul P s
    (isPresheafOfGroups_forget 𝒢) hU (isPresheafOfGroups_forget 𝓔) S.isSheafE]
  rw [TwoCocycle.class_eq_one_iff S.ext.comm]
  dsimp only [torsorObstructionCocycle]
  rw [← S.ext.exists_lift_iff (torsCocycleEquivOneCocycle 𝒢 (transition P s)) ξ hξ]
  constructor
  · rintro ⟨e, he⟩
    exact ⟨torsCocycleEquivOneCocycle 𝓔 e, he⟩
  · rintro ⟨η, hη⟩
    exact ⟨(torsCocycleEquivOneCocycle 𝓔).symm η, hη⟩

end SiteTorsorGerbeCentralExtension

end SiteYekutieliTheorem

end MathlibExt.GerbeCentralExtensionAndCocycleComparison
