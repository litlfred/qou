/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.OS.Braiding
import MathlibExt.TwistTensor

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The oriented skein category is ribbon

* `th`: the twist, `t` on each strand. It is natural (`th_nat`), because a curl next to a cup or a cap
  has the value `t² (1 - (q - qi) t⁻¹ δ) = 1` (`scal`).
* `rigid`: the dual of a word is the reversed word with opposite orientations.
* `ribbon`: twist and duals are compatible.

All of this holds over every commutative ring, for parameters with `Good q qi t ti δ`.

-- Ref: [morton-2001-skein-murphy] Morton, Skein theory and the Murphy operators
-/

namespace QOU.OrientedSkein.OS

open CategoryTheory MonoidalCategory MathlibExt.TwistTensor

noncomputable section

variable {R : Type*} [CommRing R] {q qi t ti δ : R}

namespace Letters

local notation "𝐄" => OSCat.E q qi t δ
local notation "𝐅" => OSCat.F q qi t δ
set_option quotPrecheck false
local notation "𝐒" => (OSCat.cross q qi t δ).S
local notation "𝐓" => (OSCat.datum q qi t δ).T

theorem stripE_assoc (b : Bool) (w w' : Word)
    (f : ((⟨[b]⟩ : OSCat q qi t δ) ⊗ ⟨w⟩) ⊗ ⟨w'⟩ ⟶ ((⟨[b]⟩ : OSCat q qi t δ) ⊗ ⟨w⟩) ⊗ ⟨w'⟩) :
    (α_ (⟨[b]⟩ : OSCat q qi t δ) ⟨w⟩ ⟨w'⟩).inv ≫ f ≫
      (α_ (⟨[b]⟩ : OSCat q qi t δ) ⟨w⟩ ⟨w'⟩).hom = f := by
  obtain ⟨f, hf, rfl⟩ := homMk_surjective f
  exact homMk_congr (by pa_simp) _ _

theorem stripE_right (b : Bool) (f : (⟨[b]⟩ : OSCat q qi t δ) ⟶ ⟨[b]⟩) :
    (ρ_ (⟨[b]⟩ : OSCat q qi t δ)).hom ≫ f ≫ (ρ_ (⟨[b]⟩ : OSCat q qi t δ)).inv = f := by
  obtain ⟨f, hf, rfl⟩ := homMk_surjective f
  exact homMk_congr (by pa_simp) _ _

theorem stripE_left (w : Word) (f : (⟨w⟩ : OSCat q qi t δ) ⟶ ⟨w⟩) :
    (λ_ (⟨w⟩ : OSCat q qi t δ)).hom ≫ f ≫ (λ_ (⟨w⟩ : OSCat q qi t δ)).inv = f := by
  obtain ⟨f, hf, rfl⟩ := homMk_surjective f
  exact homMk_congr (by pa_simp) _ _

/-- the twist of a tensor product in the skein category -/
def two (hg : Good q qi t ti δ) {X Y : OSCat q qi t δ} (a : X ⟶ X) (b : Y ⟶ Y) :
    X ⊗ Y ⟶ X ⊗ Y := letI := braided hg; tw a b

/-- the twist of a letter -/
def sc (t : R) (b : Bool) : (⟨[b]⟩ : OSCat q qi t δ) ⟶ ⟨[b]⟩ := t • 𝟙 (⟨[b]⟩ : OSCat q qi t δ)

/-- the twist of a word -/
def th (hg : Good q qi t ti δ) : ∀ w : Word, (⟨w⟩ : OSCat q qi t δ) ⟶ ⟨w⟩
  | [] => 𝟙 (𝟙_ (OSCat q qi t δ))
  | b :: w => two hg (X := ⟨[b]⟩) (Y := ⟨w⟩) (sc t b) (th hg w)

theorem th_single (hg : Good q qi t ti δ) (b : Bool) :
    th hg [b] = t • 𝟙 (⟨[b]⟩ : OSCat q qi t δ) := by
  letI := braided hg
  exact (tw_id_right (sc t b)).trans (stripE_right b _)

theorem th_append (hg : Good q qi t ti δ) (w w' : Word) :
    th hg (w ++ w') = two hg (X := ⟨w⟩) (Y := ⟨w'⟩) (th hg w) (th hg w') := by
  letI := braided hg
  induction w with
  | nil => exact ((tw_id_left (th hg w')).trans (stripE_left w' _)).symm
  | cons b w ih =>
    exact (congrArg (two hg (X := ⟨[b]⟩) (Y := ⟨w ++ w'⟩) (sc t b)) ih).trans
      ((tw_assoc _ _ _).trans (stripE_assoc b w w' _))

theorem th_pair (hg : Good q qi t ti δ) (a b : Bool) :
    th hg [a, b] = (t * t) • ((br hg ⟨[a]⟩ ⟨[b]⟩).hom ≫ (br hg ⟨[b]⟩ ⟨[a]⟩).hom) := by
  refine (congrArg (two hg (X := ⟨[a]⟩) (Y := ⟨[b]⟩) (sc t a)) (th_single hg b)).trans ?_
  change (br hg ⟨[a]⟩ ⟨[b]⟩).hom ≫ (br hg ⟨[b]⟩ ⟨[a]⟩).hom ≫ (t • 𝟙 _ ⊗ₘ t • 𝟙 _) = _
  have : (t • 𝟙 (⟨[a]⟩ : OSCat q qi t δ) ⊗ₘ t • 𝟙 (⟨[b]⟩ : OSCat q qi t δ)) = (t * t) • 𝟙 _ := by
    rw [tensorHom_def, MonoidalLinear.smul_whiskerRight, MonoidalLinear.whiskerLeft_smul]
    simp [smul_smul]
  rw [this]; simp

theorem br_FE (hg : Good q qi t ti δ) : (br hg 𝐅 𝐄).hom = 𝐓 :=
  (cw_single hg false 𝐄).trans (hbw_single (cF hg) true)

theorem br_EF (hg : Good q qi t ti δ) :
    (br hg 𝐄 𝐅).hom = rot 𝐅 𝐒 - (q - qi) • (ε_ 𝐅 𝐄 ≫ η_ 𝐅 𝐄) :=
  (cw_single hg true 𝐅).trans ((hbw_single (cE hg) false).trans rfl)

/-- naturality of the twist at a morphism -/
def ThAt (hg : Good q qi t ti δ) {Y Z : OSCat q qi t δ} (f : Y ⟶ Z) : Prop :=
  th hg Y.w ≫ f = f ≫ th hg Z.w

theorem scal (hg : Good q qi t ti δ) : (t * t) * (1 - (q - qi) * (ti * δ)) = 1 := by
  linear_combination (-(t * t * ti)) * hg.hδ + (t * ti - t * t + 1 ) * hg.ht

theorem th_S (hg : Good q qi t ti δ) : ThAt hg (OSCat.gen .S : (⟨_⟩ : OSCat q qi t δ) ⟶ _) := by
  refine (congrArg (· ≫ _) (th_pair hg true true)).trans
    (Eq.trans ?_ (congrArg (_ ≫ ·) (th_pair hg true true)).symm)
  change ((t * t) • ((br hg 𝐄 𝐄).hom ≫ (br hg 𝐄 𝐄).hom)) ≫ 𝐒 =
    𝐒 ≫ ((t * t) • ((br hg 𝐄 𝐄).hom ≫ (br hg 𝐄 𝐄).hom))
  rw [br_EE]; simp

theorem th_T (hg : Good q qi t ti δ) : ThAt hg (OSCat.gen .T : (⟨_⟩ : OSCat q qi t δ) ⟶ _) := by
  refine (congrArg (· ≫ _) (th_pair hg false true)).trans
    (Eq.trans ?_ (congrArg (_ ≫ ·) (th_pair hg true false)).symm)
  change ((t * t) • ((br hg 𝐅 𝐄).hom ≫ (br hg 𝐄 𝐅).hom)) ≫ 𝐓 =
    𝐓 ≫ ((t * t) • ((br hg 𝐄 𝐅).hom ≫ (br hg 𝐅 𝐄).hom))
  rw [br_FE]; simp

theorem th_C (hg : Good q qi t ti δ) : ThAt hg (OSCat.gen .C : (⟨_⟩ : OSCat q qi t δ) ⟶ _) := by
  refine Eq.trans ?_ (congrArg (_ ≫ ·) (th_pair hg false true)).symm
  change 𝟙 (𝟙_ (OSCat q qi t δ)) ≫ η_ 𝐅 𝐄 =
    η_ 𝐅 𝐄 ≫ ((t * t) • ((br hg 𝐅 𝐄).hom ≫ (br hg 𝐄 𝐅).hom))
  have h := congrArg (· ≫ η_ 𝐅 𝐄) (loop_eq hg)
  simp only [Category.assoc, Linear.smul_comp] at h
  rw [br_FE, br_EF, Preadditive.comp_sub, T_rot, Linear.comp_smul, Linear.comp_smul,
    Preadditive.comp_sub, Linear.comp_smul, h, smul_smul, Category.comp_id]
  have := congrArg (· • η_ 𝐅 𝐄) (scal hg)
  beta_reduce at this
  rw [mul_sub, sub_smul, mul_one, one_smul] at this
  simp only [mul_smul] at this
  simp only [Category.id_comp, smul_sub, mul_smul]
  exact this.symm

theorem th_D (hg : Good q qi t ti δ) : ThAt hg (OSCat.gen .D : (⟨_⟩ : OSCat q qi t δ) ⟶ _) := by
  refine (congrArg (· ≫ _) (th_pair hg true false)).trans ?_
  change ((t * t) • ((br hg 𝐄 𝐅).hom ≫ (br hg 𝐅 𝐄).hom)) ≫ ε_ 𝐅 𝐄 =
    ε_ 𝐅 𝐄 ≫ 𝟙 (𝟙_ (OSCat q qi t δ))
  have h := congrArg (ε_ 𝐅 𝐄 ≫ ·) (loop_eq hg)
  simp only [Linear.comp_smul] at h
  rw [br_FE, br_EF, Preadditive.sub_comp, rot_T, Linear.smul_comp, Linear.smul_comp,
    Preadditive.sub_comp, Linear.smul_comp, Category.assoc, Category.assoc, h, smul_smul,
    Category.id_comp]
  have := congrArg (· • ε_ 𝐅 𝐄) (scal hg)
  beta_reduce at this
  rw [mul_sub, sub_smul, mul_one, one_smul] at this
  simp only [mul_smul] at this
  simp only [Category.comp_id, smul_sub, mul_smul]
  exact this

theorem th_gen (hg : Good q qi t ti δ) (g : Gen) : ThAt hg (OSCat.gen g) := by
  cases g
  exacts [th_S hg, th_T hg, th_C hg, th_D hg]

theorem th_layer (hg : Good q qi t ti δ) (l m r : Word) :
    th hg (l ++ (m ++ r)) = two hg (X := ⟨l⟩) (Y := (⟨m⟩ : OSCat q qi t δ) ⊗ ⟨r⟩) (th hg l)
      (two hg (X := ⟨m⟩) (Y := ⟨r⟩) (th hg m) (th hg r)) :=
  (th_append hg l (m ++ r)).trans (congrArg (two hg (X := ⟨l⟩) (Y := ⟨m ++ r⟩) (th hg l)) (th_append hg m r))

/-- The twist is natural. -/
theorem th_nat (hg : Good q qi t ti δ) {Y Z : OSCat q qi t δ} (f : Y ⟶ Z) : ThAt hg f := by
  refine hom_induction (P := fun {Y Z} f => ThAt hg f) ?_ ?_ ?_ ?_ ?_ ?_ f
  · intro Y Z; simp [ThAt]
  · intro Y Z f g hf hg
    simp only [ThAt] at *
    rw [Preadditive.add_comp, Preadditive.comp_add, hf, hg]
  · intro Y Z r f hf
    simp only [ThAt] at *
    rw [Linear.smul_comp, Linear.comp_smul, hf]
  · intro Y Z W f g hf hg
    simp only [ThAt] at *
    rw [Category.assoc, ← hg, reassoc_of% hf]
  · intro Y Z h; subst h; simp [ThAt]
  · intro ⟨l, g, r⟩
    rw [layer_eq]
    letI := braided hg
    exact (congrArg (· ≫ _) (th_layer hg l g.src r)).trans
      ((tw_whiskerLeft (th hg l) (tw_whiskerRight (th hg r) (th_gen hg g))).trans
        (congrArg (_ ≫ ·) (th_layer hg l g.tgt r)).symm)

theorem br_iso (hg : Good q qi t ti δ) (X Y : OSCat q qi t δ) {a : X ⟶ X} {b : Y ⟶ Y}
    (ha : IsIso a) (hb : IsIso b) : IsIso (two hg a b) := by
  letI := braided hg
  exact tw_isIso a b

theorem th_isIso (hg : Good q qi t ti δ) (w : Word) : IsIso (th hg w) := by
  induction w with
  | nil => exact inferInstanceAs (IsIso (𝟙 (𝟙_ (OSCat q qi t δ))))
  | cons b w ih =>
    refine br_iso hg _ _ ⟨ti • 𝟙 _, ?_, ?_⟩ ih <;> unfold sc
    · simp [smul_smul, hg.ht, mul_comm ti t]
    · simp [smul_smul, hg.ht, mul_comm ti t]

/-! ### Duals -/

/-- the dual word -/
def dualW : Word → Word
  | [] => []
  | b :: w => dualW w ++ [!b]

/-- the dual of a letter -/
def pairL (hg : Good q qi t ti δ) : ∀ b : Bool,
    ExactPairing (⟨[b]⟩ : OSCat q qi t δ) (⟨[!b]⟩ : OSCat q qi t δ)
  | false => (inferInstance : ExactPairing 𝐅 𝐄)
  | true => letI := braided hg; BraidedCategory.exactPairing_swap 𝐅 𝐄

/-- the dual of a word -/
def pairW (hg : Good q qi t ti δ) : ∀ w : Word,
    ExactPairing (⟨w⟩ : OSCat q qi t δ) (⟨dualW w⟩ : OSCat q qi t δ)
  | [] => (inferInstance : ExactPairing (𝟙_ (OSCat q qi t δ)) (𝟙_ (OSCat q qi t δ)))
  | b :: w => letI := pairL hg b; letI := pairW hg w
      MathlibExt.tensorExactPairing (⟨[b]⟩ : OSCat q qi t δ) ⟨[!b]⟩ ⟨w⟩ ⟨dualW w⟩

theorem mateL (hg : Good q qi t ti δ) (b : Bool) : letI := pairL hg b
    IsMate (⟨[b]⟩ : OSCat q qi t δ) ⟨[!b]⟩ (t • 𝟙 _) (t • 𝟙 _) := by
  letI := pairL hg b
  unfold IsMate
  rw [MonoidalLinear.smul_whiskerRight, MonoidalLinear.whiskerLeft_smul]; simp

theorem mateW (hg : Good q qi t ti δ) (w : Word) : letI := pairW hg w
    IsMate (⟨w⟩ : OSCat q qi t δ) ⟨dualW w⟩ (th hg w) (th hg (dualW w)) := by
  induction w with
  | nil =>
    change η_ (𝟙_ (OSCat q qi t δ)) (𝟙_ _) ≫ 𝟙 (𝟙_ (OSCat q qi t δ)) ▷ _ =
      η_ (𝟙_ (OSCat q qi t δ)) (𝟙_ _) ≫ _ ◁ 𝟙 (𝟙_ (OSCat q qi t δ))
    simp
  | cons b w ih =>
    letI := braided hg
    letI := pairL hg b
    letI := pairW hg w
    have e : th hg (dualW (b :: w)) = two hg (th hg (dualW w)) (t • 𝟙 _) :=
      (th_append hg (dualW w) [!b]).trans (congrArg _ (th_single hg (!b)))
    have := IsMate.tw (mateL hg b) ih
    change (pairW hg (b :: w)).coevaluation' ≫ _ = (pairW hg (b :: w)).coevaluation' ≫ _
    exact this.trans (congrArg (fun f => (pairW hg (b :: w)).coevaluation' ≫ _ ◁ f) e.symm)

/-- **The oriented skein category is right rigid.** -/
abbrev rigid (hg : Good q qi t ti δ) : RightRigidCategory (OSCat q qi t δ) where
  rightDual X := { rightDual := ⟨dualW X.w⟩, exact := pairW hg X.w }

/-- **The oriented skein category is ribbon**, with the twist `t` on each strand. -/
abbrev ribbon (hg : Good q qi t ti δ) :
    letI := braided hg; letI := rigid hg
    MathlibExt.RibbonCategory (OSCat q qi t δ) :=
  letI := braided hg; letI := rigid hg
  { twist := fun X => th hg X.w
    twist_isIso := fun X => th_isIso hg X.w
    twist_unit := rfl
    twist_naturality := fun f => th_nat hg f
    twist_tensor := fun X Y => th_append hg X.w Y.w
    twist_dual := fun X => by
      letI := pairW hg X.w
      exact IsMate.eq (mateW hg X.w) }

end Letters

end

end QOU.OrientedSkein.OS
