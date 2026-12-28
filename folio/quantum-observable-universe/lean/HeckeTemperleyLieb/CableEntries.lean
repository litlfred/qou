import HeckeTemperleyLieb.CableDual
import HeckeTemperleyLieb.RingTrace

/-!
# Nested cups and caps on cables, and their entries

* `ent`: the matrix entries of a morphism of the Temperley–Lieb category under the fibre functor `ρ`, with the rules
  for composites, juxtapositions and reassociations.
* `exists_ncup`: a cable of `n` strands with its nested cups and caps, the two zigzag identities, the formula for closing
  the cable, and the entries at constant words.
* `ent_scalar_low`: an endomorphism of a cable is a scalar modulo morphisms through fewer strands, and the scalar is
  its entry at a constant word. Reason: a generator is a cap and a cup, and both vanish on two equal letters.

-- Ref: [habiro2000] §2.
-/

open CategoryTheory MonoidalCategory

namespace QOU.HeckeTemperleyLieb.RingAround

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-- An object with a two-sided dual: two cups, two caps, and the two zigzag identities of `Y`. -/
structure CupCap (Y Y' : C) where
  u : 𝟙_ C ⟶ Y ⊗ Y'
  u' : 𝟙_ C ⟶ Y' ⊗ Y
  e : Y ⊗ Y' ⟶ 𝟙_ C
  e' : Y' ⊗ Y ⟶ 𝟙_ C
  zig : Y ◁ u' ⊗≫ e ▷ Y = (ρ_ Y).hom ≫ (λ_ Y).inv
  zag : u ▷ Y ⊗≫ Y ◁ e' = (λ_ Y).hom ≫ (ρ_ Y).inv

/-- The unit object. -/
def CupCap.unit (C : Type u) [Category.{v} C] [MonoidalCategory C] : CupCap (𝟙_ C) (𝟙_ C) where
  u := (λ_ (𝟙_ C)).inv
  u' := (λ_ (𝟙_ C)).inv
  e := (λ_ (𝟙_ C)).hom
  e' := (λ_ (𝟙_ C)).hom
  zig := by monoidal
  zag := by monoidal

/-- An object that is its own dual. -/
def CupCap.ofPairing (Y : C) [ExactPairing Y Y] : CupCap Y Y where
  u := η_ Y Y
  u' := η_ Y Y
  e := ε_ Y Y
  e' := ε_ Y Y
  zig := by rw [← ExactPairing.coevaluation_evaluation Y Y]; monoidal
  zag := by rw [← ExactPairing.evaluation_coevaluation Y Y]; monoidal

/-- Nesting. -/
def CupCap.nest {Y Y' A B : C} (c : CupCap Y Y') (d : CupCap A B) : CupCap (Y ⊗ A) (B ⊗ Y') where
  u := nestU c.u d.u
  u' := nestU d.u' c.u'
  e := nestE c.e d.e
  e' := nestE d.e' c.e'
  zig := Eq.trans (by monoidal) (zig_nest c.zig d.zig)
  zag := Eq.trans (by monoidal) (zag_nest c.zag d.zag)

theorem lcl_smul_one {K : Type*} [CommRing K] [Preadditive C] [Linear K C] [MonoidalPreadditive C] [MonoidalLinear K C]
    {X X' : C} (u : 𝟙_ C ⟶ X ⊗ X') (e : X ⊗ X' ⟶ 𝟙_ C) (c : K) : lcl u e (c • 𝟙 (X' ⊗ 𝟙_ C)) = c • (u ≫ e) := by
  unfold lcl
  simp only [MonoidalLinear.whiskerLeft_smul, Linear.smul_comp, Linear.comp_smul]
  congr 1; monoidal
theorem cl_unit {W W' : C} (g : W ⊗ 𝟙_ C ⟶ W' ⊗ 𝟙_ C) :
    (ρ_ W).inv ≫ g ≫ (ρ_ W').hom = cl (λ_ (𝟙_ C)).inv (λ_ (𝟙_ C)).hom g := by
  unfold cl
  have : g = (ρ_ W).hom ≫ ((ρ_ W).inv ≫ g ≫ (ρ_ W').hom) ≫ (ρ_ W').inv := by simp
  rw [this]; monoidal

end QOU.HeckeTemperleyLieb.RingAround

namespace QOU.HeckeTemperleyLieb.TLRect

open RTL RTL.Assoc RingAround TLRectFibre QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov

universe u

variable {K : Type u} [CommRing K] {δ : K}

/-- The entry of `ρ(f)` at the output word `x` and the input word `y`. -/
noncomputable abbrev ent (q : K) {X Y : TLCat K δ} (f : X ⟶ Y) (x : Fin Y.n → Fin 2) (y : Fin X.n → Fin 2) : K :=
  coeff (rhoM q f) x y

section Rules

variable {q : K} (hq : IsUnit q) (hd : δ = -(q + Ring.inverse q))

include hq hd in
theorem ent_comp {X Y Z : TLCat K δ} (f : X ⟶ Y) (g : Y ⟶ Z) (x : Fin Z.n → Fin 2) (y : Fin X.n → Fin 2) :
    ent q (f ≫ g) x y = ∑ z, ent q g x z * ent q f z y := by
  unfold ent; rw [rhoM_comp hq hd, coeff_comp]

theorem ent_id {X : TLCat K δ} (x y : Fin X.n → Fin 2) : ent q (𝟙 X) x y = if x = y then 1 else 0 := by
  unfold ent; rw [rhoM_id', coeff_id]

theorem ent_wr {X Y : TLCat K δ} (f : X ⟶ Y) (Z : TLCat K δ) (x : Fin Y.n → Fin 2) (z : Fin Z.n → Fin 2)
    (y : Fin X.n → Fin 2) (w : Fin Z.n → Fin 2) :
    ent q (f ▷ Z) (Fin.append x z) (Fin.append y w) = ent q f x y * if z = w then 1 else 0 := by
  have h : rhoM q (f ▷ Z) = tensLin (rhoM q f) (rhoM q (𝟙 Z)) := by
    rw [← tensorHom_id]; exact rhoM_tensL q f (𝟙 Z)
  unfold ent
  rw [h]
  refine (coeff_tensLin _ _ _ _).trans ?_
  rw [wl_append, wl_append, wr_append, wr_append, rhoM_id', coeff_id]

theorem ent_wl {X Y : TLCat K δ} (f : X ⟶ Y) (Z : TLCat K δ) (x : Fin Y.n → Fin 2) (z : Fin Z.n → Fin 2)
    (y : Fin X.n → Fin 2) (w : Fin Z.n → Fin 2) :
    ent q (Z ◁ f) (Fin.append z x) (Fin.append w y) = (if z = w then 1 else 0) * ent q f x y := by
  have h : rhoM q (Z ◁ f) = tensLin (rhoM q (𝟙 Z)) (rhoM q f) := by
    rw [← id_tensorHom]; exact rhoM_tensL q (𝟙 Z) f
  unfold ent
  rw [h]
  refine (coeff_tensLin _ _ _ _).trans ?_
  rw [wl_append, wl_append, wr_append, wr_append, rhoM_id', coeff_id]

theorem rhoM_eqToHom {X Y : TLCat K δ} (h : X = Y) : rhoM q (eqToHom h) = reidx (congrArg TLCat.n h) := by
  subst h; rw [eqToHom_refl, reidx_rfl]; exact rhoM_id' X

theorem ent_eqToHom {X Y : TLCat K δ} (h : X = Y) (x : Fin Y.n → Fin 2) (y : Fin X.n → Fin 2) :
    ent q (eqToHom h) x y = if x ∘ Fin.cast (congrArg TLCat.n h) = y then 1 else 0 := by
  unfold ent; rw [rhoM_eqToHom, coeff_reidx]

theorem ent_assoc_hom (X Y Z : TLCat K δ) (a : Fin X.n → Fin 2) (b : Fin Y.n → Fin 2) (c : Fin Z.n → Fin 2)
    (y : Fin ((X ⊗ Y) ⊗ Z).n → Fin 2) :
    ent q (α_ X Y Z).hom (Fin.append a (Fin.append b c)) y = if Fin.append (Fin.append a b) c = y then 1 else 0 := by
  rw [Fin.append_assoc]
  exact ent_eqToHom (congrArg (obj δ) (Nat.add_assoc X.n Y.n Z.n)) _ _

theorem ent_assoc_inv (X Y Z : TLCat K δ) (a : Fin X.n → Fin 2) (b : Fin Y.n → Fin 2) (c : Fin Z.n → Fin 2)
    (y : Fin (X ⊗ (Y ⊗ Z)).n → Fin 2) :
    ent q (α_ X Y Z).inv (Fin.append (Fin.append a b) c) y = if Fin.append a (Fin.append b c) = y then 1 else 0 := by
  refine (ent_eqToHom (congrArg (obj δ) (Nat.add_assoc X.n Y.n Z.n)).symm _ _).trans ?_
  have : Fin.append (Fin.append a b) c ∘ Fin.cast (congrArg TLCat.n (congrArg (obj δ) (Nat.add_assoc X.n Y.n Z.n)).symm) =
      Fin.append a (Fin.append b c) := by
    rw [Fin.append_assoc]; rfl
  exact if_congr (by rw [this]) rfl rfl

theorem ent_lam_hom (X : TLCat K δ) (x : Fin X.n → Fin 2) (o : Fin 0 → Fin 2) (y : Fin (𝟙_ (TLCat K δ) ⊗ X).n → Fin 2) :
    ent q (λ_ X).hom x y = if Fin.append o x = y then 1 else 0 := by
  refine (ent_eqToHom (congrArg (obj δ) (Nat.zero_add X.n)) _ _).trans ?_
  have : x ∘ Fin.cast (congrArg TLCat.n (congrArg (obj δ) (Nat.zero_add X.n))) = Fin.append o x := by
    rw [Subsingleton.elim o Fin.elim0, Fin.elim0_append]
  exact if_congr (by rw [this]) rfl rfl

theorem ent_lam_inv (X : TLCat K δ) (x : Fin X.n → Fin 2) (o : Fin 0 → Fin 2) (y : Fin X.n → Fin 2) :
    ent q (λ_ X).inv (Fin.append o x) y = if x = y then 1 else 0 := by
  refine (ent_eqToHom (congrArg (obj δ) (Nat.zero_add X.n)).symm _ _).trans ?_
  have : Fin.append o x ∘ Fin.cast (congrArg TLCat.n (congrArg (obj δ) (Nat.zero_add X.n)).symm) = x := by
    rw [Subsingleton.elim o Fin.elim0, Fin.elim0_append]; rfl
  exact if_congr (by rw [this]) rfl rfl

include hq hd in
theorem ent_comp_wl {W X Y Z : TLCat K δ} (f : W ⟶ Z ⊗ X) (g : X ⟶ Y) (z : Fin Z.n → Fin 2) (x : Fin Y.n → Fin 2)
    (y : Fin W.n → Fin 2) : ent q (f ≫ Z ◁ g) (Fin.append z x) y = ∑ w, ent q g x w * ent q f (Fin.append z w) y := by
  rw [ent_comp hq hd]
  refine (sum_words (a := Z.n) (b := X.n) _).trans ?_
  simp only [ent_wl, ite_mul, one_mul, zero_mul]
  rw [Finset.sum_comm]
  simp

include hq hd in
theorem ent_comp_wr {W X Y Z : TLCat K δ} (f : W ⟶ X ⊗ Z) (g : X ⟶ Y) (x : Fin Y.n → Fin 2) (z : Fin Z.n → Fin 2)
    (y : Fin W.n → Fin 2) : ent q (f ≫ g ▷ Z) (Fin.append x z) y = ∑ w, ent q g x w * ent q f (Fin.append w z) y := by
  rw [ent_comp hq hd]
  refine (sum_words (a := X.n) (b := Z.n) _).trans ?_
  simp only [ent_wr, mul_ite, mul_one, mul_zero, ite_mul, zero_mul]
  simp

include hq hd in
theorem ent_comp_assoc_hom {W X Y Z : TLCat K δ} (f : W ⟶ (X ⊗ Y) ⊗ Z) (a : Fin X.n → Fin 2) (b : Fin Y.n → Fin 2)
    (c : Fin Z.n → Fin 2) (y : Fin W.n → Fin 2) :
    ent q (f ≫ (α_ X Y Z).hom) (Fin.append a (Fin.append b c)) y = ent q f (Fin.append (Fin.append a b) c) y := by
  rw [ent_comp hq hd]; simp only [ent_assoc_hom, ite_mul, one_mul, zero_mul]; simp

include hq hd in
theorem ent_comp_assoc_inv {W X Y Z : TLCat K δ} (f : W ⟶ X ⊗ (Y ⊗ Z)) (a : Fin X.n → Fin 2) (b : Fin Y.n → Fin 2)
    (c : Fin Z.n → Fin 2) (y : Fin W.n → Fin 2) :
    ent q (f ≫ (α_ X Y Z).inv) (Fin.append (Fin.append a b) c) y = ent q f (Fin.append a (Fin.append b c)) y := by
  rw [ent_comp hq hd]; simp only [ent_assoc_inv, ite_mul, one_mul, zero_mul]; simp

include hq hd in
theorem ent_comp_lam_hom {W X : TLCat K δ} (f : W ⟶ 𝟙_ _ ⊗ X) (o : Fin 0 → Fin 2) (x : Fin X.n → Fin 2) (y : Fin W.n → Fin 2) :
    ent q (f ≫ (λ_ X).hom) x y = ent q f (Fin.append o x) y := by
  rw [ent_comp hq hd]; simp only [ent_lam_hom X x o, ite_mul, one_mul, zero_mul]; simp

/-! ## Nested cups and caps -/

include hq hd in
theorem ent_nestU {Y Y' A B : TLCat K δ} (u : 𝟙_ _ ⟶ Y ⊗ Y') (v : 𝟙_ _ ⟶ A ⊗ B) (y : Fin Y.n → Fin 2) (a : Fin A.n → Fin 2)
    (b : Fin B.n → Fin 2) (y' : Fin Y'.n → Fin 2) (o : Fin 0 → Fin 2) :
    ent q (nestU u v) (Fin.append (Fin.append y a) (Fin.append b y')) o =
      ent q v (Fin.append a b) o * ent q u (Fin.append y y') o := by
  unfold nestU
  rw [← Category.assoc, ent_comp_assoc_inv hq hd, ent_comp_wl hq hd]
  have h : ∀ w, ent q ((λ_ Y').inv ≫ v ▷ Y' ≫ (α_ A B Y').hom) (Fin.append a (Fin.append b y')) w =
      ent q v (Fin.append a b) o * if y' = w then 1 else 0 := by
    intro w
    rw [← Category.assoc, ent_comp_assoc_hom hq hd, ent_comp_wr hq hd]
    refine (Fintype.sum_eq_single o fun x hx => absurd (Subsingleton.elim _ _) hx).trans ?_
    rw [ent_lam_inv]
  simp only [h, mul_ite, mul_one, mul_zero, ite_mul, zero_mul]
  simp

include hq hd in
theorem ent_nestE {Y Y' A B : TLCat K δ} (e : Y ⊗ Y' ⟶ 𝟙_ _) (f : A ⊗ B ⟶ 𝟙_ _) (y : Fin Y.n → Fin 2) (a : Fin A.n → Fin 2)
    (b : Fin B.n → Fin 2) (y' : Fin Y'.n → Fin 2) (o : Fin 0 → Fin 2) :
    ent q (nestE e f) o (Fin.append (Fin.append y a) (Fin.append b y')) =
      ent q e o (Fin.append y y') * ent q f o (Fin.append a b) := by
  unfold nestE
  have h : ∀ w, ent q ((α_ A B Y').inv ≫ f ▷ Y' ≫ (λ_ Y').hom) w (Fin.append a (Fin.append b y')) =
      ent q f o (Fin.append a b) * if w = y' then 1 else 0 := by
    intro w
    rw [← Category.assoc, ent_comp_lam_hom hq hd _ o, ent_comp hq hd]
    refine (sum_words (a := A.n + B.n) (b := Y'.n) _).trans ?_
    refine (sum_words (a := A.n) (b := B.n) _).trans ?_
    have h1 : ∀ (x1 : Fin A.n → Fin 2) (x2 : Fin B.n → Fin 2) (x3 : Fin Y'.n → Fin 2),
        ent q (f ▷ Y') (Fin.append o w) (Fin.append (Fin.append x1 x2) x3) = ent q f o (Fin.append x1 x2) * if w = x3 then 1 else 0 :=
      fun x1 x2 x3 => ent_wr f Y' o w (Fin.append x1 x2) x3
    have h2 : ∀ (x1 : Fin A.n → Fin 2) (x2 : Fin B.n → Fin 2) (x3 : Fin Y'.n → Fin 2),
        ent q (α_ A B Y').inv (Fin.append (Fin.append x1 x2) x3) (Fin.append a (Fin.append b y')) =
          if x1 = a ∧ x2 = b ∧ x3 = y' then 1 else 0 := by
      intro x1 x2 x3
      rw [ent_assoc_inv]
      refine if_congr ?_ rfl rfl
      rw [word_ext, wl_append, wl_append, wr_append, wr_append, word_ext, wl_append, wl_append, wr_append, wr_append]
    rw [Finset.sum_eq_single a, Finset.sum_eq_single b, Finset.sum_eq_single y']
    · rw [h1, h2]; simp
    · intro x _ hx; rw [h2, if_neg (fun h => hx h.2.2), mul_zero]
    · simp
    · intro x _ hx
      refine Finset.sum_eq_zero fun x3 _ => ?_
      rw [h2, if_neg (fun h => hx h.2.1), mul_zero]
    · simp
    · intro x _ hx
      refine Finset.sum_eq_zero fun x2 _ => Finset.sum_eq_zero fun x3 _ => ?_
      rw [h2, if_neg (fun h => hx h.1), mul_zero]
    · simp
  rw [ent_comp hq hd]
  refine (sum_words (a := Y.n) (b := A.n + (B.n + Y'.n)) _).trans ?_
  have h2 : ∀ (x1 : Fin Y.n → Fin 2) (z : Fin (A ⊗ (B ⊗ Y')).n → Fin 2),
      ent q (α_ Y A (B ⊗ Y')).hom (Fin.append x1 z) (Fin.append (Fin.append y a) (Fin.append b y')) =
        if x1 = y ∧ z = Fin.append a (Fin.append b y') then 1 else 0 := by
    intro x1 z
    obtain ⟨z1, z2, rfl⟩ := exists_append (a := A.n) (b := (B ⊗ Y').n) z
    rw [ent_assoc_hom]
    refine if_congr ?_ rfl rfl
    rw [word_ext, wl_append, wl_append, wr_append, wr_append, word_ext, wl_append, wl_append, wr_append, wr_append,
      word_ext (x := Fin.append z1 z2), wl_append, wl_append, wr_append, wr_append, and_assoc]
  rw [Finset.sum_eq_single y, Finset.sum_eq_single (Fin.append a (Fin.append b y'))]
  · refine (congrArg₂ (· * ·) rfl (h2 y _)).trans ?_
    rw [if_pos ⟨rfl, rfl⟩, mul_one, ent_comp hq hd]
    refine (sum_words (a := Y.n) (b := Y'.n) _).trans ?_
    rw [Finset.sum_eq_single y, Finset.sum_eq_single y']
    · rw [ent_wl, h]; simp
    · intro x _ hx; rw [ent_wl, h, if_neg hx]; simp
    · simp
    · intro x _ hx
      refine Finset.sum_eq_zero fun x2 _ => ?_
      rw [ent_wl, if_neg hx]; simp
    · simp
  · intro x _ hx
    refine (congrArg₂ (· * ·) rfl (h2 y _)).trans ?_
    rw [if_neg (fun h => hx h.2), mul_zero]
  · simp
  · intro x _ hx
    refine Finset.sum_eq_zero fun z _ => ?_
    refine (congrArg₂ (· * ·) rfl (h2 x _)).trans ?_
    rw [if_neg (fun h => hx h.1), mul_zero]
  · simp

theorem low_one : low δ 1 = ⊥ := by
  rw [low, Submodule.span_eq_bot]; rintro x ⟨k, hk, -⟩; omega

/-- **Left and right closing agree** for the first strand. -/
theorem closure_lcl_one (hs : ∀ g : obj δ 1 ⟶ obj δ 1, ∃ c : K, g = c • 𝟙 _) : ∀ (m : ℕ) (g : obj δ 1 ⊗ obj δ m ⟶ obj δ 1 ⊗ obj δ m),
    closure m (lcl cupU capU g) = closure (1 + m) g
  | 0, g => by
    obtain ⟨c, hc⟩ := hs g
    have e1 : lcl cupU capU (c • 𝟙 (obj δ 1 ⊗ 𝟙_ (TLCat K δ))) = c • (cupU ≫ capU) := lcl_smul_one _ _ _
    have e2 : closure 1 (c • 𝟙 (obj δ 1)) = c * closure 0 (cupU ≫ capU : obj δ 0 ⟶ obj δ 0) := by
      rw [closure_smul]; congr 1
      show closure 0 (closeLast 0 (𝟙 _)) = _
      rw [closeLast_one, show (cupU ≫ capU : obj δ 0 ⟶ obj δ 0) = δ • 𝟙 (obj δ 0) from cupH_capH 0]
    have e3 : g = c • 𝟙 (obj δ 1 ⊗ 𝟙_ (TLCat K δ)) := hc
    have e4 : closure 0 (lcl cupU capU g : obj δ 0 ⟶ obj δ 0) = c * closure 0 (cupU ≫ capU : obj δ 0 ⟶ obj δ 0) := by
      rw [e3, e1]; exact closure_smul 0 c _
    exact e4.trans (e2.symm.trans (congrArg (closure 1) hc.symm))
  | m + 1, g => by
    show closure m (closeLast m (lcl cupU capU g)) = closure (1 + m) (closeLast (1 + m) g)
    rw [closeLast_eq, closeLast_eq]
    refine (congrArg (closure m) (ptr_lcl cupU capU cupU capU (W := obj δ m) (W' := obj δ m) g)).trans ?_
    rw [closure_lcl_one hs m, assoc_hom_comp, comp_assoc_inv]

/-- A cable `Y` with a dual cable `Y'`: cups, caps, two zigzag identities, the closing formula and the entries at constant
words. -/
structure NCup (K : Type u) [CommRing K] (δ : K) (n n' : ℕ) where
  c : CupCap (obj δ n) (obj δ n')
  close : ∀ {W W' : TLCat K δ} (g : W ⊗ obj δ n ⟶ W' ⊗ obj δ n), ptrN n g = cl c.u c.e g
  lclose : (∀ g : obj δ 1 ⟶ obj δ 1, ∃ c : K, g = c • 𝟙 _) → ∀ (m : ℕ) (g : obj δ n' ⊗ obj δ m ⟶ obj δ n' ⊗ obj δ m),
    closure m (lcl c.u c.e g) = closure (n' + m) g
  ent_u : ∀ q : K, IsUnit q → δ = -(q + Ring.inverse q) → ∀ (x : Fin n → Fin 2) (o : Fin 0 → Fin 2),
    ent q c.u (Fin.append x (cw n' 0)) o = if x = cw n 1 then 1 else 0
  ent_u' : ∀ q : K, IsUnit q → δ = -(q + Ring.inverse q) → ∀ (x : Fin n → Fin 2) (o : Fin 0 → Fin 2),
    ent q c.u' (Fin.append (cw n' 1) x) o = if x = cw n 0 then 1 else 0
  ent_e : ∀ q : K, IsUnit q → δ = -(q + Ring.inverse q) → ∀ (x : Fin n → Fin 2) (o : Fin 0 → Fin 2),
    ent q c.e o (Fin.append x (cw n' 1)) = if x = cw n 0 then 1 else 0
  ent_e' : ∀ q : K, IsUnit q → δ = -(q + Ring.inverse q) → ∀ (x : Fin n → Fin 2) (o : Fin 0 → Fin 2),
    ent q c.e' o (Fin.append (cw n' 0) x) = if x = cw n 1 then 1 else 0

theorem cw_add (a b : ℕ) (c : Fin 2) : cw (a + b) c = Fin.append (cw a c) (cw b c) := by
  rw [word_ext, wl_append, wr_append]; exact ⟨rfl, rfl⟩

/-- One strand. -/
noncomputable def cupOne (δ : K) : CupCap (obj δ 1) (obj δ 1) where
  u := cupU
  u' := cupU
  e := capU
  e' := capU
  zig := (CupCap.ofPairing (obj δ 1)).zig
  zag := (CupCap.ofPairing (obj δ 1)).zag

theorem word_two (x y : Fin 1 → Fin 2) : (Fin.append x y : Fin (1 + 1) → Fin 2) = (sn (sn Fin.elim0 (x 0)) (y 0) : Fin (0 + 2) → Fin 2) := by
  funext i; fin_cases i <;> rfl

theorem ent_cupU {q : K} (hq : IsUnit q) (x y : Fin 1 → Fin 2) (o : Fin 0 → Fin 2) :
    ent q (cupU (δ := δ)) (Fin.append x y) o = cupX q (x 0) (y 0) := by
  show coeff (rhoM q (dg (δ := δ) (Cup 0))) (Fin.append (m := 1) (n := 1) x y) o = _
  rw [rhoM_dg, coeff_rhoL]
  refine (congrArg (fun w => rho q (Cup 0) w o) (word_two x y)).trans ?_
  rw [rho_Cup_sn q hq, if_pos (Subsingleton.elim _ _), one_mul]

theorem ent_capU {q : K} (x y : Fin 1 → Fin 2) (o : Fin 0 → Fin 2) :
    ent q (capU (δ := δ)) o (Fin.append x y) = capE q (x 0) (y 0) := by
  show coeff (rhoM q (dg (δ := δ) (Cap 0))) o (Fin.append (m := 1) (n := 1) x y) = _
  rw [rhoM_dg, coeff_rhoL]
  refine (congrArg (fun w => rho q (Cap 0) o w) (word_two x y)).trans ?_
  rw [rho_Cap_sn q, if_pos (Subsingleton.elim _ _), one_mul]

theorem one_word (x : Fin 1 → Fin 2) (a : Fin 2) : x = cw 1 a ↔ x 0 = a :=
  ⟨fun h => by rw [h]; rfl, fun h => by funext i; rw [Subsingleton.elim i 0, h]; rfl⟩

theorem ite_and_mul (p r : Prop) [Decidable p] [Decidable r] :
    ((if p then 1 else 0) * if r then 1 else 0 : K) = if p ∧ r then 1 else 0 := by
  by_cases hp : p <;> by_cases hr : r <;> simp [hp, hr]

theorem ent_unit_inv (q : K) (x y o : Fin 0 → Fin 2) :
    ent q (λ_ (𝟙_ (TLCat K δ))).inv (Fin.append x y) o = 1 := by
  rw [ent_lam_inv, if_pos (Subsingleton.elim (α := Fin 0 → Fin 2) _ _)]

theorem ent_unit_hom (q : K) (x y o : Fin 0 → Fin 2) :
    ent q (λ_ (𝟙_ (TLCat K δ))).hom o (Fin.append x y) = 1 := by
  rw [ent_lam_hom _ _ x, Subsingleton.elim (α := Fin 0 → Fin 2) o y, if_pos rfl]

/-- The empty cable. -/
noncomputable def ncupZero (K : Type u) [CommRing K] (δ : K) : NCup K δ 0 0 where
  c := CupCap.unit (TLCat K δ)
  close g := cl_unit g
  lclose _ m g := by
    have h : lcl (CupCap.unit (TLCat K δ)).u (CupCap.unit (TLCat K δ)).e g = (λ_ (obj δ m)).inv ≫ g ≫ (λ_ (obj δ m)).hom := lcl_unit g
    refine (congrArg (closure m) h).trans ((closure_comm (n := m) (m := 0 + m) (λ_ (obj δ m)).inv (g ≫ (λ_ (obj δ m)).hom)).trans ?_)
    rw [Category.assoc, Iso.hom_inv_id]; exact congrArg _ (Category.comp_id g)
  ent_u q _ _ x o := (ent_unit_inv q x _ o).trans (if_pos (Subsingleton.elim _ _)).symm
  ent_u' q _ _ x o := (ent_unit_inv q _ x o).trans (if_pos (Subsingleton.elim _ _)).symm
  ent_e q _ _ x o := (ent_unit_hom q x _ o).trans (if_pos (Subsingleton.elim _ _)).symm
  ent_e' q _ _ x o := (ent_unit_hom q _ x o).trans (if_pos (Subsingleton.elim _ _)).symm

/-- **Every cable has nested cups and caps.** -/
theorem exists_ncup (K : Type u) [CommRing K] (δ : K) : ∀ n : ℕ, ∃ n' : ℕ, n' = n ∧ Nonempty (NCup K δ n n')
  | 0 => ⟨0, rfl, ⟨ncupZero K δ⟩⟩
  | n + 1 => by
    obtain ⟨m, hm, ⟨N⟩⟩ := exists_ncup K δ n
    have hE01 : ∀ q : K, capE q 0 1 = 1 := fun q => by simp [capE]
    have hE11 : ∀ q : K, capE q 1 1 = 0 := fun q => by simp [capE]
    have hE00 : ∀ q : K, capE q 0 0 = 0 := fun q => by simp [capE]
    have hX10 : ∀ q : K, cupX q 1 0 = 1 := fun q => by simp [cupX]
    have hX11 : ∀ q : K, cupX q 1 1 = 0 := fun q => by simp [cupX]
    have hX00 : ∀ q : K, cupX q 0 0 = 0 := fun q => by simp [cupX]
    have hw : ∀ (x1 : Fin n → Fin 2) (x2 : Fin 1 → Fin 2) (a : Fin 2),
        (Fin.append x1 x2 = cw (n + 1) a) ↔ (x1 = cw n a ∧ x2 0 = a) := by
      intro x1 x2 a
      rw [cw_add, word_ext, wl_append, wl_append, wr_append, wr_append, one_word]
    refine ⟨1 + m, by omega, ⟨{
      c := N.c.nest (cupOne δ)
      close := ?_
      lclose := ?_
      ent_u := ?_
      ent_u' := ?_
      ent_e := ?_
      ent_e' := ?_ }⟩⟩
    · intro W W' g
      refine Eq.trans ?_ (cl_nest N.c.u cupU N.c.e capU g).symm
      rw [← N.close, cl_eq_ptr, assoc_hom_comp, comp_assoc_inv]; rfl
    · intro hs k g
      refine (congrArg (closure k) (lcl_nest N.c.u cupU N.c.e capU g)).trans ?_
      rw [N.lclose hs k]
      refine (closure_lcl_one hs (m + k) _).trans ?_
      refine (closure_comm (n := 1 + (m + k)) (m := 1 + m + k) (α_ (obj δ 1) (obj δ m) (obj δ k)).inv _).trans ?_
      rw [Category.assoc, Iso.hom_inv_id]; exact congrArg _ (Category.comp_id g)
    · intro q hq hd x o
      obtain ⟨x1, x2, rfl⟩ := exists_append (a := n) (b := 1) x
      rw [cw_add 1 m]
      refine (ent_nestU hq hd N.c.u cupU x1 x2 (cw 1 0) (cw m 0) o).trans ?_
      rw [ent_cupU hq, N.ent_u q hq hd, if_congr (hw x1 x2 1) rfl rfl, ← ite_and_mul, mul_comm]
      congr 1
      show cupX q (x2 0) 0 = _
      rcases (show x2 0 = 0 ∨ x2 0 = 1 by omega) with h | h <;> rw [h] <;> simp [hX00, hX10]
    · intro q hq hd x o
      obtain ⟨x1, x2, rfl⟩ := exists_append (a := n) (b := 1) x
      rw [cw_add 1 m]
      refine (ent_nestU hq hd cupU N.c.u' (cw 1 1) (cw m 1) x1 x2 o).trans ?_
      rw [ent_cupU hq, N.ent_u' q hq hd, if_congr (hw x1 x2 0) rfl rfl, ← ite_and_mul]
      congr 1
      show cupX q 1 (x2 0) = _
      rcases (show x2 0 = 0 ∨ x2 0 = 1 by omega) with h | h <;> rw [h] <;> simp [hX11, hX10]
    · intro q hq hd x o
      obtain ⟨x1, x2, rfl⟩ := exists_append (a := n) (b := 1) x
      rw [cw_add 1 m]
      refine (ent_nestE hq hd N.c.e capU x1 x2 (cw 1 1) (cw m 1) o).trans ?_
      rw [ent_capU, N.ent_e q hq hd, if_congr (hw x1 x2 0) rfl rfl, ← ite_and_mul]
      congr 1
      show capE q (x2 0) 1 = _
      rcases (show x2 0 = 0 ∨ x2 0 = 1 by omega) with h | h <;> rw [h] <;> simp [hE11, hE01]
    · intro q hq hd x o
      obtain ⟨x1, x2, rfl⟩ := exists_append (a := n) (b := 1) x
      rw [cw_add 1 m]
      refine (ent_nestE hq hd capU N.c.e' (cw 1 0) (cw m 0) x1 x2 o).trans ?_
      rw [ent_capU, N.ent_e' q hq hd, if_congr (hw x1 x2 1) rfl rfl, ← ite_and_mul, mul_comm]
      congr 1
      show capE q 0 (x2 0) = _
      rcases (show x2 0 = 0 ∨ x2 0 = 1 by omega) with h | h <;> rw [h] <;> simp [hE00, hE01]

/-! ## A cable endomorphism is a scalar modulo fewer strands -/

include hq hd in
theorem ent_scalar_low (a : Fin 2) : ∀ {N : ℕ} (f : obj δ N ⟶ obj δ N),
    ∃ c : K, f - c • 𝟙 _ ∈ low δ N ∧ ∀ y, ent q f (cw N a) y = if cw N a = y then c else 0
  | 0, f => by
    refine ⟨ent q f (cw 0 a) (cw 0 a), ?_, fun y => by rw [Subsingleton.elim y (cw 0 a), if_pos rfl]⟩
    have : f - ent q f (cw 0 a) (cw 0 a) • 𝟙 _ = 0 := by
      refine sub_eq_zero.mpr (rhoM_injective hq hd 0 0 (ext_coeff fun x y => ?_))
      show coeff (rhoM q f) x y = coeff (rhoM q _) x y
      rw [rhoM_smul, coeff_smul, rhoM_id', coeff_id, if_pos (Subsingleton.elim _ _), mul_one, Subsingleton.elim x (cw 0 a),
        Subsingleton.elim y (cw 0 a)]
    rw [this]; exact zero_mem _
  | n + 1, f => by
    let S : (obj δ (n + 1) ⟶ obj δ (n + 1)) → Prop := fun f => ∃ c : K, f - c • 𝟙 _ ∈ low δ (n + 1) ∧
      ∀ y, ent q f (cw (n + 1) a) y = if cw (n + 1) a = y then c else 0
    have hadd : ∀ f g, S f → S g → S (f + g) := by
      rintro f g ⟨c, h1, h2⟩ ⟨d, h3, h4⟩
      refine ⟨c + d, ?_, fun y => ?_⟩
      · have : f + g - (c + d) • 𝟙 _ = (f - c • 𝟙 _) + (g - d • 𝟙 _) := by rw [add_smul]; abel
        rw [this]; exact add_mem h1 h3
      · unfold ent at h2 h4 ⊢
        rw [rhoM_add, coeff_add, h2, h4]; split_ifs <;> simp
    have hsmul : ∀ (r : K) f, S f → S (r • f) := by
      rintro r f ⟨c, h1, h2⟩
      refine ⟨r * c, ?_, fun y => ?_⟩
      · rw [mul_smul, ← smul_sub]; exact Submodule.smul_mem _ _ h1
      · unfold ent at h2 ⊢
        rw [rhoM_smul, coeff_smul, h2]; split_ifs <;> simp
    have hone : S (𝟙 _) := ⟨1, by rw [one_smul, sub_self]; exact zero_mem _, fun y => ent_id _ _⟩
    have hmul : ∀ f g, S f → S g → S (f ≫ g) := by
      rintro f g ⟨c, h1, h2⟩ ⟨d, h3, h4⟩
      refine ⟨c * d, mul_low h1 h3, fun y => ?_⟩
      rw [ent_comp hq hd]
      simp only [h4, ite_mul, zero_mul]
      rw [Finset.sum_ite_eq, if_pos (Finset.mem_univ _)]
      refine (congrArg (d * ·) (h2 y)).trans ?_
      show d * _ = _
      split_ifs <;> ring
    have hU : ∀ i (hi : i + 1 < n + 1), S (dg (TLRect.U (n + 1) i hi)) := by
      intro i hi
      refine ⟨0, ?_, fun y => ?_⟩
      · rw [zero_smul, sub_zero]
        obtain ⟨c, u, h⟩ := U_factor (K := K) (δ := δ) (n + 1) i hi
        exact Submodule.subset_span ⟨n + 1 - 2, by omega, c, u, h.symm⟩
      · unfold ent
        rw [rhoM_dg, coeff_rhoL, rho_Ugen]
        have : cupX q (wordAt (cw (n + 1) a) i) (wordAt (cw (n + 1) a) (i + 1)) = 0 := by
          rw [wordAt_of_lt _ (by omega : i < n + 1), wordAt_of_lt _ hi]
          show cupX q a a = 0
          rcases (show a = 0 ∨ a = 1 by omega) with h | h <;> rw [h] <;> simp [cupX]
        rw [this]; simp
    have hT : ∀ x : TLFin K δ n, S (toEnd δ n x).asHom := by
      intro x
      induction mem_adjoin_e x using Algebra.adjoin_induction with
      | mem y hy => obtain ⟨i, rfl⟩ := hy; rw [toEnd_e]; exact hU _ _
      | algebraMap r => rw [Algebra.algebraMap_eq_smul_one, map_smul, End.smul_asHom, toEnd_one]; exact hsmul r _ hone
      | add x y _ _ hx hy => rw [map_add, toEnd_add_asHom]; exact hadd _ _ hx hy
      | mul x y _ _ hx hy =>
        rw [toEnd_mul]
        exact hmul _ _ hy hx
    obtain ⟨x, hx⟩ := toEnd_surjective δ n (End.of f)
    rw [show f = (toEnd δ n x).asHom from (congrArg End.asHom hx).symm]; exact hT x

end Rules

end QOU.HeckeTemperleyLieb.TLRect
