/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.AffineTower
import Mathlib.CategoryTheory.Monoidal.Linear
import Mathlib.Tactic.CategoryTheory.Monoidal.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The tower of endomorphisms of `n` strands

Let `E` be an object of a linear monoidal category with a crossing `p` of two strands, a turn `a` with
`E ◁ a = p ≫ a ▷ E ≫ p`, and maps that close a strand. Then the algebras `End (E ⊗ ⋯ ⊗ E)` form an
`AffineTower` (`Strand.tower`).
-/

namespace MathlibExt

open CategoryTheory MonoidalCategory

universe v u

variable (R : Type*) [CommRing R] {C : Type u} [Category.{v} C] [Preadditive C] [Linear R C]
  [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear R C]

/-- A strand with a crossing, a turn and a closure. -/
structure Strand (E F : C) where
  p : E ⊗ E ≅ E ⊗ E
  z : R
  a : E ≅ E
  /-- `F` past `E` -/
  c : F ⊗ E ≅ E ⊗ F
  cup : 𝟙_ C ⟶ E ⊗ F
  cap : E ⊗ F ⟶ 𝟙_ C
  θ : R
  p_inv : p.inv = p.hom + z • 𝟙 _
  braid : (α_ E E E).hom ≫ E ◁ p.hom ≫ (α_ E E E).inv ≫ p.hom ▷ E ≫ (α_ E E E).hom ≫ E ◁ p.hom =
    p.hom ▷ E ≫ (α_ E E E).hom ≫ E ◁ p.hom ≫ (α_ E E E).inv ≫ p.hom ▷ E ≫ (α_ E E E).hom
  turn : E ◁ a.hom = p.hom ≫ a.hom ▷ E ≫ p.hom
  curl : E ◁ cup ⊗≫ p.hom ▷ F ⊗≫ E ◁ cap ⊗≫ 𝟙 E = θ • (ρ_ E).hom
  cup_past : E ◁ cup ⊗≫ p.inv ▷ F ⊗≫ 𝟙 (E ⊗ E ⊗ F) = 𝟙 _ ⊗≫ cup ▷ E ⊗≫ E ◁ c.hom
  cap_past : 𝟙 (E ⊗ E ⊗ F) ⊗≫ p.hom ▷ F ⊗≫ E ◁ cap = E ◁ c.inv ⊗≫ cap ▷ E ⊗≫ 𝟙 _

namespace Strand

variable {R} {E F : C} (S : Strand R E F)

/-- `n` strands -/
def U (E : C) : ℕ → C
  | 0 => 𝟙_ C
  | n + 1 => U E n ⊗ E

/-- closing the last strand -/
def close {X Y : C} (f : X ⊗ E ⟶ Y ⊗ E) : X ⟶ Y :=
  𝟙 X ⊗≫ X ◁ S.cup ⊗≫ f ▷ F ⊗≫ Y ◁ S.cap ⊗≫ 𝟙 Y

/-- the crossing of two strands after `X` -/
def crX (X : C) : (X ⊗ E) ⊗ E ⟶ (X ⊗ E) ⊗ E :=
  (α_ X E E).hom ≫ X ◁ S.p.hom ≫ (α_ X E E).inv

/-- the crossing of the last two strands -/
def cr (n : ℕ) : U E (n + 2) ⟶ U E (n + 2) := S.crX (U E n)

theorem close_bimod {X Y X' Y' : C} (u : X' ⟶ X) (f : X ⊗ E ⟶ Y ⊗ E) (v : Y ⟶ Y') :
    S.close (u ▷ E ≫ f ≫ v ▷ E) = u ≫ S.close f ≫ v := by
  unfold close
  calc _ = 𝟙 X' ⊗≫ (X' ◁ S.cup ≫ u ▷ (E ⊗ F)) ⊗≫ f ▷ F ⊗≫ (v ▷ (E ⊗ F) ≫ Y' ◁ S.cap) ⊗≫ 𝟙 Y' := by
        monoidal
    _ = _ := by rw [whisker_exchange u S.cup, ← whisker_exchange v S.cap]; monoidal

theorem close_conj {X Y : C} (f : X ⊗ E ⟶ Y ⊗ E) :
    S.close ((α_ X E E).hom ≫ X ◁ S.p.inv ≫ (α_ X E E).inv ≫ f ▷ E ≫ (α_ Y E E).hom ≫
      Y ◁ S.p.hom ≫ (α_ Y E E).inv) = S.close f ▷ E := by
  unfold close
  calc _ = 𝟙 _ ⊗≫ X ◁ (E ◁ S.cup ⊗≫ S.p.inv ▷ F ⊗≫ 𝟙 (E ⊗ E ⊗ F)) ⊗≫ f ▷ (E ⊗ F) ⊗≫
        Y ◁ (𝟙 (E ⊗ E ⊗ F) ⊗≫ S.p.hom ▷ F ⊗≫ E ◁ S.cap) ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ X ◁ S.cup ▷ E ⊗≫ ((X ⊗ E) ◁ S.c.hom ≫ f ▷ (E ⊗ F)) ⊗≫
        Y ◁ E ◁ S.c.inv ⊗≫ Y ◁ S.cap ▷ E ⊗≫ 𝟙 _ := by rw [S.cup_past, S.cap_past]; monoidal
    _ = 𝟙 _ ⊗≫ X ◁ S.cup ▷ E ⊗≫ f ▷ F ▷ E ⊗≫ Y ◁ E ◁ (S.c.hom ≫ S.c.inv) ⊗≫
        Y ◁ S.cap ▷ E ⊗≫ 𝟙 _ := by rw [whisker_exchange]; monoidal
    _ = _ := by rw [Iso.hom_inv_id]; monoidal

theorem close_crX (X : C) : S.close (S.crX X) = S.θ • 𝟙 (X ⊗ E) := by
  unfold close crX
  calc _ = 𝟙 _ ⊗≫ X ◁ (E ◁ S.cup ⊗≫ S.p.hom ▷ F ⊗≫ E ◁ S.cap ⊗≫ 𝟙 E) ⊗≫ 𝟙 (X ⊗ E) := by monoidal
    _ = S.θ • (𝟙 _ ⊗≫ X ◁ (ρ_ E).hom ⊗≫ 𝟙 (X ⊗ E)) := by
      rw [S.curl, MonoidalLinear.whiskerLeft_smul]
      simp only [monoidalComp, Linear.smul_comp, Linear.comp_smul]
    _ = _ := by congr 1; monoidal

theorem p_sq : S.p.hom ≫ S.p.hom = 𝟙 _ - S.z • S.p.hom := by
  have := S.p.hom_inv_id
  rw [S.p_inv, Preadditive.comp_add, Linear.comp_smul, Category.comp_id] at this
  rw [← this]; abel

theorem crX_sq (X : C) : S.crX X ≫ S.crX X = 𝟙 _ - S.z • S.crX X := by
  have h : S.p.hom ≫ S.p.hom + S.z • S.p.hom = 𝟙 _ := by rw [S.p_sq]; abel
  have h2 := congrArg (fun f => (α_ X E E).hom ≫ X ◁ f ≫ (α_ X E E).inv) h
  simp only [MonoidalPreadditive.whiskerLeft_add, MonoidalLinear.whiskerLeft_smul,
    Preadditive.add_comp, Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul] at h2
  rw [eq_sub_iff_add_eq]
  refine Eq.trans ?_ (h2.trans (by simp))
  simp [crX]

/-- the turn of the last strand -/
def tu (n : ℕ) : U E (n + 1) ≅ U E (n + 1) := whiskerLeftIso (U E n) S.a

theorem tu_succ (n : ℕ) : (S.tu (n + 1)).hom = S.cr n ≫ (S.tu n).hom ▷ E ≫ S.cr n := by
  change (U E n ⊗ E) ◁ S.a.hom = _
  calc _ = (α_ (U E n) E E).hom ≫ U E n ◁ (E ◁ S.a.hom) ≫ (α_ (U E n) E E).inv := by simp
    _ = _ := by rw [S.turn]; simp [cr, crX, tu]

theorem crX_braid (X : C) : S.crX (X ⊗ E) ≫ S.crX X ▷ E ≫ S.crX (X ⊗ E) =
    S.crX X ▷ E ≫ S.crX (X ⊗ E) ≫ S.crX X ▷ E := by
  unfold crX
  calc _ = 𝟙 _ ⊗≫ X ◁ ((α_ E E E).hom ≫ E ◁ S.p.hom ≫ (α_ E E E).inv ≫ S.p.hom ▷ E ≫
        (α_ E E E).hom ≫ E ◁ S.p.hom) ⊗≫ 𝟙 _ := by monoidal
    _ = _ := by rw [S.braid]; monoidal

theorem crX_ι {X : C} (u : X ⟶ X) : S.crX X ≫ u ▷ E ▷ E = u ▷ E ▷ E ≫ S.crX X := by
  unfold crX
  calc _ = 𝟙 _ ⊗≫ (X ◁ S.p.hom ≫ u ▷ (E ⊗ E)) ⊗≫ 𝟙 _ := by monoidal
    _ = _ := by rw [whisker_exchange]; monoidal

theorem close_add {X Y : C} (f g : X ⊗ E ⟶ Y ⊗ E) : S.close (f + g) = S.close f + S.close g := by
  simp only [close, monoidalComp, MonoidalPreadditive.add_whiskerRight, Preadditive.add_comp,
    Preadditive.comp_add]

theorem close_smul {X Y : C} (r : R) (f : X ⊗ E ⟶ Y ⊗ E) : S.close (r • f) = r • S.close f := by
  simp only [close, monoidalComp, MonoidalLinear.smul_whiskerRight, Linear.smul_comp,
    Linear.comp_smul]

/-- **The tower of strands.** -/
noncomputable def tower : AffineTower R (fun n => End (U E n)) where
  ι n :=
    { toFun := fun f => End.of (f.asHom ▷ E : U E n ⊗ E ⟶ U E n ⊗ E)
      map_one' := End.ext (id_whiskerRight _ _)
      map_mul' := fun f g => End.ext (comp_whiskerRight g.asHom f.asHom E)
      map_zero' := End.ext MonoidalPreadditive.zero_whiskerRight
      map_add' := fun f g => End.ext (MonoidalPreadditive.add_whiskerRight f.asHom g.asHom)
      commutes' := fun r => by
        refine End.ext ?_
        change (r • 𝟙 (U E n)) ▷ E = r • 𝟙 (U E n ⊗ E)
        rw [MonoidalLinear.smul_whiskerRight, id_whiskerRight] }
  X n := ⟨End.of (S.tu n).hom, End.of (S.tu n).inv, End.ext (S.tu n).inv_hom_id,
    End.ext (S.tu n).hom_inv_id⟩
  σ n := End.of (S.cr n)
  z := S.z
  tr n :=
    { toFun := fun f => End.of (S.close f.asHom)
      map_add' := fun f g => End.ext (S.close_add f.asHom g.asHom)
      map_smul' := fun r f => End.ext (S.close_smul r f.asHom) }
  θ := S.θ
  X_comm n u := End.ext (whisker_exchange u.asHom S.a.hom).symm
  σ_comm n u := End.ext (S.crX_ι u.asHom).symm
  σ_sq n := End.ext (S.crX_sq (U E n))
  X_succ n := End.ext (S.tu_succ n)
  braid n := End.ext (S.crX_braid (U E n))
  tr_bimod n u x v := End.ext (S.close_bimod v.asHom x.asHom u.asHom)
  tr_σ n := End.ext (S.close_crX (U E n))
  tr_conj n x := by
    have h := S.close_conj x.asHom
    have e : S.crX (U E n) + S.z • 𝟙 _ =
        (α_ (U E n) E E).hom ≫ U E n ◁ S.p.inv ≫ (α_ (U E n) E E).inv := by
      rw [S.p_inv]
      simp only [MonoidalPreadditive.whiskerLeft_add, MonoidalLinear.whiskerLeft_smul,
        Preadditive.add_comp, Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul]
      simp [crX]
    refine End.ext (Eq.trans (congrArg S.close (?_ : _ = _)) h)
    refine (congrArg (fun f : (U E n ⊗ E) ⊗ E ⟶ (U E n ⊗ E) ⊗ E => f ≫ x.asHom ▷ E ≫ S.crX (U E n)) e).trans ?_
    simp [crX]

end Strand

end MathlibExt
