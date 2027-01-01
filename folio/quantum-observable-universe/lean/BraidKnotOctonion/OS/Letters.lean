/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.OS.HalfBraiding

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The two letters cross every tangle

For parameters with `q qi = 1`, `t ti = 1` and `(q - qi) δ = t - ti` (`Good`), the strands `E` and `F`
have half braidings (`letter`): a strand slides over every tangle. All that enters is the skein
relation, the braid relation, the zigzags and the value of one closed loop (`loop_eq`), so any
commutative ring will do.

-- Ref: [morton-2001-skein-murphy] Morton, Skein theory and the Murphy operators
-/

namespace QOU.OrientedSkein.OS

open CategoryTheory MonoidalCategory

noncomputable section

universe v u

section RotLinear

variable {R : Type*} [CommRing R] {C : Type u} [Category.{v} C] [Preadditive C] [Linear R C]
  [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear R C] {E F : C} [ExactPairing F E]

theorem rot_add {U V : C} (b b' : E ⊗ U ⟶ V ⊗ E) : rot F (b + b') = rot F b + rot F b' := by
  simp [rot, monoidalComp, Preadditive.add_comp, Preadditive.comp_add]

theorem rot_smul {U V : C} (r : R) (b : E ⊗ U ⟶ V ⊗ E) : rot F (r • b) = r • rot F b := by
  simp [rot, monoidalComp]

theorem rot_id : rot F (𝟙 (E ⊗ E)) = ε_ F E ≫ η_ F E := by
  calc _ = 𝟙 _ ⊗≫ (η_ F E ▷ (E ⊗ F) ≫ (F ⊗ E) ◁ ε_ F E) ⊗≫ 𝟙 _ := by rw [rot]; monoidal
    _ = _ := by rw [← whisker_exchange]; monoidal

theorem rot_unit : rot F ((ρ_ E).hom ≫ (λ_ E).inv) = (λ_ F).hom ≫ (ρ_ F).inv := by
  calc _ = 𝟙 _ ⊗≫ (η_ F E ▷ F ⊗≫ F ◁ ε_ F E) ⊗≫ 𝟙 _ := by rw [rot]; monoidal
    _ = _ := by rw [ExactPairing.evaluation_coevaluation'']; monoidal

theorem beside_inv_eq {A B : C} (a : E ⊗ A ≅ A ⊗ E) (b : E ⊗ B ≅ B ⊗ E)
    (a' : F ⊗ A ≅ A ⊗ F) (b' : F ⊗ B ≅ B ⊗ F) (ha : a'.inv = rot F a.hom)
    (hb : b'.inv = rot F b.hom) : (beside a' b').inv = rot F (beside a b).hom := by
  rw [beside_hom, rot_tensor, ← ha, ← hb]
  simp [beside]

end RotLinear

theorem beside_braid {C : Type u} [Category.{v} C] [MonoidalCategory C] {E : C}
    (S : E ⊗ E ≅ E ⊗ E) (h : leftCross S.hom E ≫ (E ◁ S.hom) ≫ leftCross S.hom E =
      (E ◁ S.hom) ≫ leftCross S.hom E ≫ (E ◁ S.hom)) :
    E ◁ S.hom ≫ (beside S S).hom = (beside S S).hom ≫ S.hom ▷ E := by
  rw [beside_hom, ← cancel_mono (α_ E E E).hom]
  simpa [leftCross] using h.symm

/-- naturality passes to the rotated crossing -/
theorem rot_beside {C : Type u} [Category.{v} C] [MonoidalCategory C] {E F X : C}
    [ExactPairing F E] (S : E ⊗ E ⟶ E ⊗ E) (a : X ⊗ E ≅ E ⊗ X) (a' : X ⊗ F ≅ F ⊗ X)
    (hS : X ◁ S ≫ (beside a a).hom = (beside a a).hom ≫ S ▷ X)
    (hη : X ◁ η_ F E ≫ (beside a' a).hom = ((ρ_ X).hom ≫ (λ_ X).inv) ≫ η_ F E ▷ X)
    (hε : X ◁ ε_ F E ≫ (ρ_ X).hom ≫ (λ_ X).inv = (beside a a').hom ≫ ε_ F E ▷ X) :
    X ◁ rot F S ≫ (beside a' a).hom = (beside a a').hom ≫ rot F S ▷ X := by
  simp only [beside_hom] at *
  calc _ = 𝟙 _ ⊗≫ X ◁ η_ F E ▷ (E ⊗ F) ⊗≫ X ◁ F ◁ S ▷ F ⊗≫
        ((X ⊗ F ⊗ E) ◁ ε_ F E ≫ (𝟙 (X ⊗ F ⊗ E) ⊗≫ a'.hom ▷ E ⊗≫ F ◁ a.hom) ▷ 𝟙_ C) ⊗≫ 𝟙 _ := by
        rw [rot]; monoidal
    _ = 𝟙 _ ⊗≫ X ◁ η_ F E ▷ (E ⊗ F) ⊗≫ (X ⊗ F) ◁ S ▷ F ⊗≫ a'.hom ▷ (E ⊗ E ⊗ F) ⊗≫
        F ◁ a.hom ▷ (E ⊗ F) ⊗≫ (F ⊗ E) ◁ (X ◁ ε_ F E ≫ (ρ_ X).hom ≫ (λ_ X).inv) ⊗≫ 𝟙 _ := by
        rw [whisker_exchange]; monoidal
    _ = 𝟙 _ ⊗≫ X ◁ η_ F E ▷ (E ⊗ F) ⊗≫ ((X ⊗ F) ◁ S ≫ a'.hom ▷ (E ⊗ E)) ▷ F ⊗≫
        F ◁ a.hom ▷ (E ⊗ F) ⊗≫ (F ⊗ E) ◁ (a.hom ▷ F ⊗≫ E ◁ a'.hom) ⊗≫
        (F ⊗ E) ◁ ε_ F E ▷ X ⊗≫ 𝟙 _ := by
        rw [hε]; monoidal
    _ = 𝟙 _ ⊗≫ X ◁ η_ F E ▷ (E ⊗ F) ⊗≫ a'.hom ▷ (E ⊗ E ⊗ F) ⊗≫
        F ◁ (X ◁ S ≫ (α_ X E E).inv ≫ a.hom ▷ E ≫ (α_ E X E).hom ≫ E ◁ a.hom ≫
          (α_ E E X).inv) ▷ F ⊗≫ (F ⊗ E ⊗ E) ◁ a'.hom ⊗≫
        (F ⊗ E) ◁ ε_ F E ▷ X ⊗≫ 𝟙 _ := by
        rw [whisker_exchange]; monoidal
    _ = 𝟙 _ ⊗≫ (X ◁ η_ F E ≫ (α_ X F E).inv ≫ a'.hom ▷ E ≫ (α_ F X E).hom ≫ F ◁ a.hom ≫
          (α_ F E X).inv) ▷ (E ⊗ F) ⊗≫ (F ⊗ E) ◁ a.hom ▷ F ⊗≫
        F ◁ (S ▷ (X ⊗ F) ≫ (E ⊗ E) ◁ a'.hom) ⊗≫
        (F ⊗ E) ◁ ε_ F E ▷ X ⊗≫ 𝟙 _ := by
        rw [hS]; monoidal
    _ = 𝟙 _ ⊗≫ (η_ F E ▷ (X ⊗ E ⊗ F) ≫ (F ⊗ E) ◁ (𝟙 (X ⊗ E ⊗ F) ⊗≫ a.hom ▷ F ⊗≫ E ◁ a'.hom)) ⊗≫
        F ◁ S ▷ F ▷ X ⊗≫ (F ⊗ E) ◁ ε_ F E ▷ X ⊗≫ 𝟙 _ := by
        rw [hη, ← whisker_exchange]; monoidal
    _ = _ := by rw [← whisker_exchange, rot]; monoidal

variable {R : Type*} [CommRing R] {q qi t δ : R}

/-- an inverse from the value of a loop -/
def isoOfLoop {C : Type u} [Category.{v} C] [Preadditive C] [Linear R C] {I X Y : C}
    (z y l : R) (D : X ⟶ I) (K : I ⟶ Y) (T : Y ⟶ X) (T' : X ⟶ Y) (h1 : T ≫ T' = 𝟙 _)
    (h2 : T' ≫ T = 𝟙 _) (hl : K ≫ T ≫ D = l • 𝟙 I) (hz : y - z - z * y * l = 0) : X ≅ Y where
  hom := T' - z • (D ≫ K)
  inv := T + y • (T ≫ D ≫ K ≫ T)
  hom_inv_id := by
    have h4 : K ≫ T ≫ D ≫ K ≫ T = l • (K ≫ T) := by
      have := congrArg (· ≫ K ≫ T) hl
      simpa using this
    simp only [Preadditive.sub_comp, Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul,
      Category.assoc, h2, reassoc_of% h2, h4, smul_smul]
    have : 𝟙 X - z • D ≫ K ≫ T + y • (D ≫ K ≫ T - (z * l) • D ≫ K ≫ T) =
      𝟙 X + (y - z - z * y * l) • D ≫ K ≫ T := by module
    rw [this, hz, zero_smul, add_zero]
  inv_hom_id := by
    have h4 : T ≫ D ≫ K ≫ T ≫ D ≫ K = l • (T ≫ D ≫ K) := by
      have := congrArg (fun f => T ≫ D ≫ f ≫ K) hl
      simpa using this
    simp only [Preadditive.add_comp, Preadditive.comp_sub, Linear.smul_comp, Linear.comp_smul,
      Category.assoc, h1, h4, Category.comp_id, smul_smul]
    have : 𝟙 Y + y • T ≫ D ≫ K - z • (T ≫ D ≫ K + (y * l) • T ≫ D ≫ K) =
      𝟙 Y + (y - z - z * y * l) • T ≫ D ≫ K := by module
    rw [this, hz, zero_smul, add_zero]

/-- parameters -/
structure Good (q qi t ti δ : R) : Prop where
  hq : q * qi = 1
  ht : t * ti = 1
  hδ : (q - qi) * δ = t - ti

namespace Letters

set_option quotPrecheck false
local notation "𝐄" => OSCat.E q qi t δ
local notation "𝐅" => OSCat.F q qi t δ
local notation "𝐒" => (OSCat.cross q qi t δ).S
local notation "𝐓" => (OSCat.datum q qi t δ).T

variable {ti : R}

theorem S_sq (hg : Good q qi t ti δ) : 𝐒 ≫ 𝐒 = (q - qi) • 𝐒 + 𝟙 (𝐄 ⊗ 𝐄) := by
  have := (OSCat.cross q qi t δ).quad
  rwa [IsHeckeQuad, hg.hq, one_smul] at this

/-- `S` as an isomorphism -/
def SIso (hg : Good q qi t ti δ) : 𝐄 ⊗ 𝐄 ≅ 𝐄 ⊗ 𝐄 where
  hom := 𝐒
  inv := 𝐒 - (q - qi) • 𝟙 _
  hom_inv_id := by
    rw [Preadditive.comp_sub, S_sq hg, Linear.comp_smul, Category.comp_id]; abel
  inv_hom_id := by
    rw [Preadditive.sub_comp, S_sq hg, Linear.smul_comp, Category.id_comp]; abel

theorem rot_S : rot 𝐅 𝐒 = sideways 𝐒 := by rw [rot, sideways]; monoidal

theorem T_rot : 𝐓 ≫ rot 𝐅 𝐒 = 𝟙 _ := by rw [rot_S]; exact (OSCat.datum q qi t δ).T_sideways
theorem rot_T : rot 𝐅 𝐒 ≫ 𝐓 = 𝟙 _ := by rw [rot_S]; exact (OSCat.datum q qi t δ).sideways_T

theorem rot_SInv (hg : Good q qi t ti δ) :
    rot 𝐅 (SIso hg).inv = rot 𝐅 𝐒 - (q - qi) • (ε_ 𝐅 𝐄 ≫ η_ 𝐅 𝐄) := by
  have : (SIso hg).inv = 𝐒 + (-(q - qi)) • 𝟙 (𝐄 ⊗ 𝐄) := by
    rw [neg_smul, ← sub_eq_add_neg]; rfl
  rw [this, rot_add, rot_smul, rot_id, neg_smul, ← sub_eq_add_neg]

/-- the closed loop -/
theorem loop_eq (hg : Good q qi t ti δ) :
    η_ 𝐅 𝐄 ≫ 𝐓 ≫ ε_ 𝐅 𝐄 = (ti * δ) • 𝟙 (𝟙_ (OSCat q qi t δ)) := by
  have := congrArg (ti • ·) (OSCat.datum q qi t δ).dim
  simp only [smul_smul] at this
  rwa [mul_comm ti t, hg.ht, one_smul] at this

/-- `E` across `F` -/
def VIso (hg : Good q qi t ti δ) : 𝐄 ⊗ 𝐅 ≅ 𝐅 ⊗ 𝐄 :=
  isoOfLoop (q - qi) ((q - qi) * t ^ 2) (ti * δ) (ε_ 𝐅 𝐄) (η_ 𝐅 𝐄) 𝐓 (rot 𝐅 𝐒) T_rot rot_T
    (loop_eq hg) (by
      have h2 := hg.ht; have h3 := hg.hδ
      linear_combination (-(q - qi) * t ^ 2 * ti) * h3 + ((q - qi) * (t * ti + 1 - t ^ 2)) * h2)

theorem VIso_hom (hg : Good q qi t ti δ) : (VIso hg).hom = rot 𝐅 (SIso hg).inv := by
  rw [rot_SInv]; rfl

/-- `F` across `F` -/
def WIso (hg : Good q qi t ti δ) : 𝐅 ⊗ 𝐅 ≅ 𝐅 ⊗ 𝐅 where
  hom := rot 𝐅 (rot 𝐅 𝐒)
  inv := rot 𝐅 (rot 𝐅 (SIso hg).inv)
  hom_inv_id := by
    rw [rot_rot_comp, show (SIso hg).inv ≫ 𝐒 = 𝟙 _ from (SIso hg).inv_hom_id, rot_rot_id]
  inv_hom_id := by
    rw [rot_rot_comp, show 𝐒 ≫ (SIso hg).inv = 𝟙 _ from (SIso hg).hom_inv_id, rot_rot_id]

/-- `F` across `E` -/
def TIso : 𝐅 ⊗ 𝐄 ≅ 𝐄 ⊗ 𝐅 where
  hom := 𝐓
  inv := rot 𝐅 𝐒
  hom_inv_id := T_rot
  inv_hom_id := rot_T

def cE (hg : Good q qi t ti δ) : ∀ b : Bool, 𝐄 ⊗ (⟨[b]⟩ : OSCat q qi t δ) ≅ ⟨[b]⟩ ⊗ 𝐄
  | true => SIso hg
  | false => VIso hg

def cF (hg : Good q qi t ti δ) : ∀ b : Bool, 𝐅 ⊗ (⟨[b]⟩ : OSCat q qi t δ) ≅ ⟨[b]⟩ ⊗ 𝐅
  | true => TIso
  | false => WIso hg

theorem cF_inv (hg : Good q qi t ti δ) (b : Bool) : (cF hg b).inv = rot 𝐅 (cE hg b).hom := by
  cases b
  · exact congrArg (rot 𝐅) (VIso_hom hg).symm
  · rfl

theorem hbwF_inv (hg : Good q qi t ti δ) (w : Word) :
    (hbw (cF hg) w).inv = rot 𝐅 (hbw (cE hg) w).hom := by
  induction w with
  | nil =>
    refine Eq.trans ?_ rot_unit.symm
    simp [hbw]
  | cons b w ih => exact beside_inv_eq _ _ _ _ (cF_inv hg b) ih

theorem hbw_pair {X : OSCat q qi t δ}
    (c : ∀ b : Bool, X ⊗ (⟨[b]⟩ : OSCat q qi t δ) ≅ (⟨[b]⟩ : OSCat q qi t δ) ⊗ X) (b b' : Bool) :
    (hbw c [b, b']).hom = (beside (c b) (c b')).hom := by
  have : hbw c [b'] = c b' := Iso.ext (hbw_single c b')
  exact congrArg Iso.hom (congrArg (beside (c b)) this)

theorem natE_S (hg : Good q qi t ti δ) : NatAt (cE hg) (OSCat.gen .S) := by
  have h := (OSCat.cross q qi t δ).braid
  have e := hbw_pair (cE hg) true true
  refine (congrArg (_ ≫ ·) e).trans (Eq.trans ?_ (congrArg (· ≫ _) e).symm)
  change 𝐄 ◁ 𝐒 ≫ (beside (SIso hg) (SIso hg)).hom = (beside (SIso hg) (SIso hg)).hom ≫ 𝐒 ▷ 𝐄
  exact beside_braid (SIso hg) h

theorem natE_C (hg : Good q qi t ti δ) : NatAt (cE hg) (OSCat.gen .C) := by
  have e := hbw_pair (cE hg) false true
  refine (congrArg (_ ≫ ·) e).trans ?_
  change 𝐄 ◁ η_ 𝐅 𝐄 ≫ (beside (VIso hg) (SIso hg)).hom =
    ((ρ_ 𝐄).hom ≫ (λ_ 𝐄).inv) ≫ η_ 𝐅 𝐄 ▷ 𝐄
  have h := cup_rot (F := 𝐅) (SIso hg).inv
  rw [beside_hom, VIso_hom]
  calc _ = (ρ_ 𝐄).hom ≫ (𝟙 𝐄 ⊗≫ 𝐄 ◁ η_ 𝐅 𝐄 ⊗≫ rot 𝐅 (SIso hg).inv ▷ 𝐄 ⊗≫ 𝟙 (𝐅 ⊗ 𝐄 ⊗ 𝐄)) ⊗≫
        𝐅 ◁ (SIso hg).hom ⊗≫ 𝟙 _ := by monoidal
    _ = (ρ_ 𝐄).hom ≫ 𝟙 𝐄 ⊗≫ η_ 𝐅 𝐄 ▷ 𝐄 ⊗≫ 𝐅 ◁ ((SIso hg).inv ≫ (SIso hg).hom) ⊗≫ 𝟙 _ := by
        rw [← h]; monoidal
    _ = _ := by rw [Iso.inv_hom_id]; monoidal

theorem natE_D (hg : Good q qi t ti δ) : NatAt (cE hg) (OSCat.gen .D) := by
  have e := hbw_pair (cE hg) true false
  refine Eq.trans ?_ (congrArg (· ≫ _) e).symm
  change 𝐄 ◁ ε_ 𝐅 𝐄 ≫ (ρ_ 𝐄).hom ≫ (λ_ 𝐄).inv =
    (beside (SIso hg) (VIso hg)).hom ≫ ε_ 𝐅 𝐄 ▷ 𝐄
  have h := rot_cap (F := 𝐅) (SIso hg).inv
  rw [beside_hom, VIso_hom]
  symm
  calc _ = 𝟙 _ ⊗≫ (SIso hg).hom ▷ 𝐅 ⊗≫ (𝟙 (𝐄 ⊗ 𝐄 ⊗ 𝐅) ⊗≫ 𝐄 ◁ rot 𝐅 (SIso hg).inv ⊗≫
        ε_ 𝐅 𝐄 ▷ 𝐄 ⊗≫ 𝟙 𝐄) ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ ((SIso hg).hom ≫ (SIso hg).inv) ▷ 𝐅 ⊗≫ 𝐄 ◁ ε_ 𝐅 𝐄 ⊗≫ 𝟙 _ := by
        rw [← h]; monoidal
    _ = _ := by rw [Iso.hom_inv_id]; monoidal

theorem natE_T (hg : Good q qi t ti δ) : NatAt (cE hg) (OSCat.gen .T) := by
  have hS := natE_S hg
  have hC := natE_C hg
  have hD := natE_D hg
  have p := hbw_pair (cE hg)
  have h := rot_beside (F := 𝐅) 𝐒 (SIso hg) (VIso hg)
    ((congrArg (_ ≫ ·) (p true true)).symm.trans (hS.trans (congrArg (· ≫ _) (p true true))))
    ((congrArg (_ ≫ ·) (p false true)).symm.trans hC)
    (hD.trans (congrArg (· ≫ _) (p true false)))
  refine (congrArg (_ ≫ ·) (p true false)).trans (Eq.trans ?_ (congrArg (· ≫ _) (p false true)).symm)
  change 𝐄 ◁ 𝐓 ≫ (beside (SIso hg) (VIso hg)).hom = (beside (VIso hg) (SIso hg)).hom ≫ 𝐓 ▷ 𝐄
  have := congrArg (fun f => 𝐄 ◁ 𝐓 ≫ f ≫ 𝐓 ▷ 𝐄) h
  simp only [Category.assoc, ← comp_whiskerRight, rot_T] at this
  rw [← MonoidalCategory.whiskerLeft_comp_assoc, T_rot, id_whiskerRight, Category.comp_id,
    MonoidalCategory.whiskerLeft_id, Category.id_comp] at this
  exact this.symm

theorem natE (hg : Good q qi t ti δ) (g : Gen) : NatAt (cE hg) (OSCat.gen g) := by
  cases g
  exacts [natE_S hg, natE_T hg, natE_C hg, natE_D hg]

theorem natF (hg : Good q qi t ti δ) (g : Gen) : NatAt (cF hg) (OSCat.gen g) := by
  have h := rot_natural (F := 𝐅) (natE hg g)
  have e : ∀ w, rot 𝐅 (hbw (cE hg) w).hom = (hbw (cF hg) w).inv := fun w => (hbwF_inv hg w).symm
  simp only [e] at h
  rw [Iso.comp_inv_eq, Category.assoc, Iso.eq_inv_comp] at h
  exact h.symm

/-- The two letters as objects of the centre. -/
def letter (hg : Good q qi t ti δ) : ∀ b : Bool, HalfBraiding (⟨[b]⟩ : OSCat q qi t δ)
  | true => halfBraiding (cE hg) (natE hg)
  | false => halfBraiding (cF hg) (natF hg)

end Letters

end

end QOU.OrientedSkein.OS
