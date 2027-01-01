/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.OS.Letters

set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The oriented skein category is braided

The letters lie in the centre by `OS.Letters`, so words do too (`cw`). Every tangle is a morphism of
the centre (`cen`): it is enough to see this for the cup, the cap and the two crossings, and a
morphism that is central against `E` is central against `F` (`comm_dual`). This gives the braiding
(`braided`), whose value on two upward strands is the positive crossing (`br_EE`).

-- Ref: [morton-2001-skein-murphy] Morton, Skein theory and the Murphy operators
-/

namespace QOU.OrientedSkein.OS

open CategoryTheory MonoidalCategory

noncomputable section

universe v u

section Generic

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] {E F : C} [ExactPairing F E]

/-- The half braiding with `F` from the one with `E`. -/
theorem eq_rot_of_cap {X : C} (a : X ⊗ E ≅ E ⊗ X) (a' : X ⊗ F ≅ F ⊗ X)
    (hε : X ◁ ε_ F E ≫ (ρ_ X).hom ≫ (λ_ X).inv = (beside a a').hom ≫ ε_ F E ▷ X) :
    a'.hom = rot F a.inv := by
  rw [beside_hom] at hε
  symm
  calc _ = 𝟙 _ ⊗≫ η_ F E ▷ (X ⊗ F) ⊗≫ F ◁ a.inv ▷ F ⊗≫
        F ◁ (X ◁ ε_ F E ≫ (ρ_ X).hom ≫ (λ_ X).inv) ⊗≫ 𝟙 _ := by rw [rot]; monoidal
    _ = 𝟙 _ ⊗≫ η_ F E ▷ (X ⊗ F) ⊗≫ F ◁ (a.inv ≫ a.hom) ▷ F ⊗≫ (F ⊗ E) ◁ a'.hom ⊗≫
        F ◁ ε_ F E ▷ X ⊗≫ 𝟙 _ := by rw [hε]; monoidal
    _ = 𝟙 _ ⊗≫ (η_ F E ▷ (X ⊗ F) ≫ (F ⊗ E) ◁ a'.hom) ⊗≫ F ◁ ε_ F E ▷ X ⊗≫ 𝟙 _ := by
        rw [Iso.inv_hom_id]; monoidal
    _ = 𝟙 _ ⊗≫ a'.hom ⊗≫ (η_ F E ▷ F ⊗≫ F ◁ ε_ F E) ▷ X ⊗≫ 𝟙 _ := by
        rw [← whisker_exchange]; monoidal
    _ = _ := by rw [ExactPairing.evaluation_coevaluation'']; monoidal

/-- the unit object is crossed trivially -/
def Unital {X : C} (H : HalfBraiding X) : Prop := (H.β (𝟙_ C)).hom = (ρ_ X).hom ≫ (λ_ X).inv

theorem Unital.tensor {X Y : Center C} (hX : Unital X.2) (hY : Unital Y.2) :
    Unital (X ⊗ Y).2 := by
  unfold Unital at *
  rw [Center.tensor_β]
  simp only [Iso.trans_hom, whiskerLeftIso_hom, Iso.symm_hom, whiskerRightIso_hom, hX, hY]
  monoidal

theorem Unital.rot {X : C} {H : HalfBraiding X} (h : Unital H) :
    (H.β F).hom = rot F (H.β E).inv := by
  refine eq_rot_of_cap _ _ ?_
  rw [← h, H.naturality, H.monoidal, beside_hom]

/-- A morphism compatible with crossing `E` is compatible with crossing `F`. -/
theorem comm_dual {X Y : Center C} (hX : Unital X.2) (hY : Unital Y.2) (f : X.1 ⟶ Y.1)
    (h : f ▷ E ≫ (Y.2.β E).hom = (X.2.β E).hom ≫ E ◁ f) :
    f ▷ F ≫ (Y.2.β F).hom = (X.2.β F).hom ≫ F ◁ f := by
  rw [hX.rot (E := E), hY.rot (E := E)]
  refine rot_natural ?_
  rw [Iso.comp_inv_eq, Category.assoc, Iso.eq_inv_comp, h]

theorem comm_tensor {X Y : Center C} (f : X.1 ⟶ Y.1) {U V : C}
    (hU : f ▷ U ≫ (Y.2.β U).hom = (X.2.β U).hom ≫ U ◁ f)
    (hV : f ▷ V ≫ (Y.2.β V).hom = (X.2.β V).hom ≫ V ◁ f) :
    f ▷ (U ⊗ V) ≫ (Y.2.β (U ⊗ V)).hom = (X.2.β (U ⊗ V)).hom ≫ (U ⊗ V) ◁ f := by
  rw [HalfBraiding.monoidal, HalfBraiding.monoidal]
  calc _ = 𝟙 _ ⊗≫ (f ▷ U ≫ (Y.2.β U).hom) ▷ V ⊗≫ U ◁ (Y.2.β V).hom ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ (X.2.β U).hom ▷ V ⊗≫ U ◁ (f ▷ V ≫ (Y.2.β V).hom) ⊗≫ 𝟙 _ := by
        rw [hU]; monoidal
    _ = _ := by rw [hV]; monoidal

theorem comm_unit {X Y : Center C} (hX : Unital X.2) (hY : Unital Y.2) (f : X.1 ⟶ Y.1) :
    f ▷ 𝟙_ C ≫ (Y.2.β (𝟙_ C)).hom = (X.2.β (𝟙_ C)).hom ≫ 𝟙_ C ◁ f := by
  rw [hX, hY]; monoidal

/-- the cup is central -/
theorem cup_central {U : C} (b : E ⊗ U ≅ U ⊗ E) (b' : F ⊗ U ≅ U ⊗ F) (h : b'.inv = rot F b.hom) :
    η_ F E ▷ U ≫ (α_ F E U).hom ≫ F ◁ b.hom ≫ (α_ F U E).inv ≫ b'.hom ▷ E ≫ (α_ U F E).hom =
      ((λ_ U).hom ≫ (ρ_ U).inv) ≫ U ◁ η_ F E := by
  have e := cup_rot (F := F) b.hom
  calc _ = (λ_ U).hom ≫ (𝟙 U ⊗≫ η_ F E ▷ U ⊗≫ F ◁ b.hom ⊗≫ 𝟙 (F ⊗ U ⊗ E)) ⊗≫ b'.hom ▷ E ⊗≫
        𝟙 _ := by monoidal
    _ = (λ_ U).hom ≫ 𝟙 U ⊗≫ U ◁ η_ F E ⊗≫ (b'.inv ≫ b'.hom) ▷ E ⊗≫ 𝟙 _ := by
        rw [e, h]; monoidal
    _ = _ := by rw [Iso.inv_hom_id]; monoidal

/-- the cap is central -/
theorem cap_central {U : C} (b : E ⊗ U ≅ U ⊗ E) (b' : F ⊗ U ≅ U ⊗ F) (h : b'.inv = rot F b.hom) :
    ε_ F E ▷ U ≫ (λ_ U).hom ≫ (ρ_ U).inv =
      ((α_ E F U).hom ≫ E ◁ b'.hom ≫ (α_ E U F).inv ≫ b.hom ▷ F ≫ (α_ U E F).hom) ≫
        U ◁ ε_ F E := by
  have e := rot_cap (F := F) b.hom
  symm
  calc _ = 𝟙 _ ⊗≫ E ◁ b'.hom ⊗≫ (𝟙 (E ⊗ U ⊗ F) ⊗≫ b.hom ▷ F ⊗≫ U ◁ ε_ F E ⊗≫ 𝟙 U) ⊗≫ 𝟙 _ := by
        monoidal
    _ = 𝟙 _ ⊗≫ E ◁ (b'.hom ≫ b'.inv) ⊗≫ ε_ F E ▷ U ⊗≫ 𝟙 _ := by rw [e, h]; monoidal
    _ = _ := by rw [Iso.hom_inv_id]; monoidal

theorem central_braid (S : E ⊗ E ≅ E ⊗ E) (h : leftCross S.hom E ≫ (E ◁ S.hom) ≫ leftCross S.hom E =
      (E ◁ S.hom) ≫ leftCross S.hom E ≫ (E ◁ S.hom)) :
    S.hom ▷ E ≫ (α_ E E E ≪≫ whiskerLeftIso E S ≪≫ (α_ E E E).symm ≪≫ whiskerRightIso S E ≪≫
      α_ E E E).hom = (α_ E E E ≪≫ whiskerLeftIso E S ≪≫ (α_ E E E).symm ≪≫ whiskerRightIso S E ≪≫
        α_ E E E).hom ≫ E ◁ S.hom := by
  rw [← cancel_epi (α_ E E E).inv]
  simpa [leftCross] using h

/-- an inverse of a central morphism is central -/
theorem comm_inv {X Y : Center C} (g : X.1 ⟶ Y.1) (f : Y.1 ⟶ X.1) (hfg : f ≫ g = 𝟙 _)
    (hgf : g ≫ f = 𝟙 _) {U : C} (h : g ▷ U ≫ (Y.2.β U).hom = (X.2.β U).hom ≫ U ◁ g) :
    f ▷ U ≫ (X.2.β U).hom = (Y.2.β U).hom ≫ U ◁ f := by
  calc _ = f ▷ U ≫ ((X.2.β U).hom ≫ U ◁ g) ≫ U ◁ f := by
        rw [Category.assoc, ← MonoidalCategory.whiskerLeft_comp, hgf,
          MonoidalCategory.whiskerLeft_id, Category.comp_id]
    _ = _ := by
        rw [← h, Category.assoc, ← comp_whiskerRight_assoc, hfg, id_whiskerRight, Category.id_comp]

end Generic

variable {R : Type*} [CommRing R] {q qi t ti δ : R}

namespace Letters

local notation "𝐄" => OSCat.E q qi t δ
local notation "𝐅" => OSCat.F q qi t δ
set_option quotPrecheck false
local notation "𝐒" => (OSCat.cross q qi t δ).S
local notation "𝐓" => (OSCat.datum q qi t δ).T

/-- the letters in the centre -/
def cl (hg : Good q qi t ti δ) (b : Bool) : Center (OSCat q qi t δ) := ⟨⟨[b]⟩, letter hg b⟩

theorem cl_unital (hg : Good q qi t ti δ) (b : Bool) : Unital (cl hg b).2 := by
  cases b
  · exact hbw_nil (cF hg)
  · exact hbw_nil (cE hg)

theorem cl_dual (hg : Good q qi t ti δ) (U : OSCat q qi t δ) :
    ((cl hg false).2.β U).inv = rot (E := 𝐄) 𝐅 ((cl hg true).2.β U).hom := hbwF_inv hg U.w

/-- comm from the letter `E` -/
theorem comm_of_E {X Y : Center (OSCat q qi t δ)} (hX : Unital X.2) (hY : Unital Y.2)
    (f : X.1 ⟶ Y.1) (h : f ▷ 𝐄 ≫ (Y.2.β 𝐄).hom = (X.2.β 𝐄).hom ≫ 𝐄 ◁ f)
    (U : OSCat q qi t δ) : f ▷ U ≫ (Y.2.β U).hom = (X.2.β U).hom ≫ U ◁ f := by
  obtain ⟨w⟩ := U
  induction w with
  | nil => exact comm_unit hX hY f
  | cons b w ih =>
    refine comm_tensor (U := ⟨[b]⟩) (V := ⟨w⟩) f ?_ ih
    cases b
    · exact comm_dual (E := 𝐄) (F := 𝐅) hX hY f h
    · exact h

def cC (hg : Good q qi t ti δ) : 𝟙_ (Center (OSCat q qi t δ)) ⟶ cl hg false ⊗ cl hg true where
  f := η_ 𝐅 𝐄
  comm U := cup_central (F := 𝐅) (E := 𝐄) ((cl hg true).2.β U) ((cl hg false).2.β U) (cl_dual hg U)

def cD (hg : Good q qi t ti δ) : cl hg true ⊗ cl hg false ⟶ 𝟙_ (Center (OSCat q qi t δ)) where
  f := ε_ 𝐅 𝐄
  comm U := cap_central (F := 𝐅) (E := 𝐄) ((cl hg true).2.β U) ((cl hg false).2.β U) (cl_dual hg U)

theorem letter_single (hg : Good q qi t ti δ) : ((cl hg true).2.β 𝐄).hom = 𝐒 :=
  hbw_single (cE hg) true

def cS (hg : Good q qi t ti δ) : cl hg true ⊗ cl hg true ⟶ cl hg true ⊗ cl hg true where
  f := 𝐒
  comm := comm_of_E ((cl_unital hg true).tensor (cl_unital hg true))
    ((cl_unital hg true).tensor (cl_unital hg true)) 𝐒 (by
      have e : (cl hg true).2.β 𝐄 = SIso hg := Iso.ext (letter_single hg)
      rw [Center.tensor_β, e]
      exact central_braid (SIso hg) (OSCat.cross q qi t δ).braid)

/-- the rotated crossing in the centre -/
def cR (hg : Good q qi t ti δ) : cl hg true ⊗ cl hg false ⟶ cl hg false ⊗ cl hg true :=
  (λ_ _).inv ≫ cC hg ▷ _ ≫ (α_ _ _ _).hom ≫ cl hg false ◁ ((α_ _ _ _).inv ≫
    cS hg ▷ cl hg false ≫ (α_ _ _ _).hom) ≫ (α_ _ _ _).inv ≫ (cl hg false ⊗ cl hg true) ◁ cD hg ≫
      (ρ_ _).hom

theorem cR_f (hg : Good q qi t ti δ) : (cR hg).f = rot 𝐅 𝐒 := by
  simp only [cR, Center.comp_f, Center.leftUnitor_inv_f, Center.whiskerRight_f,
    Center.associator_hom_f, Center.whiskerLeft_f, Center.associator_inv_f, Center.rightUnitor_hom_f]
  change (λ_ (𝐄 ⊗ 𝐅)).inv ≫ η_ 𝐅 𝐄 ▷ (𝐄 ⊗ 𝐅) ≫ (α_ 𝐅 𝐄 (𝐄 ⊗ 𝐅)).hom ≫ 𝐅 ◁ ((α_ 𝐄 𝐄 𝐅).inv ≫
    𝐒 ▷ 𝐅 ≫ (α_ 𝐄 𝐄 𝐅).hom) ≫ (α_ 𝐅 𝐄 (𝐄 ⊗ 𝐅)).inv ≫ (𝐅 ⊗ 𝐄) ◁ ε_ 𝐅 𝐄 ≫ (ρ_ (𝐅 ⊗ 𝐄)).hom = _
  rw [rot]; monoidal

def cT (hg : Good q qi t ti δ) : cl hg false ⊗ cl hg true ⟶ cl hg true ⊗ cl hg false where
  f := 𝐓
  comm U := comm_inv (X := cl hg true ⊗ cl hg false) (Y := cl hg false ⊗ cl hg true)
    (rot 𝐅 𝐒) 𝐓 T_rot rot_T (by have h := (cR hg).comm U; rwa [cR_f] at h)

/-! ### Words in the centre -/

/-- every word in the centre -/
def cw (hg : Good q qi t ti δ) : ∀ w : Word, HalfBraiding (⟨w⟩ : OSCat q qi t δ)
  | [] => (𝟙_ (Center (OSCat q qi t δ))).2
  | b :: w => (cl hg b ⊗ (⟨⟨w⟩, cw hg w⟩ : Center (OSCat q qi t δ))).2

/-- the braiding -/
def br (hg : Good q qi t ti δ) (X Y : OSCat q qi t δ) : X ⊗ Y ≅ Y ⊗ X := (cw hg X.w).β Y

/-- naturality of the braiding in the left variable, as a property of a morphism -/
def CenAt (hg : Good q qi t ti δ) {X Y : OSCat q qi t δ} (f : X ⟶ Y) : Prop :=
  ∀ U, f ▷ U ≫ (br hg Y U).hom = (br hg X U).hom ≫ U ◁ f

theorem strip_assoc' (b : Bool) (w w' : Word) (U : OSCat q qi t δ)
    (f : (((⟨[b]⟩ : OSCat q qi t δ) ⊗ ⟨w⟩) ⊗ ⟨w'⟩) ⊗ U ⟶
      U ⊗ (((⟨[b]⟩ : OSCat q qi t δ) ⊗ ⟨w⟩) ⊗ ⟨w'⟩)) :
    (α_ (⟨[b]⟩ : OSCat q qi t δ) ⟨w⟩ ⟨w'⟩).inv ▷ U ≫ f ≫
      U ◁ (α_ (⟨[b]⟩ : OSCat q qi t δ) ⟨w⟩ ⟨w'⟩).hom = f := by
  obtain ⟨f, hf, rfl⟩ := homMk_surjective f
  exact homMk_congr (by pa_simp) _ _

theorem strip_right' (b : Bool) (U : OSCat q qi t δ)
    (f : (⟨[b]⟩ : OSCat q qi t δ) ⊗ U ⟶ U ⊗ (⟨[b]⟩ : OSCat q qi t δ)) :
    (ρ_ (⟨[b]⟩ : OSCat q qi t δ)).hom ▷ U ≫ f ≫ U ◁ (ρ_ (⟨[b]⟩ : OSCat q qi t δ)).inv = f := by
  obtain ⟨f, hf, rfl⟩ := homMk_surjective f
  exact homMk_congr (by pa_simp) _ _

theorem strip_left' (w : Word) (U : OSCat q qi t δ)
    (f : (⟨w⟩ : OSCat q qi t δ) ⊗ U ⟶ U ⊗ (⟨w⟩ : OSCat q qi t δ)) :
    (λ_ (⟨w⟩ : OSCat q qi t δ)).hom ▷ U ≫ f ≫ U ◁ (λ_ (⟨w⟩ : OSCat q qi t δ)).inv = f := by
  obtain ⟨f, hf, rfl⟩ := homMk_surjective f
  exact homMk_congr (by pa_simp) _ _

theorem cw_single (hg : Good q qi t ti δ) (b : Bool) (U : OSCat q qi t δ) :
    ((cw hg [b]).β U).hom = ((cl hg b).2.β U).hom := by
  have h := (ρ_ (cl hg b)).hom.comm U
  have h' : ((cl hg b ⊗ 𝟙_ (Center (OSCat q qi t δ))).2.β U).hom =
      (ρ_ (cl hg b).1).hom ▷ U ≫ ((cl hg b).2.β U).hom ≫ U ◁ (ρ_ (cl hg b).1).inv := by
    rw [← Category.assoc, ← Center.rightUnitor_hom_f, h, Category.assoc,
      ← MonoidalCategory.whiskerLeft_comp, Center.rightUnitor_hom_f, Iso.hom_inv_id,
      MonoidalCategory.whiskerLeft_id, Category.comp_id]
  exact h'.trans (strip_right' b U _)

/-- a word as an object of the centre -/
abbrev cwo (hg : Good q qi t ti δ) (w : Word) : Center (OSCat q qi t δ) := ⟨⟨w⟩, cw hg w⟩

theorem conj_of_iso {X Y : Center (OSCat q qi t δ)} (e : X ≅ Y) (U : OSCat q qi t δ) :
    (X.2.β U).hom = e.hom.f ▷ U ≫ (Y.2.β U).hom ≫ U ◁ e.inv.f := by
  have h := e.hom.comm U
  rw [← Category.assoc, h, Category.assoc, ← MonoidalCategory.whiskerLeft_comp, ← Center.comp_f,
    e.hom_inv_id, Center.id_f, MonoidalCategory.whiskerLeft_id, Category.comp_id]

theorem tensor_congr {U A : OSCat q qi t δ} {z z' : HalfBraiding A} (X : Center (OSCat q qi t δ))
    (h : (z.β U).hom = (z'.β U).hom) :
    ((X ⊗ (⟨A, z⟩ : Center (OSCat q qi t δ))).2.β U).hom =
      ((X ⊗ (⟨A, z'⟩ : Center (OSCat q qi t δ))).2.β U).hom := by
  have : z.β U = z'.β U := Iso.ext h
  (try simp only [Center.tensor_β, this])

theorem cw_append (hg : Good q qi t ti δ) (w w' : Word) (U : OSCat q qi t δ) :
    ((cw hg (w ++ w')).β U).hom = ((cwo hg w ⊗ cwo hg w').2.β U).hom := by
  induction w with
  | nil =>
    have h := conj_of_iso (λ_ (cwo hg w')) U
    rw [Center.leftUnitor_hom_f, Center.leftUnitor_inv_f] at h
    exact (h.trans (strip_left' w' U _)).symm
  | cons b w ih =>
    have h := conj_of_iso (α_ (cl hg b) (cwo hg w) (cwo hg w')).symm U
    rw [Iso.symm_hom, Iso.symm_inv, Center.associator_hom_f, Center.associator_inv_f] at h
    exact (tensor_congr (z := cw hg (w ++ w')) (z' := (cwo hg w ⊗ cwo hg w').2) (cl hg b) ih).trans
      (h.trans (strip_assoc' b w w' U _))

theorem cw_pair (hg : Good q qi t ti δ) (a b : Bool) (U : OSCat q qi t δ) :
    ((cw hg [a, b]).β U).hom = ((cl hg a ⊗ cl hg b).2.β U).hom :=
  tensor_congr (z := cw hg [b]) (z' := (cl hg b).2) (cl hg a) (cw_single hg b U)

theorem cen_S (hg : Good q qi t ti δ) : CenAt hg (OSCat.gen .S : (⟨_⟩ : OSCat q qi t δ) ⟶ _) :=
  fun U => (congrArg (_ ≫ ·) (cw_pair hg true true U)).trans
    (((cS hg).comm U).trans (congrArg (· ≫ _) (cw_pair hg true true U)).symm)

theorem cen_T (hg : Good q qi t ti δ) : CenAt hg (OSCat.gen .T : (⟨_⟩ : OSCat q qi t δ) ⟶ _) :=
  fun U => (congrArg (_ ≫ ·) (cw_pair hg true false U)).trans
    (((cT hg).comm U).trans (congrArg (· ≫ _) (cw_pair hg false true U)).symm)

theorem cen_C (hg : Good q qi t ti δ) : CenAt hg (OSCat.gen .C : (⟨_⟩ : OSCat q qi t δ) ⟶ _) :=
  fun U => (congrArg (_ ≫ ·) (cw_pair hg false true U)).trans ((cC hg).comm U)

theorem cen_D (hg : Good q qi t ti δ) : CenAt hg (OSCat.gen .D : (⟨_⟩ : OSCat q qi t δ) ⟶ _) :=
  fun U => ((cD hg).comm U).trans (congrArg (· ≫ _) (cw_pair hg true false U)).symm

theorem cen_gen (hg : Good q qi t ti δ) (g : Gen) : CenAt hg (OSCat.gen g) := by
  cases g
  exacts [cen_S hg, cen_T hg, cen_C hg, cen_D hg]

theorem cw_layer (hg : Good q qi t ti δ) (l m r : Word) (U : OSCat q qi t δ) :
    ((cw hg (l ++ (m ++ r))).β U).hom = ((cwo hg l ⊗ (cwo hg m ⊗ cwo hg r)).2.β U).hom :=
  (cw_append hg l (m ++ r) U).trans
    (tensor_congr (z := cw hg (m ++ r)) (z' := (cwo hg m ⊗ cwo hg r).2) (cwo hg l)
      (cw_append hg m r U))

/-- **Every morphism is central**: the braiding is natural on the left. -/
theorem cen (hg : Good q qi t ti δ) {Y Z : OSCat q qi t δ} (f : Y ⟶ Z) : CenAt hg f := by
  refine hom_induction (P := fun {Y Z} f => CenAt hg f) ?_ ?_ ?_ ?_ ?_ ?_ f
  · intro Y Z U; simp
  · intro Y Z f g hf hg U
    rw [MonoidalPreadditive.whiskerLeft_add, MonoidalPreadditive.add_whiskerRight,
      Preadditive.add_comp, Preadditive.comp_add, hf, hg]
  · intro Y Z r f hf U
    rw [MonoidalLinear.whiskerLeft_smul, MonoidalLinear.smul_whiskerRight, Linear.smul_comp,
      Linear.comp_smul, hf]
  · intro Y Z W f g hf hg U
    rw [MonoidalCategory.whiskerLeft_comp, comp_whiskerRight, Category.assoc, hg, reassoc_of% (hf U)]
  · intro Y Z h U; subst h; simp
  · intro ⟨l, g, r⟩
    rw [layer_eq]
    intro U
    let a : cwo hg g.src ⟶ cwo hg g.tgt := ⟨OSCat.gen g, cen_gen hg g⟩
    exact (congrArg (_ ≫ ·) (cw_layer hg l g.tgt r U)).trans
      (((cwo hg l ◁ (a ▷ cwo hg r)).comm U).trans
        (congrArg (· ≫ _) (cw_layer hg l g.src r U)).symm)

/-- **The oriented skein category is braided.** -/
abbrev braided (hg : Good q qi t ti δ) : BraidedCategory (OSCat q qi t δ) where
  braiding := br hg
  braiding_naturality_right X _ _ f := (cw hg X.w).naturality f
  braiding_naturality_left f U := cen hg f U
  hexagon_forward X Y Z := by
    have h := (cw hg X.w).monoidal Y Z
    unfold br
    rw [h]; simp
  hexagon_reverse X Y Z := by
    have h : (br hg (X ⊗ Y) Z).hom = _ := cw_append hg X.w Y.w Z
    rw [h, Center.tensor_β]; simp [br]

/-- The braiding of two upward strands is the positive crossing. -/
theorem br_EE (hg : Good q qi t ti δ) : (br hg 𝐄 𝐄).hom = 𝐒 :=
  (cw_single hg true 𝐄).trans (letter_single hg)

end Letters

end

end QOU.OrientedSkein.OS
