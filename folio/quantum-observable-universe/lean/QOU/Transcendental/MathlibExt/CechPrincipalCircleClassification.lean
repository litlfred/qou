/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.CechChernRefinementIndep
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

/-- Transition cocycle of the canonical sections `cocycleSection` of `contTorsor h𝒰 γ` recovers `γ`. -/
theorem toOneCocycle_transition_cocycleSection {𝒰 : Cover.{0} (⊤ : Opens X)}
    (h𝒰 : IsOpenCover X 𝒰) (γ : PresheafOfGroups.OneCocycle (contPresheaf X G) 𝒰.obj) :
    toOneCocycle (transition (contTorsor h𝒰 γ) (cocycleSection (ofOneCocycle γ))) = γ := by
  apply oneCocycle_ext'
  ext i j V a b
  exact torsorQuot_eq (contTorsor h𝒰 γ)
    (contTorsor_transition h𝒰 γ i j a b).symm

/-- Given an `A`-equivariant morphism `φ : P|_{⊤} ⟶ Q|_{⊤}` and trivializing sections `(𝒰₁, s₁)` of
`P` and `(𝒰₂, s₂)` of `Q`, their transition cocycles represent the exact same class in `CechH1`. -/
theorem cechH1Class_transition_eq_of_equivariantHom
    {P Q : ContMulSheafTorsor X G}
    (φ : (equivariantHom P.torsor.action Q.torsor.action).obj (op (⊤ : Opens X)))
    {𝒰₁ : Cover.{0} (⊤ : Opens X)} (h₁ : IsOpenCover X 𝒰₁)
    (s₁ : ∀ i : 𝒰₁.ι, P.carrier.obj (op (𝒰₁.obj i)))
    {𝒰₂ : Cover.{0} (⊤ : Opens X)} (h₂ : IsOpenCover X 𝒰₂)
    (s₂ : ∀ j : 𝒰₂.ι, Q.carrier.obj (op (𝒰₂.obj j))) :
    cechH1Class (Cov := IsOpenCover X) 𝒰₁ h₁ (toOneCocycle (transition P s₁)) =
      cechH1Class 𝒰₂ h₂ (toOneCocycle (transition Q s₂)) := by
  rw [cechH1Class_eq_iff]
  let 𝒲 := Cover.inter 𝒰₁ 𝒰₂
  have h𝒲 : IsOpenCover X 𝒲 := isOpenCover_inter h₁ h₂
  let σ₁ := Cover.interLeft 𝒰₁ 𝒰₂
  let σ₂ := Cover.interRight 𝒰₁ 𝒰₂
  let φV : ∀ V : Opens X, P.carrier.obj (op V) → Q.carrier.obj (op V) := fun V =>
    φ.1.app (op (Over.mk (homOfLE le_top : V ⟶ ⊤)))
  have hφ_nat : ∀ {V' V : Opens X} (k : V' ⟶ V) (p : P.carrier.obj (op V)),
      φV V' (P.carrier.map k.op p) = Q.carrier.map k.op (φV V p) := by
    intro V' V k p
    exact ConcreteCategory.congr_hom (φ.1.naturality (Over.homMk k (Subsingleton.elim _ _) :
      Over.mk (homOfLE le_top : V' ⟶ ⊤) ⟶ Over.mk (homOfLE le_top : V ⟶ ⊤)).op) p
  have hφ_smul : ∀ (V : Opens X) (a : (contPresheaf X G ⋙ forget GrpCat).obj (op V))
      (p : P.carrier.obj (op V)),
      φV V (P.torsor.action.smul (op V) a p) = Q.torsor.action.smul (op V) a (φV V p) :=
    fun V a p => φ.2 (op (Over.mk (homOfLE le_top : V ⟶ ⊤))) a p
  -- Flip symmetry: show `OneCocycleRel (pull σ₂ (transition Q s₂)) (pull σ₁ (transition P s₁))`,
  -- then apply `oneCocycleRel_symm`!
  refine ⟨𝒲, h𝒲, σ₁, σ₂, oneCocycleRel_symm ?_⟩
  let g : ∀ p : 𝒲.ι, (contPresheaf X G).obj (op (𝒲.obj p)) := fun p =>
    torsorQuot Q (Q.carrier.map (σ₂.f p).op (s₂ p.2))
      (φV (𝒲.obj p) (P.carrier.map (σ₁.f p).op (s₁ p.1)))
  refine ⟨g, fun p q T a b => ?_⟩
  -- Need: `(transition P s₁).ev p.1 q.1 (a ≫ σ₁.f p) (b ≫ σ₁.f q) =
  --        a^* (g p) * (transition Q s₂).ev p.2 q.2 (a ≫ σ₂.f p) (b ≫ σ₂.f q) * (b^* (g q))⁻¹`
  -- Wait: check action! Let `u = φV T (P.map (a ≫ σ₁.f p) (s₁ p.1))` and `v = φV T (P.map (b ≫ σ₁.f q) (s₁ q.1))`.
  -- By `transition_spec P s₁` + `hφ_smul`, `Q.smul (trans_P) v = u`!
  -- Also `v = a_Q? No: v = Q.map b (φV (𝒲 q) (P.map (σ₁.f q) (s₁ q.1))) = Q.smul (b^* (g q)) (Q.map (b ≫ σ₂.f q) (s₂ q.2))`!
  -- And `u = Q.smul (a^* (g p)) (Q.map (a ≫ σ₂.f p) (s₂ p.2)) = Q.smul (a^* (g p) * trans_Q) (Q.map (b ≫ σ₂.f q) (s₂ q.2))`!
  -- Comparing actions on `Q.map (b ≫ σ₂.f q) (s₂ q.2)`:
  -- `trans_P * b^* (g q) = a^* (g p) * trans_Q`, so `trans_P = a^* (g p) * trans_Q * (b^* (g q))⁻¹`!
  let baseQ : Q.carrier.obj (op T) := Q.carrier.map (b ≫ σ₂.f q).op (s₂ q.2)
  have hact_eq :
      Q.torsor.action.smul (op T)
        ((pullOneCocycle 𝒰₁.obj σ₁.r σ₁.f (toOneCocycle (transition P s₁))).ev p q a b *
          (contPresheaf X G).map b.op (g q))
        baseQ =
      Q.torsor.action.smul (op T)
        ((contPresheaf X G).map a.op (g p) *
          (pullOneCocycle 𝒰₂.obj σ₂.r σ₂.f (toOneCocycle (transition Q s₂))).ev p q a b)
        baseQ := by
    rw [Q.isMulAction.mul_smul, Q.isMulAction.mul_smul]
    -- Simplify `b^* (g q) • baseQ`:
    have hgq : Q.torsor.action.smul (op T) ((contPresheaf X G).map b.op (g q)) baseQ =
        φV T (P.carrier.map (b ≫ σ₁.f q).op (s₁ q.1)) := by
      dsimp only [baseQ]
      rw [op_comp, Functor.map_comp, types_comp_apply]
      erw [← Q.torsor.action.map_smul b.op (g q) (Q.carrier.map (σ₂.f q).op (s₂ q.2))]
      rw [torsorQuot_spec Q, ← hφ_nat b, ← types_comp_apply, ← Functor.map_comp, ← op_comp]
    -- Simplify `trans_Q • baseQ`:
    have htrQ : Q.torsor.action.smul (op T)
        ((pullOneCocycle 𝒰₂.obj σ₂.r σ₂.f (toOneCocycle (transition Q s₂))).ev p q a b) baseQ =
        Q.carrier.map (a ≫ σ₂.f p).op (s₂ p.2) :=
      transition_spec Q s₂ p.2 q.2 (a ≫ σ₂.f p) (b ≫ σ₂.f q)
    rw [hgq, htrQ, ← hφ_smul T]
    erw [transition_spec P s₁ p.1 q.1 (a ≫ σ₁.f p) (b ≫ σ₁.f q)]
    simp only [op_comp, Functor.map_comp, types_comp_apply]
    erw [← Q.torsor.action.map_smul a.op (g p) (Q.carrier.map (σ₂.f p).op (s₂ p.2))]
    rw [torsorQuot_spec Q, ← hφ_nat a]
    all_goals rfl
  have heq_mul :
      (pullOneCocycle 𝒰₁.obj σ₁.r σ₁.f (toOneCocycle (transition P s₁))).ev p q a b *
        (contPresheaf X G).map b.op (g q) =
      (contPresheaf X G).map a.op (g p) *
        (pullOneCocycle 𝒰₂.obj σ₂.r σ₂.f (toOneCocycle (transition Q s₂))).ev p q a b := by
    let rhs := (contPresheaf X G).map a.op (g p) *
      (pullOneCocycle 𝒰₂.obj σ₂.r σ₂.f (toOneCocycle (transition Q s₂))).ev p q a b
    have h1 := torsorQuot_eq Q hact_eq
    have h2 : torsorQuot Q baseQ (Q.torsor.action.smul (op T) rhs baseQ) = rhs :=
      torsorQuot_eq Q rfl
    exact h1.symm.trans h2
  exact eq_mul_inv_of_mul_eq heq_mul

/-- **The cover of `X` by all local sections of `P`**: one member `V` for each pair `(V, s)` with `s`
a section of `P` over `V`. It is canonical: no section and no neighbourhood is chosen. -/
def torsorSectionCover (P : ContMulSheafTorsor X G) : Cover.{0} (⊤ : Opens X) where
  ι := Σ V : Opens X, P.carrier.obj (op V)
  obj i := i.1
  arr _ := homOfLE le_top

/-- The section cover covers `X`, because `P` is locally non-empty. -/
theorem isOpenCover_torsorSectionCover (P : ContMulSheafTorsor X G) :
    IsOpenCover X (torsorSectionCover P) := by
  intro x
  obtain ⟨V, _, ⟨s⟩, hx⟩ := P.torsor.locallyNonempty (⊤ : Opens X) x trivial
  exact ⟨⟨V, s⟩, hx⟩

/-- The tautological section of `P` over each member `(V, s)` of the section cover: `s` itself. -/
def torsorSectionSec (P : ContMulSheafTorsor X G) (i : (torsorSectionCover P).ι) :
    P.carrier.obj (op ((torsorSectionCover P).obj i)) :=
  i.2

/-- **Exact Bijection `cechH1EquivSheafTorsor` (`Bean qou-bvxd` 4c):**
for any topological space `X` and topological group `G`, the open-cover colimit
`CechH1 (contPresheaf X G) (IsOpenCover X)` is in canonical bijection with isomorphism classes of
multiplicative `C(-, G)`-torsor sheaves `SheafTorsorIsoClass X G`. -/
noncomputable def cechH1EquivSheafTorsor (X : Type) [TopologicalSpace X]
    (G : Type) [TopologicalSpace G] [Group G] [IsTopologicalGroup G] :
    CechH1 (contPresheaf X G) (IsOpenCover X) ≃ SheafTorsorIsoClass X G where
  toFun := Quot.lift
    (fun x => Quotient.mk (sheafTorsorIsoSetoid X G) (contTorsor x.adm x.c))
    (by
      intro x y hs
      apply Quotient.sound
      cases hs with
      | refine x 𝒱 h𝒱 ρ =>
        let P := contTorsor x.adm x.c
        let s' : ∀ j : 𝒱.ι, P.carrier.obj (op (𝒱.obj j)) := fun j =>
          P.carrier.map (ρ.f j).op (cocycleSection (ofOneCocycle x.c) (ρ.r j))
        have htr_eq : toOneCocycle (transition P s') = pullOneCocycle x.cov.obj ρ.r ρ.f x.c := by
          apply oneCocycle_ext'
          ext j j' V a b
          change (transition P s').ev j j' a b = x.c.ev (ρ.r j) (ρ.r j') (a ≫ ρ.f j) (b ≫ ρ.f j')
          apply torsorQuot_eq P
          dsimp only [s']
          rw [← types_comp_apply, ← Functor.map_comp, ← types_comp_apply, ← Functor.map_comp,
            ← op_comp, ← op_comp]
          exact (contTorsor_transition x.adm x.c (ρ.r j) (ρ.r j') (a ≫ ρ.f j) (b ≫ ρ.f j')).symm
        have hX := sheafTorsorIsoRel_descent P h𝒱 s'
        simp only [htr_eq] at hX
        exact hX
      | coh 𝒰 h𝒰 c₁ c₂ hrel =>
        obtain ⟨h, hh⟩ := hrel
        let P := contTorsor h𝒰 c₁
        let s' : ∀ i : 𝒰.ι, P.carrier.obj (op (𝒰.obj i)) := fun i =>
          P.torsor.action.smul (op (𝒰.obj i)) (h i) (cocycleSection (ofOneCocycle c₁) i)
        have htr_eq : toOneCocycle (transition P s') = c₂ := by
          apply oneCocycle_ext'
          ext i j V a b
          change (transition P s').ev i j a b = c₂.ev i j a b
          apply torsorQuot_eq P
          dsimp only [s']
          rw [P.torsor.action.map_smul, P.torsor.action.map_smul,
            ← P.isMulAction.mul_smul, hh i j a b]
          have hmul :
              ((contPresheaf X G).map a.op (h i) * c₁.ev i j a b *
                  ((contPresheaf X G).map b.op (h j))⁻¹) *
                (contPresheaf X G).map b.op (h j) =
              (contPresheaf X G).map a.op (h i) * c₁.ev i j a b := by
            group
          erw [hmul]
          rw [P.isMulAction.mul_smul, ← contTorsor_transition h𝒰 c₁ i j a b]
          exact rfl
        have hX := sheafTorsorIsoRel_descent P h𝒰 s'
        simp only [htr_eq] at hX
        exact hX)
  invFun := Quotient.lift
    (fun P => cechH1Class (torsorSectionCover P) (isOpenCover_torsorSectionCover P)
      (toOneCocycle (transition P (torsorSectionSec P))))
    (by
      rintro P Q ⟨φ⟩
      exact cechH1Class_transition_eq_of_equivariantHom φ
        (isOpenCover_torsorSectionCover P) (torsorSectionSec P)
        (isOpenCover_torsorSectionCover Q) (torsorSectionSec Q))
  left_inv := Quot.ind fun x => by
    let P := contTorsor x.adm x.c
    change cechH1Class (torsorSectionCover P) (isOpenCover_torsorSectionCover P)
      (toOneCocycle (transition P (torsorSectionSec P))) = cechH1Class x.cov x.adm x.c
    have hid : (equivariantHom P.torsor.action P.torsor.action).obj (op (⊤ : Opens X)) :=
      ⟨𝟙 _, id_mem_equivariantHom P.torsor.action (op (⊤ : Opens X))⟩
    have heq := cechH1Class_transition_eq_of_equivariantHom hid
      (isOpenCover_torsorSectionCover P) (torsorSectionSec P)
      x.adm (cocycleSection (ofOneCocycle x.c))
    rwa [toOneCocycle_transition_cocycleSection x.adm x.c] at heq
  right_inv := fun q => Quotient.inductionOn q fun P => by
    symm
    apply Quotient.sound
    exact sheafTorsorIsoRel_descent P (isOpenCover_torsorSectionCover P) (torsorSectionSec P)

end SheafTorsorClassification

/-! ## §3. The paracompact Čech first Chern class, choice-free

On a paracompact Hausdorff space every `U(1)` 1-cocycle has a real lift on an open refinement,
and every such lift computes the same class in `Ȟ²(X; C(-, ℤ))` (`exists_unique_cechChern`). The
Chern class is stated here as that functional relation, `IsChernOf x c` on cocycles and
`IsChernClass z c` on `Ȟ¹`, with existence and uniqueness, multiplicativity and exactness. No
value is extracted from the `∃!`: a Lean function `Ȟ¹ → Ȟ²` would need `Classical.choose` on it,
and nothing downstream needs one. Every proof below obtains a lift from an existence statement
and computes with it. -/

section ParacompactChernHom

variable (X : Type) [TopologicalSpace X] [ParacompactSpace X] [T2Space X]

/-- **`c` is the Čech first Chern class of the `U(1)` cocycle `x`**: every real lift of `x` on an
open refinement computes `c`. -/
def IsChernOf (x : CoverOneCocycle (contPresheaf X _root_.Circle) (IsOpenCover X))
    (c : CechH2 (contPresheaf X (Multiplicative ℤ)) (IsOpenCover X)) : Prop :=
  ∀ (𝒱 : Cover.{0} (⊤ : Opens X)) (h𝒱 : IsOpenCover X 𝒱) (ρ : 𝒱.Refines x.cov)
    (ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) 𝒱.obj)
    (hξ : IsRealLift (pullOneCocycle x.cov.obj ρ.r ρ.f x.c) ξ),
    c = cechChern 𝒱 h𝒱 _ ξ hξ

/-- Every `U(1)` cocycle on a paracompact Hausdorff space has a real lift on an open refinement. -/
theorem exists_realLift (x : CoverOneCocycle (contPresheaf X _root_.Circle) (IsOpenCover X)) :
    ∃ (𝒱 : Cover.{0} (⊤ : Opens X)) (_ : IsOpenCover X 𝒱) (ρ : 𝒱.Refines x.cov)
      (ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) 𝒱.obj),
      IsRealLift (pullOneCocycle x.cov.obj ρ.r ρ.f x.c) ξ := by
  obtain ⟨_, h, _⟩ := exists_unique_cechChern x.cov x.adm x.c
  exact h

/-- **One lift decides the class**: the class computed by any single real lift is the Chern class. -/
theorem isChernOf_of_lift (x : CoverOneCocycle (contPresheaf X _root_.Circle) (IsOpenCover X))
    {𝒱 : Cover.{0} (⊤ : Opens X)} (h𝒱 : IsOpenCover X 𝒱) (ρ : 𝒱.Refines x.cov)
    (ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) 𝒱.obj)
    (hξ : IsRealLift (pullOneCocycle x.cov.obj ρ.r ρ.f x.c) ξ)
    {c : CechH2 (contPresheaf X (Multiplicative ℤ)) (IsOpenCover X)}
    (hc : c = cechChern 𝒱 h𝒱 _ ξ hξ) : IsChernOf X x c := by
  obtain ⟨d, -, hd⟩ := exists_unique_cechChern x.cov x.adm x.c
  intro 𝒲 h𝒲 σ η hη
  rw [hc, hd 𝒱 h𝒱 ρ ξ hξ, hd 𝒲 h𝒲 σ η hη]

/-- **The Chern class is invariant under the colimit steps** (refinement and gauge change). -/
theorem isChernOf_step
    {x y : CoverOneCocycle (contPresheaf X _root_.Circle) (IsOpenCover X)}
    (hs : CoverOneCocycle.Step x y)
    {c d : CechH2 (contPresheaf X (Multiplicative ℤ)) (IsOpenCover X)}
    (hc : IsChernOf X x c) (hd : IsChernOf X y d) : c = d := by
  cases hs with
  | refine x 𝒱 h𝒱 ρ =>
    obtain ⟨𝒲, h𝒲, σ, ξ, hξ⟩ := exists_realLift X ⟨𝒱, h𝒱, pullOneCocycle x.cov.obj ρ.r ρ.f x.c⟩
    have hξ_comp : IsRealLift (pullOneCocycle x.cov.obj (σ.comp ρ).r (σ.comp ρ).f x.c) ξ := hξ
    rw [hc 𝒲 h𝒲 (σ.comp ρ) ξ hξ_comp, hd 𝒲 h𝒲 σ ξ hξ]
    rfl
  | coh 𝒰 h𝒰 c₁ c₂ hrel =>
    obtain ⟨h, hh⟩ := hrel
    obtain ⟨𝒱, h𝒱, ρ, ξ₁, hξ₁⟩ := exists_realLift X ⟨𝒰, h𝒰, c₁⟩
    let h_pull : ∀ j : 𝒱.ι, (contPresheaf X _root_.Circle).obj (op (𝒱.obj j)) := fun j =>
      (contPresheaf X _root_.Circle).map (ρ.f j).op (h (ρ.r j))
    obtain ⟨N, P, g, s, hN, hs_log⟩ := exists_refinement_gaugeLift (W := 𝒱.obj) h𝒱 h_pull
    let 𝒩 : Cover.{0} (⊤ : Opens X) := ⟨X, N, fun _ => homOfLE le_top⟩
    have h𝒩 : IsOpenCover X 𝒩 := fun x => ⟨x, hN x⟩
    let τ : 𝒩.Refines 𝒱 := ⟨P, g, fun _ => Subsingleton.elim _ _⟩
    let ξ₁' : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) 𝒩.obj :=
      pullOneCochain 𝒱.obj P g ξ₁
    have hξ₁' : IsRealLift (pullOneCocycle 𝒰.obj (τ.comp ρ).r (τ.comp ρ).f c₁) ξ₁' :=
      fun p q _ a b => hξ₁ (P p) (P q) (a ≫ g p) (b ≫ g q)
    have hconj : ∀ (p q : 𝒩.ι) ⦃T : Opens X⦄ (a : T ⟶ 𝒩.obj p) (b : T ⟶ 𝒩.obj q),
        (pullOneCocycle 𝒰.obj (τ.comp ρ).r (τ.comp ρ).f c₂).ev p q a b =
          (expExtension X).π.app (op T) ((contPresheaf X (Multiplicative ℝ)).map a.op (s p)) *
            (pullOneCocycle 𝒰.obj (τ.comp ρ).r (τ.comp ρ).f c₁).ev p q a b *
            ((expExtension X).π.app (op T)
              ((contPresheaf X (Multiplicative ℝ)).map b.op (s q)))⁻¹ := by
      intro p q T a b
      rw [NatTrans.naturality_apply, NatTrans.naturality_apply, hs_log p, hs_log q]
      dsimp only [h_pull]
      rw [← ConcreteCategory.comp_apply, ← ConcreteCategory.comp_apply,
        ← Functor.map_comp, ← Functor.map_comp, ← op_comp, ← op_comp,
        ← ConcreteCategory.comp_apply, ← ConcreteCategory.comp_apply,
        ← Functor.map_comp, ← Functor.map_comp, ← op_comp, ← op_comp]
      exact hh (ρ.r (P p)) (ρ.r (P q)) ((a ≫ g p) ≫ ρ.f (P p)) ((b ≫ g q) ≫ ρ.f (P q))
    let ξ₂' := conjLift ξ₁' s
    have hξ₂' : IsRealLift (pullOneCocycle 𝒰.obj (τ.comp ρ).r (τ.comp ρ).f c₂) ξ₂' :=
      isRealLift_conjLift _ ξ₁' hξ₁' s _ hconj
    rw [hc 𝒩 h𝒩 (τ.comp ρ) ξ₁' hξ₁', hd 𝒩 h𝒩 (τ.comp ρ) ξ₂' hξ₂',
      cechChern_eq_toCech, cechChern_eq_toCech]
    exact (congrArg (H2.toCech 𝒩 h𝒩) (chernH2_conj _ ξ₁' hξ₁' s _ hconj ξ₂' hξ₂')).symm

/-- **`c` is the Čech first Chern class of the class `z ∈ Ȟ¹(X; U(1))`**: the relation
`IsChernOf` descends to the colimit, because it is invariant under the colimit steps. -/
def IsChernClass (z : CechH1 (contPresheaf X _root_.Circle) (IsOpenCover X))
    (c : CechH2 (contPresheaf X (Multiplicative ℤ)) (IsOpenCover X)) : Prop :=
  Quot.lift (fun x => IsChernOf X x c) (fun x y hs => by
    obtain ⟨cx, -, hcx⟩ := exists_unique_cechChern x.cov x.adm x.c
    obtain ⟨cy, -, hcy⟩ := exists_unique_cechChern y.cov y.adm y.c
    have hx : IsChernOf X x cx := fun 𝒱 h𝒱 ρ ξ hξ => (hcx 𝒱 h𝒱 ρ ξ hξ).symm
    have hy : IsChernOf X y cy := fun 𝒱 h𝒱 ρ ξ hξ => (hcy 𝒱 h𝒱 ρ ξ hξ).symm
    have hxy : cx = cy := isChernOf_step X hs hx hy
    refine propext ⟨fun h => ?_, fun h => ?_⟩
    · obtain ⟨𝒱, h𝒱, ρ, ξ, hξ⟩ := exists_realLift X x
      have : c = cx := (h 𝒱 h𝒱 ρ ξ hξ).trans (hx 𝒱 h𝒱 ρ ξ hξ).symm
      rw [this, hxy]; exact hy
    · obtain ⟨𝒱, h𝒱, ρ, ξ, hξ⟩ := exists_realLift X y
      have : c = cy := (h 𝒱 h𝒱 ρ ξ hξ).trans (hy 𝒱 h𝒱 ρ ξ hξ).symm
      rw [this, ← hxy]; exact hx) z

/-- **The paracompact Čech first Chern class is a group homomorphism `Ȟ¹(X; U(1)) → Ȟ²(X; ℤ)`**,
stated as a relation: every class has exactly one Chern class, the unit class has Chern class
`1`, and Chern classes multiply. -/
theorem isChernClass_hom :
    (∀ z, ∃! c, IsChernClass X z c) ∧ IsChernClass X 1 1 ∧
      ∀ z w c d, IsChernClass X z c → IsChernClass X w d → IsChernClass X (z * w) (c * d) := by
  refine ⟨fun z => ?_, ?_, fun z w c d => ?_⟩
  · induction z using Quot.ind with
    | mk x =>
      obtain ⟨c, -, hc⟩ := exists_unique_cechChern x.cov x.adm x.c
      obtain ⟨𝒱, h𝒱, ρ, ξ, hξ⟩ := exists_realLift X x
      refine ⟨c, fun 𝒲 h𝒲 σ η hη => (hc 𝒲 h𝒲 σ η hη).symm, fun d hd => ?_⟩
      exact (hd 𝒱 h𝒱 ρ ξ hξ).trans (hc 𝒱 h𝒱 ρ ξ hξ)
  · let 𝒰₀ := topOpenCover X
    have h𝒰₀ : IsOpenCover X 𝒰₀ := isOpenCover_topOpenCover X
    let η₀ : PresheafOfGroups.OneCocycle (contPresheaf X (Multiplicative ℝ)) 𝒰₀.obj :=
      oneOneCocycle 𝒰₀.obj (contPresheaf X (Multiplicative ℝ))
    have hξ₀ : IsRealLift
        (pullOneCocycle 𝒰₀.obj (Cover.Refines.id 𝒰₀).r (Cover.Refines.id 𝒰₀).f
          (oneOneCocycle 𝒰₀.obj (contPresheaf X _root_.Circle)))
        η₀.toOneCochain := fun _ _ _ _ _ => map_one _
    have htriv : cechChern 𝒰₀ h𝒰₀ _ η₀.toOneCochain hξ₀ = cechClass 𝒰₀ h𝒰₀ TwoCocycle.one :=
      (cechChern_eq_one_iff 𝒰₀ h𝒰₀ _ η₀.toOneCochain hξ₀).mpr
        ⟨𝒰₀, h𝒰₀, Cover.Refines.id 𝒰₀, η₀, hξ₀⟩
    exact isChernOf_of_lift X ⟨𝒰₀, h𝒰₀, oneOneCocycle 𝒰₀.obj (contPresheaf X _root_.Circle)⟩
      h𝒰₀ (Cover.Refines.id 𝒰₀) η₀.toOneCochain hξ₀
      (htriv.trans (cechClass_one_eq_one_open 𝒰₀ h𝒰₀)).symm
  · induction z using Quot.ind with | mk x =>
    induction w using Quot.ind with | mk y =>
    intro hc hd
    obtain ⟨𝒱₁, h₁, ρ₁, ξ₁, hξ₁⟩ := exists_realLift X x
    obtain ⟨𝒱₂, h₂, ρ₂, ξ₂, hξ₂⟩ := exists_realLift X y
    let 𝒲 := Cover.inter 𝒱₁ 𝒱₂
    have h𝒲 : IsOpenCover X 𝒲 := isOpenCover_inter h₁ h₂
    let σ₁ := Cover.interLeft 𝒱₁ 𝒱₂
    let σ₂ := Cover.interRight 𝒱₁ 𝒱₂
    let m := mulCoverOneCocycle (contPresheaf_comm (X := X)) x y
    let τ : 𝒲.Refines m.cov :=
      { r := fun p => (ρ₁.r p.1, ρ₂.r p.2)
        f := fun p => homOfLE (inf_le_inf (leOfHom (ρ₁.f p.1)) (leOfHom (ρ₂.f p.2)))
        w := fun _ => Subsingleton.elim _ _ }
    let ξ₁_W := pullOneCochain 𝒱₁.obj σ₁.r σ₁.f ξ₁
    let ξ₂_W := pullOneCochain 𝒱₂.obj σ₂.r σ₂.f ξ₂
    have hξ₁_W : IsRealLift (pullOneCocycle x.cov.obj (σ₁.comp ρ₁).r (σ₁.comp ρ₁).f x.c) ξ₁_W :=
      fun p q _ u v => hξ₁ p.1 q.1 (u ≫ σ₁.f p) (v ≫ σ₁.f q)
    have hξ₂_W : IsRealLift (pullOneCocycle y.cov.obj (σ₂.comp ρ₂).r (σ₂.comp ρ₂).f y.c) ξ₂_W :=
      fun p q _ u v => hξ₂ p.2 q.2 (u ≫ σ₂.f p) (v ≫ σ₂.f q)
    have hξ_prod : IsRealLift (pullOneCocycle m.cov.obj τ.r τ.f m.c) (ξ₁_W * ξ₂_W) := by
      intro p q T u v
      change (expExtension X).π.app (op T) (ξ₁_W.ev p q u v * ξ₂_W.ev p q u v) =
        x.c.ev (ρ₁.r p.1) (ρ₁.r q.1) _ _ * y.c.ev (ρ₂.r p.2) (ρ₂.r q.2) _ _
      rw [map_mul]
      exact congrArg₂ (· * ·) (hξ₁_W p q u v) (hξ₂_W p q u v)
    have hcoc_eq :
        chernCocycle (pullOneCocycle m.cov.obj τ.r τ.f m.c) (ξ₁_W * ξ₂_W) hξ_prod =
          mulTwoCocycle (contPresheaf_comm (X := X))
            (chernCocycle (pullOneCocycle x.cov.obj (σ₁.comp ρ₁).r (σ₁.comp ρ₁).f x.c) ξ₁_W hξ₁_W)
            (chernCocycle (pullOneCocycle y.cov.obj (σ₂.comp ρ₂).r (σ₂.comp ρ₂).f y.c) ξ₂_W hξ₂_W) := by
      apply twoCocycle_ext'
      intro p q k T u v w
      exact chernClass_mul
        (pullOneCocycle x.cov.obj (σ₁.comp ρ₁).r (σ₁.comp ρ₁).f x.c) ξ₁_W hξ₁_W
        (pullOneCocycle y.cov.obj (σ₂.comp ρ₂).r (σ₂.comp ρ₂).f y.c) ξ₂_W hξ₂_W
        p q k u v w
    refine isChernOf_of_lift X m h𝒲 τ (ξ₁_W * ξ₂_W) hξ_prod ?_
    rw [hc 𝒲 h𝒲 (σ₁.comp ρ₁) ξ₁_W hξ₁_W, hd 𝒲 h𝒲 (σ₂.comp ρ₂) ξ₂_W hξ₂_W]
    change cechClass 𝒲 h𝒲 (chernCocycle _ _ _) * cechClass 𝒲 h𝒲 (chernCocycle _ _ _) =
      cechClass 𝒲 h𝒲 (chernCocycle _ _ _)
    rw [hcoc_eq]
    exact (cechClass_mul_same_cover 𝒲 h𝒲 _ _).symm

/-- **Exactness of the paracompact Čech first Chern class**: a class `z ∈ Ȟ¹(X; U(1))` has trivial
Chern class if and only if it lifts along `(expExtension X).π` to `Ȟ¹(X; ℝ)`. -/
theorem isChernClass_one_iff
    (z : CechH1 (contPresheaf X _root_.Circle) (IsOpenCover X)) :
    IsChernClass X z 1 ↔
      ∃ w : CechH1 (contPresheaf X (Multiplicative ℝ)) (IsOpenCover X),
        CechH1.map (expExtension X).π w = z := by
  induction z using Quot.ind with
  | mk x =>
    obtain ⟨𝒱, h𝒱, ρ, ξ, hξ⟩ := exists_realLift X x
    constructor
    · intro h
      have h1 : cechChern 𝒱 h𝒱 _ ξ hξ = cechClass 𝒱 h𝒱 TwoCocycle.one :=
        (h 𝒱 h𝒱 ρ ξ hξ).symm.trans (cechClass_one_eq_one_open 𝒱 h𝒱).symm
      obtain ⟨𝒲, h𝒲, σ, η, hη⟩ := (cechChern_eq_one_iff 𝒱 h𝒱 _ ξ hξ).mp h1
      refine ⟨cechH1Class 𝒲 h𝒲 η, ?_⟩
      rw [CechH1.map_cechH1Class]
      have hmap_eq : mapOneCocycle (expExtension X).π η =
          pullOneCocycle x.cov.obj (σ.comp ρ).r (σ.comp ρ).f x.c := by
        apply oneCocycle_ext'
        ext j j' T a b
        exact hη j j' a b
      rw [hmap_eq]
      exact cechH1Class_pull x.cov 𝒲 x.adm h𝒲 (σ.comp ρ) x.c
    · rintro ⟨w, hw⟩
      induction w using Quot.ind with
      | mk r =>
        rcases r with ⟨𝒰_r, h_r, c_r⟩
        change CechH1.map (expExtension X).π (cechH1Class 𝒰_r h_r c_r) = _ at hw
        rw [CechH1.map_cechH1Class] at hw
        have hr_lift : IsRealLift
            (pullOneCocycle 𝒰_r.obj (Cover.Refines.id 𝒰_r).r (Cover.Refines.id 𝒰_r).f
              (mapOneCocycle (expExtension X).π c_r))
            c_r.toOneCochain := fun _ _ _ _ _ => rfl
        have h1 : cechChern 𝒰_r h_r _ c_r.toOneCochain hr_lift =
            cechClass 𝒰_r h_r TwoCocycle.one :=
          (cechChern_eq_one_iff 𝒰_r h_r _ c_r.toOneCochain hr_lift).mpr
            ⟨𝒰_r, h_r, Cover.Refines.id 𝒰_r, c_r, hr_lift⟩
        have hr : IsChernClass X (cechH1Class 𝒰_r h_r (mapOneCocycle (expExtension X).π c_r)) 1 :=
          isChernOf_of_lift X ⟨𝒰_r, h_r, mapOneCocycle (expExtension X).π c_r⟩ h_r
            (Cover.Refines.id 𝒰_r) c_r.toOneCochain hr_lift
            ((h1.trans (cechClass_one_eq_one_open 𝒰_r h_r)).symm)
        rw [hw] at hr
        exact hr

end ParacompactChernHom

end CentralExtension.Cech
