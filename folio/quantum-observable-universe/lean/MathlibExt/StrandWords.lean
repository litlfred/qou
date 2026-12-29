/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.AffineTowerStrands
import Mathlib.CategoryTheory.MorphismProperty.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Removing the strands that run back

`Strand.Q w n m f` says that a morphism `f : E ⊗ ⋯ ⊗ E ⟶ (E ⊗ ⋯ ⊗ E) ⊗ w` lies in the affine algebra
`P` once every `F` in the word `w` is taken over the other strands and joined to a new strand on the
right. This property survives a crossing, a turn, a new pair of strands and the closing of a pair.
The last is the point where the partial trace (`AffineTower.tr_mem`) enters.
-/

namespace MathlibExt

open CategoryTheory MonoidalCategory

universe v u

variable {R : Type*} [CommRing R] {C : Type u} [Category.{v} C] [Preadditive C] [Linear R C]
  [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear R C]

namespace Strand

variable {E F : C} (S : Strand R E F)

/-- Ways to move the strands `E` and `F` over other objects. -/
structure Moves where
  T : F ⊗ E ≅ E ⊗ F
  ov : ∀ X : C, X ⊗ E ⟶ E ⊗ X
  sh : ∀ X : C, (F ⊗ X) ⊗ E ⟶ X
  cl : ∀ X : C, (E ⊗ X) ⊗ F ⟶ X
  /-- the morphisms that the strands slide over -/
  W : MorphismProperty C
  W_left : ∀ {X Y : C} (Z : C) (g : X ⟶ Y), W g → W (Z ◁ g)
  sh_natural : ∀ {X Y : C} (g : X ⟶ Y), W g → (F ◁ g) ▷ E ≫ sh Y = sh X ≫ g
  ov_nil : ov (𝟙_ C) = (λ_ E).hom ≫ (ρ_ E).inv
  ov_E : ∀ X, ov (E ⊗ X) = (α_ E X E).hom ≫ E ◁ ov X ≫ (α_ E E X).inv ≫ S.p.hom ▷ X ≫ (α_ E E X).hom
  ov_F : ∀ X, ov (F ⊗ X) ▷ E ≫ (α_ E (F ⊗ X) E).hom ≫ E ◁ sh X =
    (α_ (F ⊗ X) E E).hom ≫ (F ⊗ X) ◁ S.p.inv ≫ (α_ (F ⊗ X) E E).inv ≫ sh X ▷ E ≫ ov X
  cl_nil : cl (𝟙_ C) = (ρ_ E).hom ▷ F ≫ S.cap
  cl_E : ∀ X, cl (E ⊗ X) = ((α_ E E X).inv ≫ S.p.inv ▷ X ≫ (α_ E E X).hom) ▷ F ≫
    (α_ E (E ⊗ X) F).hom ≫ E ◁ cl X
  cl_F : ∀ X, cl (F ⊗ X) ▷ E ≫ sh X = (α_ (E ⊗ (F ⊗ X)) F E).hom ≫ (E ⊗ (F ⊗ X)) ◁ T.hom ≫
    (α_ (E ⊗ (F ⊗ X)) E F).inv ≫ ((α_ E (F ⊗ X) E).hom ≫ E ◁ sh X) ▷ F ≫ cl X
  sh_cl : ∀ X, (ρ_ (E ⊗ (F ⊗ X))).inv ≫ (E ⊗ (F ⊗ X)) ◁ S.cup ≫ (α_ (E ⊗ (F ⊗ X)) E F).inv ≫
    ((α_ E (F ⊗ X) E).hom ≫ E ◁ sh X) ▷ F ≫ cl X = (α_ E F X).inv ≫ S.cap ▷ X ≫ (λ_ X).hom
  cup_sh : ∀ X, ((λ_ X).inv ≫ S.cup ▷ X ≫ (α_ E F X).hom) ▷ E ≫ (α_ E (F ⊗ X) E).hom ≫ E ◁ sh X = ov X
  sh_T : ∀ X, ((α_ F E X).inv ≫ T.hom ▷ X ≫ (α_ E F X).hom) ▷ E ≫ (α_ E (F ⊗ X) E).hom ≫ E ◁ sh X =
    sh (E ⊗ X)
  cup_T : E ◁ S.cup ⊗≫ S.p.hom ▷ F ⊗≫ 𝟙 (E ⊗ E ⊗ F) = 𝟙 _ ⊗≫ S.cup ▷ E ⊗≫ E ◁ T.hom

variable {S}

/-- a word in `E` and `F` -/
def ob (E F : C) : List Bool → C
  | [] => 𝟙_ C
  | true :: w => E ⊗ ob E F w
  | false :: w => F ⊗ ob E F w

variable (S) in
/-- lying in the affine algebra -/
def InP (n m : ℕ) (f : U E n ⟶ U E m) : Prop :=
  f = 0 ∨ ∃ h : m = n, End.of (f ≫ eqToHom (congrArg (U E) h)) ∈ S.tower.P n

theorem InP.self {n : ℕ} {f : U E n ⟶ U E n} (h : S.InP n n f) : End.of f ∈ S.tower.P n := by
  rcases h with rfl | ⟨h, h'⟩
  · exact zero_mem _
  · rw [eqToHom_refl, Category.comp_id] at h'; exact h'

theorem InP.mk {n : ℕ} {f : U E n ⟶ U E n} (h : End.of f ∈ S.tower.P n) : S.InP n n f :=
  Or.inr ⟨rfl, by rw [eqToHom_refl, Category.comp_id]; exact h⟩

theorem InP.elim {n m : ℕ} {f : U E n ⟶ U E m} (h : S.InP n m f) : f = 0 ∨ m = n :=
  h.imp id fun ⟨h, _⟩ => h

theorem InP.add {n m : ℕ} {f g : U E n ⟶ U E m} (hf : S.InP n m f) (hg : S.InP n m g) :
    S.InP n m (f + g) := by
  rcases hf.elim with rfl | rfl
  · rwa [zero_add]
  · exact .mk (add_mem hf.self hg.self)

theorem InP.smul {n m : ℕ} (r : R) {f : U E n ⟶ U E m} (hf : S.InP n m f) : S.InP n m (r • f) := by
  rcases hf.elim with rfl | rfl
  · exact Or.inl (smul_zero _)
  · exact .mk ((S.tower.P _).smul_mem hf.self r)

theorem InP.pre {n m : ℕ} {x : U E n ⟶ U E n} (hx : End.of x ∈ S.tower.P n)
    {f : U E n ⟶ U E m} (hf : S.InP n m f) : S.InP n m (x ≫ f) := by
  rcases hf.elim with rfl | rfl
  · exact Or.inl Limits.comp_zero
  · exact .mk ((S.tower.P _).mul_mem hf.self hx)

theorem InP.post {n m : ℕ} {y : U E m ⟶ U E m} (hy : End.of y ∈ S.tower.P m)
    {f : U E n ⟶ U E m} (hf : S.InP n m f) : S.InP n m (f ≫ y) := by
  rcases hf.elim with rfl | rfl
  · exact Or.inl Limits.zero_comp
  · exact .mk ((S.tower.P _).mul_mem hy hf.self)

theorem InP.close {n m : ℕ} {f : U E (n + 1) ⟶ U E (m + 1)} (hf : S.InP (n + 1) (m + 1) f) :
    S.InP n m (S.close f) := by
  rcases hf.elim with rfl | h
  · exact Or.inl (by simpa using S.close_smul 0 (0 : U E n ⊗ E ⟶ U E m ⊗ E))
  · obtain rfl : m = n := by omega
    exact .mk (S.tower.tr_mem m hf.self)

theorem InP.ι {n m : ℕ} {f : U E n ⟶ U E m} (hf : S.InP n m f) : S.InP (n + 1) (m + 1) (f ▷ E) := by
  rcases hf.elim with rfl | rfl
  · exact Or.inl MonoidalPreadditive.zero_whiskerRight
  · exact .mk (S.tower.ι_mem hf.self)

theorem crX_mem (n : ℕ) : End.of (S.crX (U E n)) ∈ S.tower.P (n + 2) := S.tower.σ_mem n

variable (S) in
/-- the inverse crossing -/
def crY (X : C) : (X ⊗ E) ⊗ E ⟶ (X ⊗ E) ⊗ E := (α_ X E E).hom ≫ X ◁ S.p.inv ≫ (α_ X E E).inv

theorem crY_mem (n : ℕ) : End.of (S.crY (U E n)) ∈ S.tower.P (n + 2) := by
  have e : S.crY (U E n) = S.crX (U E n) + S.z • 𝟙 _ := by
    unfold crY
    rw [S.p_inv]
    simp only [MonoidalPreadditive.whiskerLeft_add, MonoidalLinear.whiskerLeft_smul,
      Preadditive.add_comp, Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul]
    simp [crX]
  rw [e]
  exact add_mem (crX_mem n) ((S.tower.P (n + 2)).smul_mem (S.tower.P (n + 2)).one_mem S.z)

variable (M : S.Moves)

/-- join the front strand `F` to a new strand on the right -/
def Moves.flat (M : S.Moves) {A B X : C} (f : A ⟶ B ⊗ (F ⊗ X)) : A ⊗ E ⟶ B ⊗ X :=
  f ▷ E ≫ (α_ B (F ⊗ X) E).hom ≫ B ◁ M.sh X

/-- the property described at the top of the file -/
def Q : ∀ (w : List Bool) (n m : ℕ), (U E n ⟶ U E m ⊗ ob E F w) → Prop
  | [], n, m, f => S.InP n m (f ≫ (ρ_ (U E m)).hom)
  | true :: w, n, m, f => Q w n (m + 1) (f ≫ (α_ (U E m) E (ob E F w)).inv)
  | false :: w, n, m, f => Q w (n + 1) m (M.flat f)

variable {M}

theorem Q_add : ∀ (w : List Bool) (n m : ℕ) (f g : U E n ⟶ U E m ⊗ ob E F w),
    Q M w n m f → Q M w n m g → Q M w n m (f + g)
  | [], n, m, f, g, hf, hg => by
    unfold Q at *; rw [Preadditive.add_comp]; exact hf.add hg
  | true :: w, n, m, f, g, hf, hg => by
    unfold Q at *; rw [Preadditive.add_comp]; exact Q_add w _ _ _ _ hf hg
  | false :: w, n, m, f, g, hf, hg => by
    unfold Q at *
    have : M.flat (f + g) = M.flat f + M.flat g := by
      simp [Moves.flat, MonoidalPreadditive.add_whiskerRight, Preadditive.add_comp]
    rw [this]; exact Q_add w _ _ _ _ hf hg

theorem Q_smul (r : R) : ∀ (w : List Bool) (n m : ℕ) (f : U E n ⟶ U E m ⊗ ob E F w),
    Q M w n m f → Q M w n m (r • f)
  | [], n, m, f, hf => by
    unfold Q at *; rw [Linear.smul_comp]; exact hf.smul r
  | true :: w, n, m, f, hf => by
    unfold Q at *; rw [Linear.smul_comp]; exact Q_smul r w _ _ _ hf
  | false :: w, n, m, f, hf => by
    unfold Q at *
    have : M.flat (r • f) = r • M.flat f := by
      simp [Moves.flat, MonoidalLinear.smul_whiskerRight, Linear.smul_comp]
    rw [this]; exact Q_smul r w _ _ _ hf

theorem Q_zero : ∀ (w : List Bool) (n m : ℕ), Q M w n m 0
  | [], n, m => by unfold Q; exact Or.inl Limits.zero_comp
  | true :: w, n, m => by unfold Q; rw [Limits.zero_comp]; exact Q_zero w _ _
  | false :: w, n, m => by
    unfold Q
    have : M.flat (0 : U E n ⟶ U E m ⊗ (F ⊗ ob E F w)) = 0 := by simp [Moves.flat]
    exact this ▸ Q_zero w _ _

theorem Q_pre : ∀ (w : List Bool) (n m : ℕ) (f : U E n ⟶ U E m ⊗ ob E F w) (x : U E n ⟶ U E n),
    End.of x ∈ S.tower.P n → Q M w n m f → Q M w n m (x ≫ f)
  | [], n, m, f, x, hx, hf => by
    unfold Q at *; rw [Category.assoc]; exact hf.pre hx
  | true :: w, n, m, f, x, hx, hf => by
    unfold Q at *; rw [Category.assoc]; exact Q_pre w _ _ _ x hx hf
  | false :: w, n, m, f, x, hx, hf => by
    unfold Q at *
    have : M.flat (x ≫ f) = x ▷ E ≫ M.flat f := by simp [Moves.flat]
    rw [this]; exact Q_pre w (n + 1) m _ (x ▷ E) (S.tower.ι_mem hx) hf

theorem flat_post (A B X : C) (f : A ⟶ B ⊗ (F ⊗ X)) (y : B ⟶ B) :
    M.flat (f ≫ y ▷ (F ⊗ X)) = M.flat f ≫ y ▷ X := by
  unfold Moves.flat
  calc _ = f ▷ E ⊗≫ (y ▷ ((F ⊗ X) ⊗ E) ≫ B ◁ M.sh X) := by monoidal
    _ = _ := by rw [← whisker_exchange]; monoidal

theorem Q_post : ∀ (w : List Bool) (n m : ℕ) (f : U E n ⟶ U E m ⊗ ob E F w) (y : U E m ⟶ U E m),
    End.of y ∈ S.tower.P m → Q M w n m f → Q M w n m (f ≫ y ▷ ob E F w)
  | [], n, m, f, y, hy, hf => by
    unfold Q at *
    have : (f ≫ y ▷ 𝟙_ C) ≫ (ρ_ (U E m)).hom = (f ≫ (ρ_ (U E m)).hom) ≫ y := by simp
    exact this ▸ hf.post hy
  | true :: w, n, m, f, y, hy, hf => by
    unfold Q at *
    have : (f ≫ y ▷ (E ⊗ ob E F w)) ≫ (α_ (U E m) E (ob E F w)).inv =
      (f ≫ (α_ (U E m) E (ob E F w)).inv) ≫ y ▷ E ▷ ob E F w := by simp
    exact this ▸ Q_post w n (m + 1) _ (y ▷ E) (S.tower.ι_mem hy) hf
  | false :: w, n, m, f, y, hy, hf => by
    unfold Q at *
    have := flat_post (M := M) _ _ _ f y
    exact this.symm ▸ Q_post w _ _ _ y hy hf

variable (M) in
/-- close the last strand of the first factor -/
def trr (A B X : C) (g : A ⊗ E ⟶ (B ⊗ E) ⊗ X) : A ⟶ B ⊗ X :=
  𝟙 A ⊗≫ A ◁ S.cup ⊗≫ g ▷ F ⊗≫ B ◁ M.cl X

theorem trr_nil (A B : C) (g : A ⊗ E ⟶ (B ⊗ E) ⊗ 𝟙_ C) :
    trr M A B (𝟙_ C) g ≫ (ρ_ B).hom = S.close (g ≫ (ρ_ (B ⊗ E)).hom) := by
  unfold trr Strand.close
  rw [M.cl_nil]; monoidal

theorem trr_E (A B X : C) (g : A ⊗ E ⟶ (B ⊗ E) ⊗ (E ⊗ X)) :
    trr M A B (E ⊗ X) g ≫ (α_ B E X).inv =
        trr M A (B ⊗ E) X
          ((g ≫ (α_ (B ⊗ E) E X).inv) ≫ S.crY B ▷ X) := by
  unfold trr crY
  rw [M.cl_E]; monoidal

theorem trr_F (A B X : C) (g : A ⊗ E ⟶ (B ⊗ E) ⊗ (F ⊗ X)) :
    M.flat (trr M A B (F ⊗ X) g) =
        trr M (A ⊗ E) B X (S.crX A ≫ M.flat g) := by
  unfold trr crX Moves.flat
  symm
  calc _ = 𝟙 _ ⊗≫ A ◁ (E ◁ S.cup ⊗≫ S.p.hom ▷ F ⊗≫ 𝟙 (E ⊗ E ⊗ F)) ⊗≫ g ▷ (E ⊗ F) ⊗≫
        (B ⊗ E) ◁ M.sh X ▷ F ⊗≫ B ◁ M.cl X := by monoidal
    _ = 𝟙 _ ⊗≫ A ◁ S.cup ▷ E ⊗≫ ((A ⊗ E) ◁ M.T.hom ≫ g ▷ (E ⊗ F)) ⊗≫
        (B ⊗ E) ◁ M.sh X ▷ F ⊗≫ B ◁ M.cl X := by rw [M.cup_T]; monoidal
    _ = 𝟙 _ ⊗≫ A ◁ S.cup ▷ E ⊗≫ g ▷ (F ⊗ E) ⊗≫
        B ◁ ((α_ (E ⊗ (F ⊗ X)) F E).hom ≫ (E ⊗ (F ⊗ X)) ◁ M.T.hom ≫
          (α_ (E ⊗ (F ⊗ X)) E F).inv ≫
          ((α_ E (F ⊗ X) E).hom ≫ E ◁ M.sh X) ▷ F ≫ M.cl X) := by
        rw [whisker_exchange]; monoidal
    _ = _ := by rw [← M.cl_F]; monoidal

theorem Q_tr : ∀ (w : List Bool) (n m : ℕ) (g : U E (n + 1) ⟶ U E (m + 1) ⊗ ob E F w),
    Q M w (n + 1) (m + 1) g → Q M w n m (trr M (U E n) (U E m) (ob E F w) g)
  | [], n, m, g, hg => by
    unfold Q at *
    have := trr_nil (M := M) _ _ g
    exact this.symm ▸ hg.close
  | true :: w, n, m, g, hg => by
    unfold Q at *
    have := trr_E (M := M) _ _ _ g
    exact this.symm ▸ Q_tr w _ _ _ (Q_post w _ _ _ _ (crY_mem m) hg)
  | false :: w, n, m, g, hg => by
    unfold Q at *
    have := trr_F (M := M) _ _ _ g
    exact this.symm ▸ Q_tr w _ _ _ (Q_pre w _ _ _ _ (crX_mem n) hg)

variable (M) in
/-- a new strand on the right, taken over the word -/
def fl (A B X : C) (f : A ⟶ B ⊗ X) : A ⊗ E ⟶ (B ⊗ E) ⊗ X :=
  f ▷ E ⊗≫ B ◁ M.ov X ⊗≫ 𝟙 _

theorem fl_nil (A B : C) (f : A ⟶ B ⊗ 𝟙_ C) :
    fl M A B (𝟙_ C) f ≫ (ρ_ (B ⊗ E)).hom = (f ≫ (ρ_ B).hom) ▷ E := by
  unfold fl
  rw [M.ov_nil]; monoidal

theorem fl_E (A B X : C) (f : A ⟶ B ⊗ (E ⊗ X)) :
    fl M A B (E ⊗ X) f ≫ (α_ (B ⊗ E) E X).inv =
        fl M A (B ⊗ E) X (f ≫ (α_ B E X).inv) ≫
          S.crX B ▷ X := by
  unfold fl crX
  rw [M.ov_E]; monoidal

theorem fl_F (A B X : C) (f : A ⟶ B ⊗ (F ⊗ X)) :
    M.flat (fl M A B (F ⊗ X) f) =
        S.crY A ≫ fl M (A ⊗ E) B X (M.flat f) := by
  unfold fl crY Moves.flat
  calc _ = 𝟙 _ ⊗≫ f ▷ (E ⊗ E) ⊗≫ B ◁ (M.ov (F ⊗ X) ▷ E ≫
          (α_ E (F ⊗ X) E).hom ≫ E ◁ M.sh X) ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ (f ▷ (E ⊗ E) ≫ (B ⊗ (F ⊗ X)) ◁ S.p.inv) ⊗≫
          B ◁ M.sh X ▷ E ⊗≫ B ◁ M.ov X ⊗≫ 𝟙 _ := by
        rw [M.ov_F]; monoidal
    _ = _ := by rw [← whisker_exchange]; monoidal

theorem Q_fl : ∀ (w : List Bool) (n m : ℕ) (f : U E n ⟶ U E m ⊗ ob E F w),
    Q M w n m f → Q M w (n + 1) (m + 1) (fl M (U E n) (U E m) (ob E F w) f)
  | [], n, m, f, hf => by
    unfold Q at *
    have := fl_nil (M := M) _ _ f
    exact this.symm ▸ hf.ι
  | true :: w, n, m, f, hf => by
    unfold Q at *
    have := fl_E (M := M) _ _ _ f
    exact this.symm ▸ Q_post w _ _ _ _ (crX_mem m) (Q_fl w _ _ _ hf)
  | false :: w, n, m, f, hf => by
    unfold Q at *
    have := fl_F (M := M) _ _ _ f
    exact this.symm ▸ Q_pre w _ _ _ _ (crY_mem n) (Q_fl w _ _ _ hf)

variable (M) in
/-- morphisms of words that preserve the property -/
def Φ (w w' : List Bool) (g : ob E F w ⟶ ob E F w') : Prop :=
  ∀ n m (f : U E n ⟶ U E m ⊗ ob E F w), Q M w n m f → Q M w' n m (f ≫ U E m ◁ g)

theorem Φ_id (w : List Bool) : Φ M w w (𝟙 _) := fun n m f hf => by simpa using hf

theorem Φ_comp {w w' w'' : List Bool} {g : ob E F w ⟶ ob E F w'} {g' : ob E F w' ⟶ ob E F w''}
    (h : Φ M w w' g) (h' : Φ M w' w'' g') : Φ M w w'' (g ≫ g') := fun n m f hf => by
  have := h' n m _ (h n m f hf)
  rwa [Category.assoc, ← MonoidalCategory.whiskerLeft_comp] at this

theorem Φ_add {w w' : List Bool} {g g' : ob E F w ⟶ ob E F w'} (h : Φ M w w' g) (h' : Φ M w w' g') :
    Φ M w w' (g + g') := fun n m f hf => by
  rw [MonoidalPreadditive.whiskerLeft_add, Preadditive.comp_add]
  exact Q_add _ _ _ _ _ (h n m f hf) (h' n m f hf)

theorem Φ_smul {w w' : List Bool} (r : R) {g : ob E F w ⟶ ob E F w'} (h : Φ M w w' g) :
    Φ M w w' (r • g) := fun n m f hf => by
  rw [MonoidalLinear.whiskerLeft_smul, Linear.comp_smul]
  exact Q_smul r _ _ _ _ (h n m f hf)

theorem Φ_zero (w w' : List Bool) : Φ M w w' 0 := fun n m f _ => by
  rw [MonoidalPreadditive.whiskerLeft_zero, Limits.comp_zero]; exact Q_zero _ _ _

theorem Φ_E {w w' : List Bool} {g : ob E F w ⟶ ob E F w'} (h : Φ M w w' g) :
    Φ M (true :: w) (true :: w') (E ◁ g : E ⊗ ob E F w ⟶ E ⊗ ob E F w') := fun n m f hf => by
  unfold Q at *
  have := h n (m + 1) _ hf
  have e : (f ≫ U E m ◁ E ◁ g) ≫ (α_ (U E m) E (ob E F w')).inv =
    (f ≫ (α_ (U E m) E (ob E F w)).inv) ≫ (U E m ⊗ E) ◁ g := by simp
  exact e ▸ this

theorem flat_nat {A B X Y : C} (f : A ⟶ B ⊗ (F ⊗ X)) {g : X ⟶ Y} (hW : M.W g) :
    M.flat (f ≫ B ◁ F ◁ g) = M.flat f ≫ B ◁ g := by
  unfold Moves.flat
  calc _ = f ▷ E ⊗≫ B ◁ ((F ◁ g) ▷ E ≫ M.sh _) := by monoidal
    _ = _ := by rw [M.sh_natural g hW]; monoidal

theorem Φ_F {w w' : List Bool} {g : ob E F w ⟶ ob E F w'} (hW : M.W g) (h : Φ M w w' g) :
    Φ M (false :: w) (false :: w') (F ◁ g : F ⊗ ob E F w ⟶ F ⊗ ob E F w') := fun n m f hf => by
  unfold Q at *
  have := h (n + 1) m _ hf
  have e := flat_nat (M := M) f hW
  exact e.symm ▸ this

theorem crY_front (A B X : C) (f : A ⟶ B ⊗ (E ⊗ (E ⊗ X))) :
    ((f ≫ B ◁ ((α_ E E X).inv ≫ S.p.inv ▷ X ≫ (α_ E E X).hom)) ≫
      (α_ B E (E ⊗ X)).inv) ≫ (α_ (B ⊗ E) E X).inv =
      ((f ≫ (α_ B E (E ⊗ X)).inv) ≫ (α_ (B ⊗ E) E X).inv) ≫
        S.crY B ▷ X := by
  unfold crY; monoidal

/-- a crossing at the front -/
theorem Φ_S (w : List Bool) : Φ M (true :: true :: w) (true :: true :: w)
    ((α_ E E (ob E F w)).inv ≫ S.p.inv ▷ ob E F w ≫ (α_ E E (ob E F w)).hom :
      E ⊗ (E ⊗ ob E F w) ⟶ E ⊗ (E ⊗ ob E F w)) := fun n m f hf => by
  unfold Q at *; unfold Q at *
  have := Q_post w _ _ _ _ (crY_mem m) hf
  have e := crY_front (S := S) _ _ _ f
  exact e.symm ▸ this

theorem flat_T (A B X : C) (f : A ⟶ B ⊗ (F ⊗ (E ⊗ X))) :
    M.flat ((f ≫ B ◁ ((α_ F E X).inv ≫ M.T.hom ▷ X ≫ (α_ E F X).hom)) ≫ (α_ B E (F ⊗ X)).inv) =
      M.flat f ≫ (α_ B E X).inv := by
  unfold Moves.flat
  rw [← M.sh_T]; monoidal

/-- `F` past `E` at the front -/
theorem Φ_T (w : List Bool) : Φ M (false :: true :: w) (true :: false :: w)
    ((α_ F E (ob E F w)).inv ≫ M.T.hom ▷ ob E F w ≫ (α_ E F (ob E F w)).hom :
      F ⊗ (E ⊗ ob E F w) ⟶ E ⊗ (F ⊗ ob E F w)) := fun n m f hf => by
  unfold Q at *; unfold Q at *
  exact (flat_T (M := M) _ _ _ f).symm ▸ hf

/-- `E` past `F` at the front -/
theorem Φ_T_inv (w : List Bool) : Φ M (true :: false :: w) (false :: true :: w)
    ((α_ E F (ob E F w)).inv ≫ M.T.inv ▷ ob E F w ≫ (α_ F E (ob E F w)).hom :
      E ⊗ (F ⊗ ob E F w) ⟶ F ⊗ (E ⊗ ob E F w)) := fun n m f hf => by
  unfold Q at *; unfold Q at *
  have h := flat_T (M := M) _ _ _ (f ≫ U E m ◁ ((α_ E F (ob E F w)).inv ≫ M.T.inv ▷ ob E F w ≫
    (α_ F E (ob E F w)).hom))
  have e : (f ≫ U E m ◁ ((α_ E F (ob E F w)).inv ≫ M.T.inv ▷ ob E F w ≫ (α_ F E (ob E F w)).hom)) ≫
      U E m ◁ ((α_ F E (ob E F w)).inv ≫ M.T.hom ▷ ob E F w ≫ (α_ E F (ob E F w)).hom) = f := by
    simp [← MonoidalCategory.whiskerLeft_comp, ← comp_whiskerRight_assoc]
  rw [e] at h
  exact h ▸ hf

theorem flat_cup (A B X : C) (f : A ⟶ B ⊗ X) :
    M.flat ((f ≫ B ◁ ((λ_ X).inv ≫ S.cup ▷ X ≫ (α_ E F X).hom)) ≫
      (α_ B E (F ⊗ X)).inv) = fl M A B X f := by
  unfold Moves.flat fl
  rw [← M.cup_sh]; monoidal

/-- a new pair of strands at the front -/
theorem Φ_cup (w : List Bool) : Φ M w (true :: false :: w)
    ((λ_ (ob E F w)).inv ≫ S.cup ▷ ob E F w ≫ (α_ E F (ob E F w)).hom :
      ob E F w ⟶ E ⊗ (F ⊗ ob E F w)) := fun n m f hf => by
  unfold Q; unfold Q
  have := Q_fl w n m f hf
  have e := flat_cup (M := M) _ _ _ f
  exact e.symm ▸ this

theorem trr_cap (A B X : C) (f : A ⟶ B ⊗ (E ⊗ (F ⊗ X))) :
    trr M A B X (M.flat (f ≫ (α_ B E (F ⊗ X)).inv)) =
      f ≫ B ◁ ((α_ E F X).inv ≫ S.cap ▷ X ≫ (λ_ X).hom) := by
  unfold trr Moves.flat
  calc _ = 𝟙 _ ⊗≫ (A ◁ S.cup ≫ f ▷ (E ⊗ F)) ⊗≫ (B ⊗ E) ◁ M.sh X ▷ F ⊗≫
        B ◁ M.cl X := by monoidal
    _ = f ⊗≫ B ◁ ((ρ_ (E ⊗ (F ⊗ X))).inv ≫ (E ⊗ (F ⊗ X)) ◁ S.cup ≫
        (α_ (E ⊗ (F ⊗ X)) E F).inv ≫
        ((α_ E (F ⊗ X) E).hom ≫ E ◁ M.sh X) ▷ F ≫ M.cl X) := by
        rw [whisker_exchange]; monoidal
    _ = _ := by rw [M.sh_cl]; monoidal

/-- closing a pair of strands at the front -/
theorem Φ_cap (w : List Bool) : Φ M (true :: false :: w) w
    ((α_ E F (ob E F w)).inv ≫ S.cap ▷ ob E F w ≫ (λ_ (ob E F w)).hom :
      E ⊗ (F ⊗ ob E F w) ⟶ ob E F w) := fun n m f hf => by
  unfold Q at hf; unfold Q at hf
  have := Q_tr w n m _ hf
  have e := trr_cap (M := M) _ _ _ f
  exact e.symm ▸ this

end Strand

end MathlibExt
