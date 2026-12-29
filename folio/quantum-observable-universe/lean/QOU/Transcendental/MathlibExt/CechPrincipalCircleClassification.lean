/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.CechChernRefinementIndep
import QOU.Transcendental.MathlibExt.CechChernRefinementIndep.ExistsUniqueCechChern
import QOU.Transcendental.MathlibExt.ContSheafTorsor
import QOU.Core.Cech.ColimitH1
import QOU.Core.Cech.OpenCocycleAlgebra
import QOU.Core.Cech.OpenColimitAlgebra

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Cover-Colimit $\check{H}^1$, Sheaf-Torsor Classification, and Unconditional Paracompact Čech $c_1$

Completes the colimit principal-circle / sheaf-torsor classification and paracompact
connecting homomorphism of bean `qou-bvxd` (parent `qou-533l`) with `0 sorry` and
`0` custom axioms:

1. **Colimit $\check{H}^1$ over open covers (`CechH1`):**
   - Defines `OneCocycleRel`, `CoverOneCocycle`, `CoverOneCocycle.Step`, and the
     cover-refinement colimit `CechH1 F Cov`, together with `cechH1Class`, functoriality
     `CechH1.map`, filtered equality characterization `cechH1Class_eq_iff`, and `CommGroup`
     structures on `CechH1 (contPresheaf X G) (IsOpenCover X)` and
     `CechH2 (contPresheaf X G) (IsOpenCover X)` for commutative topological groups `G`.
2. **Sheaf-torsor classification (`cechH1EquivSheafTorsor`):**
   - Defines `SheafTorsorIsoRel X G` and `SheafTorsorIsoClass X G` (isomorphism classes in the
     groupoid `TorsorFibre (Opens.grothendieckTopology X) (contPresheaf X G ⋙ forget GrpCat) ⊤`)
     and proves the exact bijection
     `cechH1EquivSheafTorsor : CechH1 (contPresheaf X G) (IsOpenCover X) ≃ SheafTorsorIsoClass X G`
     for any topological group `G` on any topological space `X`. The inverse reads a torsor's
     cocycle off `torsorSectionCover`, the cover by all its local sections, so no section or
     neighbourhood is chosen.
3. **Paracompact Čech first Chern class, choice-free (`IsChernClass`):**
   - On `[ParacompactSpace X] [T2Space X]`, `exists_unique_cechChern` (`CechChernRefinementIndep`)
     is stated as the functional relation `IsChernClass X z c` on
     `CechH1 (contPresheaf X Circle) (IsOpenCover X)`, with no `Classical.choose`.
     `isChernClass_hom` proves that every class has exactly one Chern class in
     `CechH2 (contPresheaf X (Multiplicative ℤ)) (IsOpenCover X)`, that the unit has class `1`, and
     that classes multiply. **Exactness** (`isChernClass_one_iff`): a class has Chern class `1`
     if and only if it lies in the image of `CechH1.map (expExtension X).π` from
     `CechH1 (contPresheaf X (Multiplicative ℝ)) (IsOpenCover X)`.

-- Ref: [yekutieli2010] A. Yekutieli, Central Extensions of Gerbes, Adv. Math. 225 (2010), arXiv:0801.0083.
-- Ref: [manuscript] lifting-and-descent, thm:qu-to-qou items 2-3 (bean qou-bvxd)

Archimedean step: T3 `sheafTorsorIsoRel_descent`. The remaining 8 statement(s) of this file are one per module in the `CechPrincipalCircleClassification/` chain; import `QOU.Transcendental.MathlibExt.CechPrincipalCircleClassification.IsChernClassOneIff` for all of them.

-/

set_option autoImplicit false

universe w' w v u

open CategoryTheory Opposite TopologicalSpace
open _root_.CentralExtension
open CentralExtension.CechGerbe
open StackGerbe

namespace CentralExtension.Cech

/-! ## §1. Filtered Colimit Group Structure on `CechH1` and `CechH2` over `IsOpenCover X` -/

section OpenColimitGroups

variable {X : Type} [TopologicalSpace X]

/-- **`CommGroup` structure on `CechH1 (contPresheaf X G) (IsOpenCover X)`** for any commutative
topological group `G`. -/
noncomputable instance instCommGroupCechH1 {G : Type} [TopologicalSpace G] [CommGroup G]
    [IsTopologicalGroup G] : CommGroup (CechH1 (contPresheaf X G) (IsOpenCover X)) where
  mul := Quot.lift₂
    (fun x y =>
      let m := mulCoverOneCocycle (contPresheaf_comm (X := X)) x y
      cechH1Class m.cov m.adm m.c)
    (by
      intro x y₁ y₂ hy
      obtain ⟨𝒲, h𝒲, ρ₁, ρ₂, hrel⟩ := (cechH1Class_eq_iff y₁.cov y₁.adm y₁.c y₂.cov y₂.adm y₂.c).mp
        (Quot.sound hy)
      rw [cechH1Class_eq_iff]
      let 𝒵 := Cover.inter x.cov 𝒲
      have h𝒵 : IsOpenCover X 𝒵 := isOpenCover_inter x.adm h𝒲
      let τ₁ : 𝒵.Refines (Cover.inter x.cov y₁.cov) :=
        { r := fun p => (p.1, ρ₁.r p.2)
          f := fun p => homOfLE (inf_le_inf le_rfl (leOfHom (ρ₁.f p.2)))
          w := fun _ => Subsingleton.elim _ _ }
      let τ₂ : 𝒵.Refines (Cover.inter x.cov y₂.cov) :=
        { r := fun p => (p.1, ρ₂.r p.2)
          f := fun p => homOfLE (inf_le_inf le_rfl (leOfHom (ρ₂.f p.2)))
          w := fun _ => Subsingleton.elim _ _ }
      refine ⟨𝒵, h𝒵, τ₁, τ₂, ?_⟩
      exact oneCocycleRel_mul (contPresheaf_comm (X := X))
        (oneCocycleRel_refl
          (pullOneCocycle x.cov.obj (Cover.interLeft x.cov 𝒲).r (Cover.interLeft x.cov 𝒲).f x.c))
        (oneCocycleRel_pull (Cover.interRight x.cov 𝒲).r (Cover.interRight x.cov 𝒲).f hrel))
    (by
      intro x₁ x₂ y hx
      obtain ⟨𝒲, h𝒲, ρ₁, ρ₂, hrel⟩ := (cechH1Class_eq_iff x₁.cov x₁.adm x₁.c x₂.cov x₂.adm x₂.c).mp
        (Quot.sound hx)
      rw [cechH1Class_eq_iff]
      let 𝒵 := Cover.inter 𝒲 y.cov
      have h𝒵 : IsOpenCover X 𝒵 := isOpenCover_inter h𝒲 y.adm
      let τ₁ : 𝒵.Refines (Cover.inter x₁.cov y.cov) :=
        { r := fun p => (ρ₁.r p.1, p.2)
          f := fun p => homOfLE (inf_le_inf (leOfHom (ρ₁.f p.1)) le_rfl)
          w := fun _ => Subsingleton.elim _ _ }
      let τ₂ : 𝒵.Refines (Cover.inter x₂.cov y.cov) :=
        { r := fun p => (ρ₂.r p.1, p.2)
          f := fun p => homOfLE (inf_le_inf (leOfHom (ρ₂.f p.1)) le_rfl)
          w := fun _ => Subsingleton.elim _ _ }
      refine ⟨𝒵, h𝒵, τ₁, τ₂, ?_⟩
      exact oneCocycleRel_mul (contPresheaf_comm (X := X))
        (oneCocycleRel_pull (Cover.interLeft 𝒲 y.cov).r (Cover.interLeft 𝒲 y.cov).f hrel)
        (oneCocycleRel_refl
          (pullOneCocycle y.cov.obj (Cover.interRight 𝒲 y.cov).r (Cover.interRight 𝒲 y.cov).f y.c)))
  inv := Quot.lift
    (fun x => cechH1Class x.cov x.adm (invOneCocycle (contPresheaf_comm (X := X)) x.c))
    (by
      intro x y hs
      cases hs with
      | refine x 𝒱 h𝒱 ρ =>
        exact Quot.sound (.refine ⟨x.cov, x.adm, invOneCocycle (contPresheaf_comm (X := X)) x.c⟩
          𝒱 h𝒱 ρ)
      | coh 𝒰 h𝒰 c₁ c₂ hrel =>
        obtain ⟨h, hh⟩ := hrel
        refine cechH1Class_eq_of_rel 𝒰 h𝒰 ⟨fun i => (h i)⁻¹, fun i j T a b => ?_⟩
        letI : CommGroup ((contPresheaf X G).obj (op T)) :=
          { (inferInstance : Group _) with mul_comm := contPresheaf_comm _ }
        change (c₂.ev i j a b)⁻¹ =
          (contPresheaf X G).map a.op (h i)⁻¹ * (c₁.ev i j a b)⁻¹ *
            ((contPresheaf X G).map b.op (h j)⁻¹)⁻¹
        rw [hh i j a b, map_inv, map_inv, mul_inv, mul_inv, inv_inv])
  mul_assoc a b d := by
    induction a using Quot.ind with | mk x =>
    induction b using Quot.ind with | mk y =>
    induction d using Quot.ind with | mk z =>
    erw [cechH1Class_eq_iff]
    let 𝒲 := Cover.inter (Cover.inter x.cov y.cov) z.cov
    have h𝒲 : IsOpenCover X 𝒲 := isOpenCover_inter (isOpenCover_inter x.adm y.adm) z.adm
    let ρ₂ : 𝒲.Refines (Cover.inter x.cov (Cover.inter y.cov z.cov)) :=
      { r := fun p => (p.1.1, (p.1.2, p.2))
        f := fun _ => homOfLE (le_inf (inf_le_left.trans inf_le_left)
          (le_inf (inf_le_left.trans inf_le_right) inf_le_right))
        w := fun _ => Subsingleton.elim _ _ }
    refine ⟨𝒲, h𝒲, Cover.Refines.id 𝒲, ρ₂, ⟨fun _ => 1, fun i j T u v => ?_⟩⟩
    simp only [map_one, one_mul, inv_one, mul_one]
    exact (mul_assoc
      (x.c.ev i.1.1 j.1.1 _ _)
      (y.c.ev i.1.2 j.1.2 _ _)
      (z.c.ev i.2 j.2 _ _)).symm
  one_mul a := by
    induction a using Quot.ind with | mk x =>
    erw [cechH1Class_eq_iff]
    let ρ₁ : x.cov.Refines (Cover.inter (topOpenCover X) x.cov) :=
      { r := fun i => (PUnit.unit, i)
        f := fun _ => homOfLE (le_inf le_top le_rfl)
        w := fun _ => Subsingleton.elim _ _ }
    refine ⟨x.cov, x.adm, ρ₁, Cover.Refines.id x.cov, ⟨fun _ => 1, fun i j T u v => ?_⟩⟩
    simp only [map_one, one_mul, inv_one, mul_one]
    change x.c.ev i j u v = 1 * x.c.ev i j _ _
    exact (one_mul _).symm
  mul_one a := by
    induction a using Quot.ind with | mk x =>
    erw [cechH1Class_eq_iff]
    let ρ₁ : x.cov.Refines (Cover.inter x.cov (topOpenCover X)) :=
      { r := fun i => (i, PUnit.unit)
        f := fun _ => homOfLE (le_inf le_rfl le_top)
        w := fun _ => Subsingleton.elim _ _ }
    refine ⟨x.cov, x.adm, ρ₁, Cover.Refines.id x.cov, ⟨fun _ => 1, fun i j T u v => ?_⟩⟩
    simp only [map_one, one_mul, inv_one, mul_one]
    change x.c.ev i j u v = x.c.ev i j _ _ * 1
    exact (mul_one _).symm
  inv_mul_cancel a := by
    induction a using Quot.ind with | mk x =>
    erw [cechH1Class_eq_iff]
    let ρ₁ : x.cov.Refines (Cover.inter x.cov x.cov) :=
      { r := fun i => (i, i)
        f := fun _ => homOfLE (le_inf le_rfl le_rfl)
        w := fun _ => Subsingleton.elim _ _ }
    let ρ₂ : x.cov.Refines (topOpenCover X) :=
      { r := fun _ => PUnit.unit
        f := fun _ => homOfLE le_top
        w := fun _ => Subsingleton.elim _ _ }
    refine ⟨x.cov, x.adm, ρ₁, ρ₂, ⟨fun _ => 1, fun i j T u v => ?_⟩⟩
    simp only [map_one, one_mul, inv_one, mul_one]
    change 1 = (x.c.ev i j u v)⁻¹ * x.c.ev i j u v
    exact (inv_mul_cancel _).symm
  mul_comm a b := by
    induction a using Quot.ind with | mk x =>
    induction b using Quot.ind with | mk y =>
    erw [cechH1Class_eq_iff]
    let 𝒲 := Cover.inter x.cov y.cov
    let ρ₂ : 𝒲.Refines (Cover.inter y.cov x.cov) :=
      { r := fun p => (p.2, p.1)
        f := fun _ => homOfLE (le_inf inf_le_right inf_le_left)
        w := fun _ => Subsingleton.elim _ _ }
    refine ⟨𝒲, isOpenCover_inter x.adm y.adm, Cover.Refines.id 𝒲, ρ₂,
      ⟨fun _ => 1, fun i j T u v => ?_⟩⟩
    simp only [map_one, one_mul, inv_one, mul_one]
    exact contPresheaf_comm (op T) _ _

/-! ### Commutative group structure on `CechH2 (contPresheaf X G) (IsOpenCover X)` -/

/-- **`CommGroup` structure on `CechH2 (contPresheaf X G) (IsOpenCover X)`** for any commutative
topological group `G`. -/
noncomputable instance instCommGroupCechH2Open {G : Type} [TopologicalSpace G] [CommGroup G]
    [IsTopologicalGroup G] : CommGroup (CechH2 (contPresheaf X G) (IsOpenCover X)) where
  mul := Quot.lift₂
    (fun x y =>
      let m := mulCoverTwoCocycle (contPresheaf_comm (X := X)) x y
      cechClass m.cov m.adm m.c)
    (by
      intro x y₁ y₂ hy
      obtain ⟨𝒲, h𝒲, ρ₁, ρ₂, hrel⟩ :=
        (cechClass_eq_iff_open (contPresheaf_comm (X := X)) y₁.cov y₁.adm y₁.c y₂.cov y₂.adm y₂.c).mp
          (Quot.sound hy)
      rw [cechClass_eq_iff_open (contPresheaf_comm (X := X))]
      let 𝒵 := Cover.inter x.cov 𝒲
      have h𝒵 : IsOpenCover X 𝒵 := isOpenCover_inter x.adm h𝒲
      let τ₁ : 𝒵.Refines (Cover.inter x.cov y₁.cov) :=
        { r := fun p => (p.1, ρ₁.r p.2)
          f := fun p => homOfLE (inf_le_inf le_rfl (leOfHom (ρ₁.f p.2)))
          w := fun _ => Subsingleton.elim _ _ }
      let τ₂ : 𝒵.Refines (Cover.inter x.cov y₂.cov) :=
        { r := fun p => (p.1, ρ₂.r p.2)
          f := fun p => homOfLE (inf_le_inf le_rfl (leOfHom (ρ₂.f p.2)))
          w := fun _ => Subsingleton.elim _ _ }
      refine ⟨𝒵, h𝒵, τ₁, τ₂, ?_⟩
      exact twoCocycleRel_mul (contPresheaf_comm (X := X))
        ((TwoCocycle.equivalence_rel (contPresheaf_comm (X := X))).refl
          (x.c.pull (Cover.interLeft x.cov 𝒲).r (Cover.interLeft x.cov 𝒲).f))
        (hrel.pull (Cover.interRight x.cov 𝒲).r (Cover.interRight x.cov 𝒲).f))
    (by
      intro x₁ x₂ y hx
      obtain ⟨𝒲, h𝒲, ρ₁, ρ₂, hrel⟩ :=
        (cechClass_eq_iff_open (contPresheaf_comm (X := X)) x₁.cov x₁.adm x₁.c x₂.cov x₂.adm x₂.c).mp
          (Quot.sound hx)
      rw [cechClass_eq_iff_open (contPresheaf_comm (X := X))]
      let 𝒵 := Cover.inter 𝒲 y.cov
      have h𝒵 : IsOpenCover X 𝒵 := isOpenCover_inter h𝒲 y.adm
      let τ₁ : 𝒵.Refines (Cover.inter x₁.cov y.cov) :=
        { r := fun p => (ρ₁.r p.1, p.2)
          f := fun p => homOfLE (inf_le_inf (leOfHom (ρ₁.f p.1)) le_rfl)
          w := fun _ => Subsingleton.elim _ _ }
      let τ₂ : 𝒵.Refines (Cover.inter x₂.cov y.cov) :=
        { r := fun p => (ρ₂.r p.1, p.2)
          f := fun p => homOfLE (inf_le_inf (leOfHom (ρ₂.f p.1)) le_rfl)
          w := fun _ => Subsingleton.elim _ _ }
      refine ⟨𝒵, h𝒵, τ₁, τ₂, ?_⟩
      exact twoCocycleRel_mul (contPresheaf_comm (X := X))
        (hrel.pull (Cover.interLeft 𝒲 y.cov).r (Cover.interLeft 𝒲 y.cov).f)
        ((TwoCocycle.equivalence_rel (contPresheaf_comm (X := X))).refl
          (y.c.pull (Cover.interRight 𝒲 y.cov).r (Cover.interRight 𝒲 y.cov).f)))
  inv := Quot.lift
    (fun x => cechClass x.cov x.adm (invTwoCocycle (contPresheaf_comm (X := X)) x.c))
    (by
      intro x y hs
      cases hs with
      | refine x 𝒱 h𝒱 ρ =>
        exact Quot.sound (.refine ⟨x.cov, x.adm, invTwoCocycle (contPresheaf_comm (X := X)) x.c⟩
          𝒱 h𝒱 ρ)
      | coh 𝒰 h𝒰 c₁ c₂ hrel =>
        obtain ⟨α, hα⟩ := hrel
        refine cechClass_eq_of_rel 𝒰 h𝒰 ⟨{
          ev := fun i j _ a b => (α.ev i j a b)⁻¹
          ev_precomp := fun i j _ _ φ a b => by rw [map_inv, α.ev_precomp] }, fun i j k T a b d => ?_⟩
        letI : CommGroup ((contPresheaf X G).obj (op T)) :=
          { (inferInstance : Group _) with mul_comm := contPresheaf_comm _ }
        change (c₂.ev i j k a b d)⁻¹ =
          (c₁.ev i j k a b d)⁻¹ * ((α.ev i j a b)⁻¹ * (α.ev j k b d)⁻¹ * ((α.ev i k a d)⁻¹)⁻¹)
        rw [hα i j k a b d, mul_inv, mul_inv, mul_inv, inv_inv])
  mul_assoc a b d := by
    induction a using Quot.ind with | mk x =>
    induction b using Quot.ind with | mk y =>
    induction d using Quot.ind with | mk z =>
    erw [cechClass_eq_iff_open (contPresheaf_comm (X := X))]
    let 𝒲 := Cover.inter (Cover.inter x.cov y.cov) z.cov
    have h𝒲 : IsOpenCover X 𝒲 := isOpenCover_inter (isOpenCover_inter x.adm y.adm) z.adm
    let ρ₂ : 𝒲.Refines (Cover.inter x.cov (Cover.inter y.cov z.cov)) :=
      { r := fun p => (p.1.1, (p.1.2, p.2))
        f := fun _ => homOfLE (le_inf (inf_le_left.trans inf_le_left)
          (le_inf (inf_le_left.trans inf_le_right) inf_le_right))
        w := fun _ => Subsingleton.elim _ _ }
    refine ⟨𝒲, h𝒲, Cover.Refines.id 𝒲, ρ₂, ⟨1, fun i j k T u v w => ?_⟩⟩
    change _ * (_ * _) = ((_ * _) * _) * (1 * 1 * 1⁻¹)
    rw [inv_one, mul_one, mul_one, mul_one, mul_assoc]
    rfl
  one_mul a := by
    induction a using Quot.ind with | mk x =>
    erw [cechClass_eq_iff_open (contPresheaf_comm (X := X))]
    let ρ₁ : x.cov.Refines (Cover.inter (topOpenCover X) x.cov) :=
      { r := fun i => (PUnit.unit, i)
        f := fun _ => homOfLE (le_inf le_top le_rfl)
        w := fun _ => Subsingleton.elim _ _ }
    refine ⟨x.cov, x.adm, ρ₁, Cover.Refines.id x.cov, ⟨1, fun i j k T u v w => ?_⟩⟩
    change x.c.ev i j k u v w = (1 * x.c.ev i j k _ _ _) * (1 * 1 * 1⁻¹)
    rw [inv_one, mul_one, mul_one, mul_one, one_mul]
    rfl
  mul_one a := by
    induction a using Quot.ind with | mk x =>
    erw [cechClass_eq_iff_open (contPresheaf_comm (X := X))]
    let ρ₁ : x.cov.Refines (Cover.inter x.cov (topOpenCover X)) :=
      { r := fun i => (i, PUnit.unit)
        f := fun _ => homOfLE (le_inf le_rfl le_top)
        w := fun _ => Subsingleton.elim _ _ }
    refine ⟨x.cov, x.adm, ρ₁, Cover.Refines.id x.cov, ⟨1, fun i j k T u v w => ?_⟩⟩
    change x.c.ev i j k u v w = (x.c.ev i j k _ _ _ * 1) * (1 * 1 * 1⁻¹)
    rw [inv_one, mul_one, mul_one, mul_one, mul_one]
    rfl
  inv_mul_cancel a := by
    induction a using Quot.ind with | mk x =>
    erw [cechClass_eq_iff_open (contPresheaf_comm (X := X))]
    let ρ₁ : x.cov.Refines (Cover.inter x.cov x.cov) :=
      { r := fun i => (i, i)
        f := fun _ => homOfLE (le_inf le_rfl le_rfl)
        w := fun _ => Subsingleton.elim _ _ }
    let ρ₂ : x.cov.Refines (topOpenCover X) :=
      { r := fun _ => PUnit.unit
        f := fun _ => homOfLE le_top
        w := fun _ => Subsingleton.elim _ _ }
    refine ⟨x.cov, x.adm, ρ₁, ρ₂, ⟨1, fun i j k T u v w => ?_⟩⟩
    change 1 = ((x.c.ev i j k u v w)⁻¹ * x.c.ev i j k u v w) * (1 * 1 * 1⁻¹)
    rw [inv_one, mul_one, mul_one, mul_one, inv_mul_cancel]
  mul_comm a b := by
    induction a using Quot.ind with | mk x =>
    induction b using Quot.ind with | mk y =>
    erw [cechClass_eq_iff_open (contPresheaf_comm (X := X))]
    let 𝒲 := Cover.inter x.cov y.cov
    let ρ₂ : 𝒲.Refines (Cover.inter y.cov x.cov) :=
      { r := fun p => (p.2, p.1)
        f := fun _ => homOfLE (le_inf inf_le_right inf_le_left)
        w := fun _ => Subsingleton.elim _ _ }
    refine ⟨𝒲, isOpenCover_inter x.adm y.adm, Cover.Refines.id 𝒲, ρ₂, ⟨1, fun i j k T u v w => ?_⟩⟩
    change y.c.ev i.2 j.2 k.2 _ _ _ * x.c.ev i.1 j.1 k.1 _ _ _ =
      (x.c.ev i.1 j.1 k.1 _ _ _ * y.c.ev i.2 j.2 k.2 _ _ _) * (1 * 1 * 1⁻¹)
    rw [inv_one, mul_one, mul_one, mul_one]
    exact contPresheaf_comm (op T) _ _

theorem cechClass_mul_same_cover {G : Type} [TopologicalSpace G] [CommGroup G]
    [IsTopologicalGroup G] (𝒰 : Cover.{0} (⊤ : Opens X)) (h𝒰 : IsOpenCover X 𝒰)
    (c₁ c₂ : TwoCocycle 𝒰.obj (contPresheaf X G)) :
    cechClass (Cov := IsOpenCover X) 𝒰 h𝒰 (mulTwoCocycle (contPresheaf_comm (X := X)) c₁ c₂) =
      cechClass 𝒰 h𝒰 c₁ * cechClass 𝒰 h𝒰 c₂ := by
  change cechClass 𝒰 h𝒰 _ =
    cechClass (Cover.inter 𝒰 𝒰) (isOpenCover_inter h𝒰 h𝒰) _
  rw [cechClass_eq_iff_open (contPresheaf_comm (X := X))]
  let ρ : 𝒰.Refines (Cover.inter 𝒰 𝒰) :=
    { r := fun i => (i, i)
      f := fun _ => homOfLE (le_inf le_rfl le_rfl)
      w := fun _ => Subsingleton.elim _ _ }
  exact ⟨𝒰, h𝒰, Cover.Refines.id 𝒰, ρ,
    (TwoCocycle.equivalence_rel (contPresheaf_comm (X := X))).refl _⟩

end OpenColimitGroups

/-! ## §2. Sheaf-Torsor Classification `cechH1EquivSheafTorsor` -/

section SheafTorsorClassification

variable (X : Type) [TopologicalSpace X]
variable (G : Type) [TopologicalSpace G] [Group G] [IsTopologicalGroup G]

/-- Shorthand for multiplicative `C(-, G)`-torsor sheaves on `Opens X`. -/
abbrev ContMulSheafTorsor : Type 1 :=
  MulSheafTorsor (Opens.grothendieckTopology X) (contPresheaf X G ⋙ forget GrpCat)

/-- `C(-, G)`-equivariant isomorphism relation on `ContMulSheafTorsor X G` over `⊤ : Opens X`
(recall every `C(-, G)`-equivariant morphism of torsors is an isomorphism by
`StackGerbe.isIso_of_equivariantHom_torsor`). -/
def SheafTorsorIsoRel (P Q : ContMulSheafTorsor X G) : Prop :=
  Nonempty ((equivariantHom P.torsor.action Q.torsor.action).obj (op (⊤ : Opens X)))

theorem sheafTorsorIsoRel_equivalence : Equivalence (SheafTorsorIsoRel X G) where
  refl P := ⟨⟨𝟙 _, id_mem_equivariantHom P.torsor.action (op (⊤ : Opens X))⟩⟩
  symm := fun {P Q} ⟨φ⟩ => by
    haveI : IsIso φ.1 := isIso_of_equivariantHom_torsor (Opens.grothendieckTopology X)
      P.torsor Q.torsor φ
    exact ⟨⟨inv φ.1, inv_mem_equivariantHom φ⟩⟩
  trans := fun ⟨φ⟩ ⟨ψ⟩ => ⟨⟨φ.1 ≫ ψ.1, comp_mem_equivariantHom φ ψ⟩⟩

/-- Setoid of `C(-, G)`-equivariant isomorphism on `ContMulSheafTorsor X G`. -/
def sheafTorsorIsoSetoid : Setoid (ContMulSheafTorsor X G) where
  r := SheafTorsorIsoRel X G
  iseqv := sheafTorsorIsoRel_equivalence X G

/-- **Set of isomorphism classes of `C(-, G)`-torsor sheaves (`SheafTorsorIsoClass X G`).** -/
def SheafTorsorIsoClass : Type 1 :=
  Quotient (sheafTorsorIsoSetoid X G)

variable {X G}

/-- Any natural transformation `η : P.carrier ⟶ Q.carrier` that is sectionwise `C(-, G)`-equivariant
induces `SheafTorsorIsoRel X G P Q`. -/
theorem sheafTorsorIsoRel_of_natTrans {P Q : ContMulSheafTorsor X G}
    (η : P.carrier ⟶ Q.carrier)
    (hη : ∀ (V : Opens X) (a : (contPresheaf X G ⋙ forget GrpCat).obj (op V))
      (p : P.carrier.obj (op V)),
      η.app (op V) (P.torsor.action.smul (op V) a p) =
        Q.torsor.action.smul (op V) a (η.app (op V) p)) :
    SheafTorsorIsoRel X G P Q :=
  ⟨⟨Functor.whiskerLeft (Over.forget (⊤ : Opens X)).op η,
    fun Y a p => hη Y.unop.left a p⟩⟩

/-- Every `P : ContMulSheafTorsor X G` with sections `s` over an open cover `(𝒰, h𝒰)` is
`C(-, G)`-equivariantly isomorphic to `contTorsor h𝒰 (toOneCocycle (transition P s))`. -/
theorem sheafTorsorIsoRel_descent (P : ContMulSheafTorsor X G)
    {𝒰 : Cover.{0} (⊤ : Opens X)} (h𝒰 : IsOpenCover X 𝒰)
    (s : ∀ i : 𝒰.ι, P.carrier.obj (op (𝒰.obj i))) :
    SheafTorsorIsoRel X G P (contTorsor h𝒰 (toOneCocycle (transition P s))) := by
  refine sheafTorsorIsoRel_of_natTrans
    (descentIso P s (isPresheafOfGroups_forget _) (sieve_ofObjects_mem h𝒰)).hom ?_
  intro V a p
  exact descentMap_smul P s (isPresheafOfGroups_forget _) a p


end SheafTorsorClassification
end CentralExtension.Cech
