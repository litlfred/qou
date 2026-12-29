/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.AnnulusMeridian
import MathlibExt.AnnulusOneStrand

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The closed rows are eigenvectors of the meridian maps

`Tower E b c x` is a sequence of idempotents `x n` on `Eⁿ` that absorbs the crossing `b` with the factor `c`. For a
strand with a tower for `β` and one for `β⁻¹`, `hh R x n` is the closure of `x n` in the annulus and `yy s u x n`
the element with two boundary points.

* `yy_succ_L`, `yy_succ_R`: the two recursions of Hadji and Morton, (6) and (7).
* `closeR_yy`, `closeL_yy`: the closure of `yy` is a multiple of `hh`.
* `meridian_left`, `meridian_right`: Hadji and Morton, Lemma 1.4.

-- Ref: [arxiv-math-0408078v2] Hadji, Morton, A basis for the full Homfly skein of the annulus, §1
-/

namespace QOU.OrientedSkein.AnnulusRow

open CategoryTheory MonoidalCategory BraidedCategory _root_.MathlibExt _root_.MathlibExt.HTr
  _root_.MathlibExt.Meridian _root_.MathlibExt.MurphySeries QOU.SchurWeyl QOU.OrientedSkein.Morton

universe r v w

variable {R : Type r} [CommRing R] {s u : R}

theorem cc_mul (hsu : s * u = 1) (n : ℕ) : (s - u) * u * cc u n = 1 - u ^ (2 * n) := by
  induction n with
  | zero => simp [cc]
  | succ n ih =>
    rw [cc, show 2 * (n + 1) = 2 * n + 2 by ring, pow_add]
    linear_combination u ^ 2 * ih + hsu

/-- the quantum integer in its two forms -/
theorem cc_flip (hsu : s * u = 1) (n : ℕ) : s ^ n * cc u (n + 1) = u ^ n * cc s (n + 1) := by
  have key2 : ∀ (s u : R), s * u = 1 → ∀ n, cc u (n + 1) = cc u n + u ^ (2 * n) := by
    intro s u _ n
    induction n with
    | zero => simp [cc]
    | succ n ih =>
      have h1 : cc u (n + 1) = 1 + u ^ 2 * cc u n := rfl
      rw [show cc u (n + 1 + 1) = 1 + u ^ 2 * cc u (n + 1) from rfl,
        show 2 * (n + 1) = 2 * n + 2 by ring, pow_add]
      linear_combination u ^ 2 * ih - h1
  have p : ∀ n, s ^ n * u ^ n = 1 := fun n => by rw [← mul_pow, hsu, one_pow]
  induction n with
  | zero => simp [cc]
  | succ n ih =>
    rw [show cc u (n + 1 + 1) = 1 + u ^ 2 * cc u (n + 1) from rfl, key2 u s (by rw [mul_comm, hsu]) (n + 1), pow_succ, pow_succ,
      show 2 * (n + 1) = (n + 1) + (n + 1) by ring, pow_add]
    have p1 := p (n + 1)
    have h3 : cc u (n + 1) * (s ^ n * s * u ^ 2) = u * (s ^ n * cc u (n + 1)) := by
      linear_combination (cc u (n + 1) * s ^ n * u) * hsu
    linear_combination h3 + u * ih - s ^ (n + 1) * p1 

variable {C : Type w} [Category.{v} C] [Preadditive C] [Linear R C]
  [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear R C] [BraidedCategory C]

set_option allowUnsafeReducibility true in
attribute [local reducible] tpow

/-- One family of crossings and a sequence `x` of idempotents that absorbs it with the factor `c`. -/
structure Tower (E : C) (b : E ⊗ E ⟶ E ⊗ E) (c : R) (x : ∀ n, tpow E n ⟶ tpow E n) where
  /-- the crossings -/
  g : ∀ n, ℕ → End (tpow E (n + 1))
  cross : Cross (R := R) b g
  up : ∀ n, E ◁ x n ≫ GamM c g n = cc c (n + 1) • x (n + 1)
  left : ∀ n, GamM c g n ≫ x (n + 1) = cc c (n + 1) • x (n + 1)
  right : ∀ n, x (n + 1) ≫ GamM c g n = cc c (n + 1) • x (n + 1)
  abs : ∀ n, ∀ i < n, x (n + 1) ≫ (g n i).asHom = c • x (n + 1)

variable {A B : C} {cup : 𝟙_ C ⟶ A ⊗ B} {cap : A ⊗ B ⟶ 𝟙_ C} {δ θ : R}

theorem Tower.ptrR {b : A ⊗ A ⟶ A ⊗ A} {x : ∀ n, tpow A n ⟶ tpow A n} {c : R} (T : Tower A b c x)
    (hδ : cup ≫ cap = δ • 𝟙 _) (hθ : ptrR cup cap b = θ • 𝟙 _) (n : ℕ) :
    cc c (n + 1) • AnnulusRow.ptrR cup cap (x (n + 1)) = (δ + c * θ * cc c n) • x n := by
  have h1 : AnnulusRow.ptrR cup cap (A ◁ x n) = δ • x n := by
    have := ptrR_bimod (cup := cup) (cap := cap) (x n) (𝟙 _) (𝟙 _)
    rwa [ptrR_id hδ, MonoidalCategory.whiskerLeft_id, Category.id_comp, Category.comp_id,
      Category.comp_id, Linear.comp_smul, Category.comp_id] at this
  rw [← ptrR_smul, ← T.up]
  rcases n with _ | n
  · rw [GamM_zero, Category.comp_id, h1]; simp [cc]
  · rw [GamM_succ T.cross, Preadditive.comp_add, Category.comp_id, Linear.comp_smul, ptrR_add,
      ptrR_smul, ptrR_bimod, ptrR_hd, hθ, h1, MonoidalLinear.smul_whiskerRight, id_whiskerRight,
      Linear.smul_comp, Category.id_comp, Linear.comp_smul, T.right, smul_smul, smul_smul, ← add_smul,
      mul_assoc]

theorem Tower.ptrL {b : B ⊗ B ⟶ B ⊗ B} {x : ∀ n, tpow B n ⟶ tpow B n} {c : R} (T : Tower B b c x)
    (hδ : cup ≫ cap = δ • 𝟙 _) (hθ : ptrL cup cap b = θ • 𝟙 _) (n : ℕ) :
    cc c (n + 1) • AnnulusRow.ptrL cup cap (x (n + 1)) = (δ + c * θ * cc c n) • x n := by
  have h1 : AnnulusRow.ptrL cup cap (B ◁ x n) = δ • x n := by
    have := ptrL_bimod (cup := cup) (cap := cap) (x n) (𝟙 _) (𝟙 _)
    rwa [ptrL_id hδ, MonoidalCategory.whiskerLeft_id, Category.id_comp, Category.comp_id,
      Category.comp_id, Linear.comp_smul, Category.comp_id] at this
  rw [← ptrL_smul, ← T.up]
  rcases n with _ | n
  · rw [GamM_zero, Category.comp_id, h1]; simp [cc]
  · rw [GamM_succ T.cross, Preadditive.comp_add, Category.comp_id, Linear.comp_smul, ptrL_add,
      ptrL_smul, ptrL_bimod, ptrL_hd, hθ, h1, MonoidalLinear.smul_whiskerRight, id_whiskerRight,
      Linear.smul_comp, Category.id_comp, Linear.comp_smul, T.right, smul_smul, smul_smul, ← add_smul,
      mul_assoc]

variable {E : C} {x : ∀ n, tpow E n ⟶ tpow E n}

/-- **The elements `y_n`** of the annulus with two boundary points. -/
noncomputable def yy (s u : R) (x : ∀ n, tpow E n ⟶ tpow E n) (n : ℕ) : (⟨E⟩ : HTr R C) ⟶ ⟨E⟩ :=
  (s ^ n * cc u (n + 1)) • arc n (x (n + 1))

/-- the elements `h_n` of the annulus -/
noncomputable def hh (R : Type r) [CommRing R] [Linear R C] [MonoidalLinear R C]
    (x : ∀ n, tpow E n ⟶ tpow E n) (n : ℕ) : 𝟙_ (HTr R C) ⟶ 𝟙_ (HTr R C) := clos (x n)

theorem arc_step {b : E ⊗ E ⟶ E ⊗ E} {c d : R} (hcd : d * c = 1) (T : Tower E b c x) (n : ℕ) :
    (d ^ (n + 1) * cc c (n + 2)) • arc (R := R) (n + 1) (x (n + 2)) =
      d • (turn R E ≫ ((d ^ n * cc c (n + 1)) • arc (R := R) n (x (n + 1)) : (⟨E⟩ : HTr R C) ⟶ ⟨E⟩)) +
        cls R (tpow E (n + 1)) (E ◁ x (n + 1) ≫ pass b (n + 1)) := by
  have h := arc_succ (R := R) T.cross n (x (n + 1)) (x (n + 2)) (T.up (n + 1)) (T.left n)
  have p : d ^ (n + 1) * c ^ (n + 1) = 1 := by rw [← mul_pow, hcd, one_pow]
  rw [mul_smul, h, smul_add, smul_smul (d ^ (n + 1)) (c ^ (n + 1)), p, one_smul, Linear.comp_smul,
    smul_smul, smul_smul, pow_succ', mul_assoc]

/-- **Hadji–Morton (7)** -/
theorem yy_succ_L (hsu : s * u = 1) (T : Tower E (β_ E E).inv u x) (n : ℕ) :
    yy s u x (n + 1) = s • (turn R E ≫ yy s u x n) + sideL ⟨E⟩ (hh R x (n + 1)) := by
  rw [yy, arc_step hsu T, pass_inv, hh, sideL_clos]; rfl

/-- **Hadji–Morton (6)** -/
theorem yy_succ_R (hsu : s * u = 1) (T : Tower E (β_ E E).hom s x) (n : ℕ) :
    yy s u x (n + 1) = u • (turn R E ≫ yy s u x n) + sideR ⟨E⟩ (hh R x (n + 1)) := by
  rw [yy, yy, cc_flip hsu, cc_flip hsu, arc_step (by rw [mul_comm, hsu]) T, pass_hom, hh, sideR_clos]

theorem hh_zero (h0 : x 0 = 𝟙 _) : hh R x 0 = 𝟙 _ := by
  rw [hh, clos, h0, Category.id_comp]
  change _ = ofHom R (𝟙 (𝟙_ C))
  rw [ofHom, Category.id_comp, unitors_equal, unitors_inv_equal]

theorem yy_zero (h0 : x 0 = 𝟙 _) (T : Tower E (β_ E E).inv u x) : yy s u x 0 = 𝟙 _ := by
  have := T.up 0
  rw [GamM_zero, Category.comp_id, h0, MonoidalCategory.whiskerLeft_id] at this
  rw [yy, pow_zero, one_mul, ← arc_smul, ← this]
  change _ = ofHom R (𝟙 E)
  rw [arc, ofHom, Category.id_comp, Category.id_comp]; rfl

/-- `(s - s⁻¹) y_n = s r(h_n) - s⁻¹ l(h_n)` -/
theorem yy_sides (hsu : s * u = 1) (h0 : x 0 = 𝟙 _) (Tn : Tower E (β_ E E).inv u x)
    (Tp : Tower E (β_ E E).hom s x) (n : ℕ) :
    (s - u) • yy s u x n = s • sideR ⟨E⟩ (hh R x n) - u • sideL ⟨E⟩ (hh R x n) := by
  rcases n with _ | n
  · rw [yy_zero h0 Tn, hh_zero h0, sideR_id, sideL_id, sub_smul]
  · rw [sub_smul]
    conv_lhs => rw [yy_succ_R hsu Tp]
    rw [show u • (u • (turn R E ≫ yy s u x n) + sideR ⟨E⟩ (hh R x (n + 1))) =
      u • yy s u x (n + 1) by rw [← yy_succ_R hsu Tp], yy_succ_L hsu Tn, smul_add, smul_add, smul_smul,
      smul_smul, mul_comm s u]
    abel

theorem clos_smul {W : C} (c : R) (y : W ⟶ W) : clos (R := R) (c • y) = c • clos y := by
  rw [clos, clos, ← cls_smul, Linear.smul_comp, Linear.comp_smul]

/-- the closure of `y_n` over the annulus -/
theorem closeR_yy (hsu : s * u = 1) {x : ∀ n, tpow A n ⟶ tpow A n}
    (hδ : cup ≫ cap = δ • 𝟙 _) (hθ : ptrR cup cap (β_ A A).inv = θ • 𝟙 _)
    (Tn : Tower A (β_ A A).inv u x) (Tp : Tower A (β_ A A).hom s x) (n : ℕ) :
    closeR (D := HTr R C) (A := ⟨A⟩) (B := ⟨B⟩) (incl.map cup) (incl.map cap) (yy s u x n) =
      (δ + u * θ * cc u n) • hh R x n := by
  have a := absorb Tp.cross n (x (n + 1)) (Tp.abs n)
  have p : u ^ n * s ^ n = 1 := by rw [← mul_pow, mul_comm u, hsu, one_pow]
  have e : arc (R := R) n (x (n + 1)) = u ^ n • cls R (tpow A n) (x (n + 1) ≫ (β_ A (tpow A n)).hom) := by
    rw [← pass_hom, a, cls_smul, smul_smul, p, one_smul]; rfl
  rw [yy, e, smul_smul, closeR_smul, closeR_cls, show s ^ n * cc u (n + 1) * u ^ n = cc u (n + 1) by
    linear_combination cc u (n + 1) * p, hh, ← clos_smul, ← clos_smul, Tn.ptrR hδ hθ]

/-- the closure of `y_n` under the annulus -/
theorem closeL_yy (hsu : s * u = 1) {x : ∀ n, tpow B n ⟶ tpow B n}
    (hδ : cup ≫ cap = δ • 𝟙 _) (hθ : ptrL cup cap (β_ B B).hom = θ • 𝟙 _)
    (Tn : Tower B (β_ B B).inv u x) (Tp : Tower B (β_ B B).hom s x) (n : ℕ) :
    closeL (D := HTr R C) (A := ⟨A⟩) (B := ⟨B⟩) (incl.map cup) (incl.map cap) (yy s u x n) =
      (δ + s * θ * cc s n) • hh R x n := by
  have a := absorb Tn.cross n (x (n + 1)) (Tn.abs n)
  have p : s ^ n * u ^ n = 1 := by rw [← mul_pow, hsu, one_pow]
  have e : arc (R := R) n (x (n + 1)) = s ^ n • cls R (tpow B n) (x (n + 1) ≫ (β_ (tpow B n) B).inv) := by
    rw [← pass_inv, a, cls_smul, smul_smul, p, one_smul]; rfl
  rw [yy, cc_flip hsu, e, smul_smul, closeL_smul, closeL_cls,
    show u ^ n * cc s (n + 1) * s ^ n = cc s (n + 1) by linear_combination cc s (n + 1) * p,
    hh, ← clos_smul, ← clos_smul, Tp.ptrL hδ hθ]

theorem incl_loop (hδ : cup ≫ cap = δ • 𝟙 _) :
    (incl (R := R)).map cup ≫ incl.map cap = δ • 𝟙 (𝟙_ (HTr R C)) := by
  rw [← incl.map_comp, hδ, incl_smul]; exact congrArg (δ • ·) (incl.map_id _)

/-- **Hadji–Morton, Lemma 1.4**, for the strand on the left of the loop. -/
theorem meridian_left (hsu : s * u = 1) {x : ∀ n, tpow A n ⟶ tpow A n} (h0 : x 0 = 𝟙 _)
    (hδ : cup ≫ cap = δ • 𝟙 _) (hθ : ptrR cup cap (β_ A A).inv = θ • 𝟙 _)
    (Tn : Tower A (β_ A A).inv u x) (Tp : Tower A (β_ A A).hom s x) (n : ℕ) :
    meridian (D := HTr R C) (A := ⟨A⟩) (B := ⟨B⟩) (incl.map cup) (incl.map cap) (hh R x n) =
      (θ * (s * u ^ (2 * n) - s) + δ) • hh R x n := by
  have hl := incl_loop (R := R) hδ
  have h := congrArg End.of (yy_sides hsu h0 Tn Tp n)
  change (s - u) • End.of (yy s u x n) = s • End.of (sideR _ _) - u • End.of (sideL _ _) at h
  replace h := congrArg (closeRL (D := HTr R C) (A := ⟨A⟩) (B := ⟨B⟩) R (incl.map cup) (incl.map cap)) h
  rw [map_sub, map_smul, map_smul, map_smul] at h
  replace h := congrArg End.asHom h
  change (s - u) • closeR _ _ (yy s u x n) = s • closeR _ _ (sideR _ _) - u • meridian _ _ _ at h
  have r1 := closeR_sideR_comp (D := HTr R C) (A := ⟨A⟩) (B := ⟨B⟩) (cup := incl.map cup)
    (cap := incl.map cap) (hh R x n) (𝟙 _)
  rw [Category.comp_id, closeR_id, hl, Linear.comp_smul, Category.comp_id] at r1
  rw [closeR_yy hsu hδ hθ Tn Tp, r1, smul_smul, smul_smul] at h
  have h2 := congrArg (s • ·) h
  simp only [smul_sub, smul_smul, hsu, one_smul] at h2
  rw [← sub_sub_cancel ((_ : R) • hh R x n) (meridian _ _ _), ← h2, ← sub_smul]
  congr 1
  linear_combination (-(s * θ)) * cc_mul hsu n + δ * hsu

/-- **Hadji–Morton, Lemma 1.4**, for the strand on the right of the loop. -/
theorem meridian_right (hsu : s * u = 1) {x : ∀ n, tpow B n ⟶ tpow B n} (h0 : x 0 = 𝟙 _)
    (hδ : cup ≫ cap = δ • 𝟙 _) (hθ : ptrL cup cap (β_ B B).hom = θ • 𝟙 _)
    (Tn : Tower B (β_ B B).inv u x) (Tp : Tower B (β_ B B).hom s x) (n : ℕ) :
    meridian (D := HTr R C) (A := ⟨A⟩) (B := ⟨B⟩) (incl.map cup) (incl.map cap) (hh R x n) =
      (θ * (u * s ^ (2 * n) - u) + δ) • hh R x n := by
  have hl := incl_loop (R := R) hδ
  have h := congrArg End.of (yy_sides hsu h0 Tn Tp n)
  change (s - u) • End.of (yy s u x n) = s • End.of (sideR _ _) - u • End.of (sideL _ _) at h
  replace h := congrArg (closeLL (D := HTr R C) (A := ⟨A⟩) (B := ⟨B⟩) R (incl.map cup) (incl.map cap)) h
  rw [map_sub, map_smul, map_smul, map_smul] at h
  replace h := congrArg End.asHom h
  change (s - u) • closeL _ _ (yy s u x n) = s • closeL _ _ (sideR _ _) - u • closeL _ _ (sideL _ _) at h
  have r1 := closeL_sideL_comp (D := HTr R C) (A := ⟨A⟩) (B := ⟨B⟩) (cup := incl.map cup)
    (cap := incl.map cap) (hh R x n) (𝟙 _)
  rw [Category.comp_id, closeL_id, hl, Linear.comp_smul, Category.comp_id] at r1
  rw [closeL_yy hsu hδ hθ Tn Tp, r1, closeL_sideR, smul_smul, smul_smul] at h
  have h2 := congrArg (u • ·) h
  have hus : u * s = 1 := by rw [mul_comm, hsu]
  simp only [smul_sub, smul_smul, hus, one_smul] at h2
  rw [← sub_add_cancel (meridian _ _ _) ((_ : R) • hh R x n), ← h2, ← add_smul]
  congr 1
  linear_combination (-(u * θ)) * cc_mul hus n + δ * hsu

end QOU.OrientedSkein.AnnulusRow
