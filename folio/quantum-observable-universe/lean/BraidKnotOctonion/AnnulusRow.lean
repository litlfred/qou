/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.HorizontalTraceTurn
import MathlibExt.MonoidalMeridian
import BraidKnotOctonion.MortonMurphyPowerSums

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# One strand that winds through a row

`arc n x` is the picture in the annulus with two boundary points in which the first strand of
`x : E ⊗ Eⁿ ⟶ E ⊗ Eⁿ` starts at the inner point, the last one ends at the outer point, and the others
close up around the annulus. `clos x` closes all strands.

* `GamM_kap`: a sum of crossings times the shift, split at its last crossing.
* `arc_succ`: the recursion of Hadji and Morton, Lemma 1.5, for one sign of the crossing.

-- Ref: [arxiv-math-0408078v2] Hadji, Morton, A basis for the full Homfly skein of the annulus, §1
-/

namespace QOU.OrientedSkein.AnnulusRow

open CategoryTheory MonoidalCategory BraidedCategory _root_.MathlibExt _root_.MathlibExt.HTr
  _root_.MathlibExt.Meridian
  _root_.MathlibExt.MurphySeries QOU.SchurWeyl QOU.OrientedSkein.Morton

universe r v w

variable {R : Type r} [CommRing R] {s u : R}
variable {C : Type w} [Category.{v} C] [Preadditive C] [Linear R C]
  [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear R C] [BraidedCategory C]

/-- the first strand moves to the end without crossings -/
def kap (E : C) : ∀ n, E ⊗ tpow E n ≅ tpow E n ⊗ E
  | 0 => ρ_ E ≪≫ (λ_ E).symm
  | n + 1 => whiskerLeftIso E (kap E n) ≪≫ (α_ E (tpow E n) E).symm

/-- the first strand crosses the other `n`, each time by `b` -/
def pass {E : C} (b : E ⊗ E ⟶ E ⊗ E) : ∀ n, E ⊗ tpow E n ⟶ tpow E n ⊗ E
  | 0 => (ρ_ E).hom ≫ (λ_ E).inv
  | n + 1 => (α_ E E (tpow E n)).inv ≫ b ▷ tpow E n ≫ (α_ E E (tpow E n)).hom ≫
      E ◁ pass b n ≫ (α_ E (tpow E n) E).inv

set_option allowUnsafeReducibility true in
attribute [local reducible] tpow

variable {E : C}

/-- the crossings `b` between neighbours -/
structure Cross (b : E ⊗ E ⟶ E ⊗ E) (g : ∀ n, ℕ → End (tpow E (n + 1))) : Prop where
  zero : ∀ n, g (n + 1) 0 = End.of ((α_ E E (tpow E n)).inv ≫ b ▷ tpow E n ≫ (α_ E E (tpow E n)).hom)
  succ : ∀ n i, g (n + 1) (i + 1) = sh (R := R) E (n + 1) (g n i)

variable {b : E ⊗ E ⟶ E ⊗ E} {g : ∀ n, ℕ → End (tpow E (n + 1))}

theorem Gam_map {A B : Type*} [Ring A] [Ring B] [Algebra R A] [Algebra R B] (f : A →ₐ[R] B)
    (g : ℕ → A) (g' : ℕ → B) (hf : ∀ i, g' (i + 1) = f (g i)) (n : ℕ) :
    ∀ k, Gam u g' (k + 1) n = f (Gam u g k n) := by
  induction n with
  | zero => intro k; simp [Gam]
  | succ n ih => intro k; rw [Gam, Gam, ih, hf]; simp

/-- `Gam` as a morphism -/
def GamM (u : R) (g : ∀ n, ℕ → End (tpow E (n + 1))) (n : ℕ) : E ⊗ tpow E n ⟶ E ⊗ tpow E n :=
  (Gam u (g n) 0 n : End (tpow E (n + 1))).asHom

theorem GamM_zero : GamM u g 0 = 𝟙 _ := rfl

/-- the crossing of the first two strands -/
def hd (b : E ⊗ E ⟶ E ⊗ E) (P : C) : E ⊗ (E ⊗ P) ⟶ E ⊗ (E ⊗ P) :=
  (α_ E E P).inv ≫ b ▷ P ≫ (α_ E E P).hom

/-- `Gam` by its first crossing -/
theorem GamM_succ (hg : Cross (R := R) b g) (n : ℕ) :
    GamM u g (n + 1) = 𝟙 _ + u • (hd b (tpow E n) ≫ E ◁ GamM u g n) := by
  change (Gam u (g (n + 1)) 0 (n + 1) : End (tpow E (n + 1 + 1))).asHom = _
  rw [Gam, Gam_map (sh (R := R) E (n + 1)) (g n) (g (n + 1)) (hg.succ n) n 0, hg.zero]
  rfl

theorem hd_natural (b : E ⊗ E ⟶ E ⊗ E) {P Q : C} (f : P ⟶ Q) :
    hd b P ≫ E ◁ E ◁ f = E ◁ E ◁ f ≫ hd b Q := by
  simp only [hd, Category.assoc]
  rw [← associator_naturality_right, ← whisker_exchange_assoc, ← associator_inv_naturality_right_assoc]

theorem hd_whiskerRight (b : E ⊗ E ⟶ E ⊗ E) (P : C) :
    E ◁ (α_ E P E).inv ≫ (α_ E (E ⊗ P) E).inv ≫ hd b P ▷ E =
      hd b (P ⊗ E) ≫ E ◁ (α_ E P E).inv ≫ (α_ E (E ⊗ P) E).inv := by
  simp only [hd]; monoidal

/-- **The row sum in the annulus**: all crossings but the last, and the strand that crosses all the
others. -/
theorem GamM_kap (hg : Cross (R := R) b g) (n : ℕ) :
    GamM u g (n + 1) ≫ (kap E (n + 1)).hom =
      ((kap E (n + 1)).hom ≫ GamM u g n ▷ E + u ^ (n + 1) • pass b (n + 1) :
        E ⊗ (E ⊗ tpow E n) ⟶ (E ⊗ tpow E n) ⊗ E) := by
  induction n with
  | zero =>
    rw [GamM_succ hg, GamM_zero, show u ^ (0 + 1) = u from pow_one u,
      Preadditive.add_comp]
    simp only [kap, pass, hd, Linear.smul_comp]
    simp
  | succ n ih =>
    have k : (kap E (n + 1 + 1)).hom = E ◁ (kap E (n + 1)).hom ≫ (α_ E (E ⊗ tpow E n) E).inv := rfl
    have k' : (kap E (n + 1)).hom = E ◁ (kap E n).hom ≫ (α_ E (tpow E n) E).inv := rfl
    have e1 : (hd b (tpow E (n + 1)) ≫ E ◁ GamM u g (n + 1)) ≫ (kap E (n + 1 + 1)).hom =
        ((kap E (n + 1 + 1)).hom ≫ (hd b (tpow E n) ≫ E ◁ GamM u g n) ▷ E +
          u ^ (n + 1) • pass b (n + 1 + 1) :
            E ⊗ (E ⊗ (E ⊗ tpow E n)) ⟶ (E ⊗ (E ⊗ tpow E n)) ⊗ E) := by
      rw [k, Category.assoc, ← MonoidalCategory.whiskerLeft_comp_assoc, ih,
        MonoidalPreadditive.whiskerLeft_add, Preadditive.add_comp, Preadditive.comp_add,
        MonoidalLinear.whiskerLeft_smul, Linear.smul_comp, Linear.comp_smul]
      congr 1
      · rw [k', comp_whiskerRight, MonoidalCategory.whiskerLeft_comp, MonoidalCategory.whiskerLeft_comp]
        have h1 := hd_natural b (kap E n).hom
        have h2 := hd_whiskerRight b (tpow E n)
        simp only [Category.assoc]
        change hd b (E ⊗ tpow E n) ≫ E ◁ E ◁ (kap E n).hom ≫ E ◁ (α_ E (tpow E n) E).inv ≫
          E ◁ GamM u g n ▷ E ≫ (α_ E (E ⊗ tpow E n) E).inv = E ◁ E ◁ (kap E n).hom ≫
          E ◁ (α_ E (tpow E n) E).inv ≫ (α_ E (E ⊗ tpow E n) E).inv ≫ hd b (tpow E n) ▷ E ≫
          (E ◁ GamM u g n) ▷ E
        rw [reassoc_of% h1, reassoc_of% h2, associator_inv_naturality_middle]
      · simp only [pass, hd]; congr 1; monoidal
    rw [GamM_succ hg (n + 1), Preadditive.add_comp, Linear.smul_comp, e1, GamM_succ hg n,
      MonoidalPreadditive.add_whiskerRight, Preadditive.comp_add, MonoidalLinear.smul_whiskerRight,
      Linear.comp_smul, Category.id_comp, id_whiskerRight, Category.comp_id, smul_add, smul_smul,
      ← add_assoc]
    congr 2
    exact (pow_succ' u (n + 1)).symm

theorem pass_inv (n : ℕ) : pass (β_ E E).inv n = (β_ (tpow E n) E).inv := by
  induction n with
  | zero => change _ = (β_ (𝟙_ C) E).inv; rw [braiding_inv_tensorUnit_left]; rfl
  | succ n ih =>
    change _ = (β_ (E ⊗ tpow E n) E).inv
    rw [braiding_tensor_left_inv, pass, ih]

theorem pass_hom (n : ℕ) : pass (β_ E E).hom n = (β_ E (tpow E n)).hom := by
  induction n with
  | zero => change _ = (β_ E (𝟙_ C)).hom; rw [braiding_tensorUnit_right]; rfl
  | succ n ih =>
    change _ = (β_ E (E ⊗ tpow E n)).hom
    rw [braiding_tensor_right_hom, pass, ih]

/-! ### Pictures in the annulus -/

/-- the closure of an endomorphism in the annulus -/
noncomputable def clos {W : C} (x : W ⟶ W) : (⟨𝟙_ C⟩ : HTr R C) ⟶ ⟨𝟙_ C⟩ :=
  cls R W ((λ_ W).hom ≫ x ≫ (ρ_ W).inv)

/-- the first strand of `x` starts at the inner point, the last one ends at the outer point, and the
others close up around the annulus -/
noncomputable def arc (n : ℕ) (x : E ⊗ tpow E n ⟶ E ⊗ tpow E n) : (⟨E⟩ : HTr R C) ⟶ ⟨E⟩ :=
  cls R (tpow E n) (x ≫ (kap E n).hom)

theorem sideR_clos {W : C} (x : W ⟶ W) :
    sideR (⟨E⟩ : HTr R C) (clos (R := R) x) = cls R W (E ◁ x ≫ (β_ E W).hom) := by
  change comp (ofHom R _) (comp (HTr.wr E (cls R W _)) (ofHom R _)) = _
  rw [HTr.wr_cls, comp_ofHom, ofHom_comp]
  congr 1
  rw [braiding_naturality_right]
  simp only [wrP]; monoidal

theorem sideL_clos {W : C} (x : W ⟶ W) :
    sideL (⟨E⟩ : HTr R C) (clos (R := R) x) = cls R W (E ◁ x ≫ (β_ W E).inv) := by
  change comp (ofHom R _) (comp (HTr.wl E (cls R W _)) (ofHom R _)) = _
  rw [HTr.wl_cls, comp_ofHom, ofHom_comp]
  congr 1
  simp only [wlP]; monoidal

theorem turn_arc (n : ℕ) (x : E ⊗ tpow E n ⟶ E ⊗ tpow E n) :
    turn R E ≫ arc (R := R) n x = arc (n + 1) (E ◁ x) := by
  change comp (cls R E _) (cls R _ _) = _
  rw [comp_cls]
  change cls R (E ⊗ tpow E n) _ = cls R (E ⊗ tpow E n) _
  congr 1
  change stack (𝟙 (E ⊗ E)) (x ≫ (kap E n).hom) =
    E ◁ x ≫ E ◁ (kap E n).hom ≫ (α_ E (tpow E n) E).inv
  simp [stack]

theorem arc_smul (n : ℕ) (c : R) (x : E ⊗ tpow E n ⟶ E ⊗ tpow E n) :
    arc (R := R) n (c • x) = c • arc n x := by
  rw [arc, Linear.smul_comp]; exact cls_smul _ _ _

/-- **Hadji–Morton, Lemma 1.5**, with one crossing sum. -/
theorem arc_succ (hg : Cross (R := R) b g) (n : ℕ) (x : tpow E (n + 1) ⟶ tpow E (n + 1))
    (x' : E ⊗ tpow E (n + 1) ⟶ E ⊗ tpow E (n + 1)) {c c' : R}
    (h1 : E ◁ x ≫ GamM u g (n + 1) = c' • x') (h2 : GamM u g n ≫ x = c • x) :
    c' • arc (R := R) (n + 1) x' = c • (turn R E ≫ arc n x) +
      u ^ (n + 1) • cls R (tpow E (n + 1)) (E ◁ x ≫ pass b (n + 1)) := by
  rw [← arc_smul, ← h1, turn_arc, ← arc_smul, ← MonoidalLinear.whiskerLeft_smul, ← h2]
  have e := GamM_kap (u := u) hg n
  have s := slide (R := R) (X := E) (Y := E) (GamM u g n : tpow E (n + 1) ⟶ tpow E (n + 1))
    (E ◁ x ≫ (kap E (n + 1)).hom)
  rw [arc, arc, Category.assoc, e, Preadditive.comp_add, Linear.comp_smul, cls_add]
  refine congrArg₂ (· + ·) ?_ (cls_smul _ _ _)
  rw [MonoidalCategory.whiskerLeft_comp, Category.assoc]
  exact (congrArg (cls R _) (Category.assoc _ _ _).symm).trans s

end QOU.OrientedSkein.AnnulusRow
