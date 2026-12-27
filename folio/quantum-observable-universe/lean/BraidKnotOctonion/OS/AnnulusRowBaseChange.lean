/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.OS.AnnulusBaseChange
import BraidKnotOctonion.OS.HadjiMortonIndependent

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Change of the coefficient ring for the elements `Q_{λ,μ}`

The change of rings respects the braiding of two strands of one direction (`bc_beta_E`, `bc_beta_F`), so it
respects the closed row idempotents (`bcS_h`, `bcS_h'`) and the elements `Q_{λ,μ}` (`bcS_Q`).

-- Ref: [arxiv-math-0408078v2] Hadji, Morton, A basis for the full Homfly skein of the annulus, §1
-/

namespace QOU.OrientedSkein.OS

open CategoryTheory MonoidalCategory _root_.MathlibExt _root_.MathlibExt.HTr _root_.MathlibExt.MurphySeries
  _root_.MathlibExt.MeridianDeterminant QOU.SchurWeyl QOU.OrientedSkein.Morton QOU.OrientedSkein.AnnulusRow

noncomputable section

universe p r

theorem rot_explicit {C : Type*} [Category C] [MonoidalCategory C] {E F : C} [ExactPairing F E] {U V : C}
    (b : E ⊗ U ⟶ V ⊗ E) : rot F b = (λ_ (U ⊗ F)).inv ≫ η_ F E ▷ (U ⊗ F) ≫ (α_ F E (U ⊗ F)).hom ≫
      F ◁ ((α_ E U F).inv ≫ b ▷ F ≫ (α_ V E F).hom ≫ V ◁ ε_ F E ≫ (ρ_ V).hom) := by
  rw [rot]; monoidal

variable {P : Type p} {R : Type r} [CommRing P] [CommRing R] (ψ : P →+* R)

section
variable {q qi t ti δ : P}

theorem bc_rot {U V : OSCat q qi t δ} (b : OSCat.E q qi t δ ⊗ U ⟶ V ⊗ OSCat.E q qi t δ) :
    bc ψ (rot (OSCat.F q qi t δ) b) =
      rot (OSCat.F (ψ q) (ψ qi) (ψ t) (ψ δ)) (E := OSCat.E (ψ q) (ψ qi) (ψ t) (ψ δ)) (U := U.bcObj ψ) (V := V.bcObj ψ) (bc ψ b) := by
  rw [rot_explicit, rot_explicit]
  simp only [bc_comp, bc_whiskerRight, bc_whiskerLeft]
  simp only [associator_hom, associator_inv, leftUnitor_inv, rightUnitor_hom, bc_canon,
    OSCat.coevaluation_eq, OSCat.evaluation_eq]
  exact congrArg₂ (· ≫ ·) rfl (congrArg₂ (· ≫ ·) (congrArg (· ▷ _) (bc_gen ψ .C)) (congrArg₂ (· ≫ ·) rfl
    (congrArg (_ ◁ ·) (congrArg₂ (· ≫ ·) rfl (congrArg₂ (· ≫ ·) rfl (congrArg₂ (· ≫ ·) rfl
      (congrArg₂ (· ≫ ·) (congrArg (_ ◁ ·) (bc_gen ψ .D)) rfl)))))))

/-- the parameters over the new ring -/
theorem Good.map (hg : Good q qi t ti δ) : Good (ψ q) (ψ qi) (ψ t) (ψ ti) (ψ δ) where
  hq := by rw [← map_mul, hg.hq, map_one]
  ht := by rw [← map_mul, hg.ht, map_one]
  hδ := by rw [← map_sub, ← map_mul, hg.hδ, map_sub]

theorem bc_beta_E (hg : Good q qi t ti δ) :
    letI := Letters.braided hg; letI := Letters.braided (hg.map ψ)
    bc ψ (β_ (OSCat.E q qi t δ) (OSCat.E q qi t δ)).hom =
      (β_ (OSCat.E (ψ q) (ψ qi) (ψ t) (ψ δ)) (OSCat.E (ψ q) (ψ qi) (ψ t) (ψ δ))).hom := by
  letI := Letters.braided hg; letI := Letters.braided (hg.map ψ)
  have h1 : (β_ (OSCat.E q qi t δ) (OSCat.E q qi t δ)).hom = OSCat.gen .S := Letters.br_EE hg
  have h2 : (β_ (OSCat.E (ψ q) (ψ qi) (ψ t) (ψ δ)) (OSCat.E (ψ q) (ψ qi) (ψ t) (ψ δ))).hom = OSCat.gen .S :=
    Letters.br_EE (hg.map ψ)
  rw [h1, h2]; exact bc_gen ψ .S

theorem beta_F (hg : Good q qi t ti δ) :
    letI := Letters.braided hg
    (β_ (OSCat.F q qi t δ) (OSCat.F q qi t δ)).hom =
      rot (OSCat.F q qi t δ) (rot (OSCat.F q qi t δ) (OSCat.cross q qi t δ).S) := by
  letI := Letters.braided hg
  have e : β_ (OSCat.F q qi t δ) (OSCat.F q qi t δ) = Letters.WIso hg :=
    Iso.ext ((Letters.cw_single hg false _).trans (hbw_single (Letters.cF hg) false))
  rw [e]; rfl

theorem bc_beta_F (hg : Good q qi t ti δ) :
    letI := Letters.braided hg; letI := Letters.braided (hg.map ψ)
    bc ψ (β_ (OSCat.F q qi t δ) (OSCat.F q qi t δ)).hom =
      (β_ (OSCat.F (ψ q) (ψ qi) (ψ t) (ψ δ)) (OSCat.F (ψ q) (ψ qi) (ψ t) (ψ δ))).hom := by
  letI := Letters.braided hg; letI := Letters.braided (hg.map ψ)
  rw [beta_F hg, beta_F (hg.map ψ)]
  exact (bc_rot ψ _).trans (congrArg (rot _) ((bc_rot ψ _).trans (congrArg (rot _) (bc_gen ψ .S))))

/-! ### Powers of one strand -/

set_option allowUnsafeReducibility true in
attribute [local reducible] tpow

variable (E : OSCat q qi t δ)

theorem tpow_w : ∀ n, (tpow E n).w = (tpow (E.bcObj ψ) n).w
  | 0 => rfl
  | n + 1 => congrArg (E.w ++ ·) (tpow_w n)

/-- the powers of a strand over the two rings -/
def cT (n : ℕ) : (tpow E n).bcObj ψ ≅ tpow (E.bcObj ψ) n := canonIso (tpow_w ψ E n)

theorem cT_succ (n : ℕ) : (cT ψ E (n + 1)).hom = E.bcObj ψ ◁ (cT ψ E n).hom := by
  change homMk _ _ = homMk _ _
  exact mk_congr (whiskA_one _ _).symm _ _

variable {E}

/-- `y` is the image of `x` -/
def Im (n : ℕ) (x : tpow E n ⟶ tpow E n) (y : tpow (E.bcObj ψ) n ⟶ tpow (E.bcObj ψ) n) : Prop :=
  bc ψ x ≫ (cT ψ E n).hom = (cT ψ E n).hom ≫ y

variable {ψ} {n : ℕ}

theorem Im.id : Im ψ n (𝟙 (tpow E n)) (𝟙 _) := by
  unfold Im; rw [bc_id, Category.id_comp, Category.comp_id]

theorem Im.comp {x x' : tpow E n ⟶ tpow E n} {y y' : tpow (E.bcObj ψ) n ⟶ tpow (E.bcObj ψ) n}
    (h : Im ψ n x y) (h' : Im ψ n x' y') : Im ψ n (x ≫ x') (y ≫ y') := by
  unfold Im at *; rw [bc_comp, Category.assoc, h', ← Category.assoc, h, Category.assoc]

theorem Im.add {x x' : tpow E n ⟶ tpow E n} {y y' : tpow (E.bcObj ψ) n ⟶ tpow (E.bcObj ψ) n}
    (h : Im ψ n x y) (h' : Im ψ n x' y') : Im ψ n (x + x') (y + y') := by
  unfold Im at *; rw [map_add, Preadditive.add_comp, h, h', Preadditive.comp_add]

theorem Im.smul (c : P) {x : tpow E n ⟶ tpow E n} {y : tpow (E.bcObj ψ) n ⟶ tpow (E.bcObj ψ) n}
    (h : Im ψ n x y) : Im ψ n (c • x) (ψ c • y) := by
  unfold Im at *; rw [map_smulₛₗ, Linear.smul_comp, h, Linear.comp_smul]

theorem Im.up {x : tpow E n ⟶ tpow E n} {y : tpow (E.bcObj ψ) n ⟶ tpow (E.bcObj ψ) n}
    (h : Im ψ n x y) : Im ψ (n + 1) (E ◁ x) (E.bcObj ψ ◁ y) := by
  unfold Im at *
  rw [cT_succ]
  refine (congrArg (· ≫ _) (bc_whiskerLeft ψ E x)).trans ?_
  exact (MonoidalCategory.whiskerLeft_comp _ _ _).symm.trans
    ((congrArg (E.bcObj ψ ◁ ·) h).trans (MonoidalCategory.whiskerLeft_comp _ _ _))

variable [BraidedCategory (OSCat q qi t δ)] [BraidedCategory (OSCat (ψ q) (ψ qi) (ψ t) (ψ δ))]

theorem Im.hd {b : E ⊗ E ⟶ E ⊗ E} {b' : E.bcObj ψ ⊗ E.bcObj ψ ⟶ E.bcObj ψ ⊗ E.bcObj ψ} (hb : bc ψ b = b') :
    Im ψ (n + 2) (AnnulusRow.hd b (tpow E n)) (AnnulusRow.hd b' (tpow (E.bcObj ψ) n)) := by
  have h1 : bc ψ (AnnulusRow.hd b (tpow E n)) = AnnulusRow.hd b' ((tpow E n).bcObj ψ) := by
    rw [← hb]
    unfold AnnulusRow.hd
    simp only [bc_comp, bc_whiskerRight]
    simp only [associator_hom, associator_inv, bc_canon]
  unfold Im
  rw [cT_succ, cT_succ]
  exact (congrArg (· ≫ _) h1).trans (hd_natural b' (cT ψ E n).hom)

theorem clos_conj {C : Type*} [Category C] [Preadditive C] [Linear R C] [MonoidalCategory C] [MonoidalPreadditive C]
    [MonoidalLinear R C] {V W : C} (e : V ≅ W) {x : V ⟶ V} {y : W ⟶ W} (h : x ≫ e.hom = e.hom ≫ y) :
    clos (R := R) x = clos y := by
  have h2 : y = e.inv ≫ x ≫ e.hom := by rw [h, Iso.inv_hom_id_assoc]
  refine (cls_iso e _).symm.trans (congrArg (cls R W) ?_)
  rw [h2]; simp

theorem Im.clos {x : tpow E n ⟶ tpow E n} {y : tpow (E.bcObj ψ) n ⟶ tpow (E.bcObj ψ) n}
    (h : Im ψ n x y) : bcS ψ (𝟙_ _) (𝟙_ _) (AnnulusRow.clos (R := P) x) = AnnulusRow.clos (R := R) y :=
  (bcS_clos ψ x).trans (clos_conj (cT ψ E n) h)

/-- **A tower is determined by its crossings**, so the change of rings maps towers to towers. -/
theorem Tower.im {b : E ⊗ E ⟶ E ⊗ E} {b' : E.bcObj ψ ⊗ E.bcObj ψ ⟶ E.bcObj ψ ⊗ E.bcObj ψ} (hb : bc ψ b = b')
    {c : P} {x : ∀ n, tpow E n ⟶ tpow E n} {y : ∀ n, tpow (E.bcObj ψ) n ⟶ tpow (E.bcObj ψ) n}
    (T : Tower (R := P) E b c x) (T' : Tower (R := R) (E.bcObj ψ) b' (ψ c) y)
    (hc : ∀ n, IsUnit (cc (ψ c) (n + 1))) (hx : x 0 = 𝟙 _) (hy : y 0 = 𝟙 _) : ∀ n, Im ψ n (x n) (y n) := by
  have hG : ∀ n, Im ψ (n + 1) (GamM c T.g n) (GamM (ψ c) T'.g n) := fun n => by
    induction n with
    | zero => exact Im.id (n := 1)
    | succ n ih =>
      rw [GamM_succ T.cross, GamM_succ T'.cross]
      exact Im.id.add ((Im.comp (Im.hd hb) ih.up).smul c)
  intro n
  induction n with
  | zero => rw [hx, hy]; exact Im.id
  | succ n ih =>
    have h1 := ih.up.comp (hG n)
    rw [T.up, T'.up] at h1
    unfold Im at h1 ⊢
    rw [map_smulₛₗ, map_cc, Linear.smul_comp, Linear.comp_smul] at h1
    exact (hc n).smul_left_cancel.1 h1

end

end

end QOU.OrientedSkein.OS
