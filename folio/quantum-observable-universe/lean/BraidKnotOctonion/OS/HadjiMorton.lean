/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.AnnulusDeterminant
import BraidKnotOctonion.AnnulusLoop
import BraidKnotOctonion.OS.MortonPowerSums
import BraidKnotOctonion.OS.MortonAnnulus

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Hadji–Morton in the Homfly skein of the annulus

-- Ref: [arxiv-math-0408078v2] Hadji, Morton, A basis for the full Homfly skein of the annulus
-/

namespace QOU.OrientedSkein.OS

open CategoryTheory MonoidalCategory _root_.MathlibExt _root_.MathlibExt.HTr
  _root_.MathlibExt.Meridian _root_.MathlibExt.MeridianDeterminant QOU.SchurWeyl
  QOU.OrientedSkein.Morton QOU.OrientedSkein.AnnulusRow

noncomputable section

section

variable {R : Type*} [CommRing R] {q qi t ti δ : R}

/-- The downward strand satisfies the Homfly skein relation for the braiding. -/
theorem skein_F (hg : Good q qi t ti δ) :
    letI := Letters.braided hg
    Skein q qi (OSCat.F q qi t δ) := by
  letI := Letters.braided hg
  have e : β_ (OSCat.F q qi t δ) (OSCat.F q qi t δ) = Letters.WIso hg :=
    Iso.ext ((Letters.cw_single hg false _).trans (hbw_single (Letters.cF hg) false))
  refine ⟨hg.hq, ?_⟩
  rw [e]
  change rot _ (rot _ _) - rot _ (rot _ _) = _
  have : (Letters.SIso hg).inv = (OSCat.cross q qi t δ).S + (-(q - qi)) • 𝟙 _ := by
    rw [neg_smul, ← sub_eq_add_neg]; rfl
  rw [this, rot_add, rot_add, rot_smul, rot_smul, rot_rot_id]
  module

theorem dim_loop (hg : Good q qi t ti δ) :
    letI := Letters.braided hg
    η_ (OSCat.F q qi t δ) (OSCat.E q qi t δ) ≫ (β_ (OSCat.F q qi t δ) (OSCat.E q qi t δ)).hom ≫
      ε_ (OSCat.F q qi t δ) (OSCat.E q qi t δ) = (ti * δ) • 𝟙 _ := by
  letI := Letters.braided hg
  have hT : (β_ (OSCat.F q qi t δ) (OSCat.E q qi t δ)).hom = (OSCat.datum q qi t δ).T :=
    Letters.br_FE hg
  rw [hT]; exact Letters.loop_eq hg

theorem unscale {C : Type*} [Category C] [Preadditive C] [Linear R C] (ht : t * ti = 1) {X Y : C}
    {f g : X ⟶ Y} (h : (t * t) • f = g) : f = (ti * ti) • g := by
  rw [← h, smul_smul, show ti * ti * (t * t) = 1 by linear_combination (t * ti + 1) * ht, one_smul]

theorem cap_frame (hg : Good q qi t ti δ) :
    letI := Letters.braided hg
    (β_ (OSCat.E q qi t δ) (OSCat.F q qi t δ)).hom ≫ (β_ (OSCat.F q qi t δ) (OSCat.E q qi t δ)).hom ≫
      ε_ (OSCat.F q qi t δ) (OSCat.E q qi t δ) =
      (ti * ti) • ε_ (OSCat.F q qi t δ) (OSCat.E q qi t δ) := by
  letI := Letters.braided hg
  have h : Letters.th hg [true, false] ≫ ε_ (OSCat.F q qi t δ) (OSCat.E q qi t δ) =
    ε_ (OSCat.F q qi t δ) (OSCat.E q qi t δ) ≫ 𝟙 _ := Letters.th_D hg
  have h2 := (congrArg (· ≫ ε_ (OSCat.F q qi t δ) (OSCat.E q qi t δ))
    (Letters.th_pair hg true false)).symm.trans h
  refine unscale hg.ht (Eq.trans ?_ (h2.trans (Category.comp_id _)))
  exact (congrArg _ (Category.assoc _ _ _).symm).trans (Linear.smul_comp _ _ _ _ _ _).symm

theorem cup_frame (hg : Good q qi t ti δ) :
    letI := Letters.braided hg
    η_ (OSCat.F q qi t δ) (OSCat.E q qi t δ) ≫ (β_ (OSCat.F q qi t δ) (OSCat.E q qi t δ)).hom ≫
      (β_ (OSCat.E q qi t δ) (OSCat.F q qi t δ)).hom =
      (ti * ti) • η_ (OSCat.F q qi t δ) (OSCat.E q qi t δ) := by
  letI := Letters.braided hg
  have h : 𝟙 _ ≫ η_ (OSCat.F q qi t δ) (OSCat.E q qi t δ) =
    η_ (OSCat.F q qi t δ) (OSCat.E q qi t δ) ≫ Letters.th hg [false, true] := Letters.th_C hg
  have h2 := h.trans (congrArg (η_ (OSCat.F q qi t δ) (OSCat.E q qi t δ) ≫ ·)
    (Letters.th_pair hg false true))
  refine unscale hg.ht (Eq.trans ?_ (h2.symm.trans (Category.id_comp _)))
  exact (Linear.comp_smul _ _ _ _ _ _).symm

end

universe r

variable {R : Type r} [CommRing R] {s v : Rˣ} {δ : R}

/-- the parameters: `δ (s - s⁻¹) = v⁻¹ - v` -/
theorem good (hδ : ((s : R) - ((s⁻¹ : Rˣ) : R)) * δ = ((v⁻¹ : Rˣ) : R) - v) :
    Good (s : R) ((s⁻¹ : Rˣ) : R) ((v⁻¹ : Rˣ) : R) (v : R) δ := ⟨s.mul_inv, v.inv_mul, hδ⟩

variable (s v δ) in
/-- the skein category of oriented tangles -/
abbrev T := OSCat (s : R) ((s⁻¹ : Rˣ) : R) ((v⁻¹ : Rˣ) : R) δ

variable (hδ : ((s : R) - ((s⁻¹ : Rˣ) : R)) * δ = ((v⁻¹ : Rˣ) : R) - v)

/-- **The Homfly skein of the annulus** -/
abbrev Annulus : Type _ := letI := Letters.braided (good hδ); Ann R (T s v δ)

/-- the closed row idempotents, on strands of either direction; `0` for negative indices -/
def h (H : ∀ n, Hecke R (s : R) ((s⁻¹ : Rˣ) : R) n) : ℤ → Annulus hδ :=
  letI := Letters.braided (good hδ); hZ (skein_E (good hδ)) H

/-- the closed row idempotents on strands of the other direction -/
def h' (H : ∀ n, Hecke R (s : R) ((s⁻¹ : Rˣ) : R) n) : ℤ → Annulus hδ :=
  letI := Letters.braided (good hδ); hZ (skein_F (good hδ)) H

/-- **The determinant `A_w`** -/
def A (H : ∀ n, Hecke R (s : R) ((s⁻¹ : Rˣ) : R) n) {N : ℕ} (star : Fin N → Bool) (w : Fin N → ℤ) :
    Annulus hδ := letI := Letters.braided (good hδ); D N (entry (h hδ H) (h' hδ H) star w)

/-- **The meridian map `φ̄`** -/
def merE : Annulus hδ →ₗ[R] Annulus hδ :=
  letI := Letters.braided (good hδ)
  meridianL (D := HTr R (T s v δ)) (A := ⟨OSCat.E _ _ _ _⟩) (B := ⟨OSCat.F _ _ _ _⟩) R
    (incl.map (cupE v _ _)) (incl.map (ε_ _ _))

/-- **The meridian map `φ`**, with the opposite direction -/
def merF : Annulus hδ →ₗ[R] Annulus hδ :=
  letI := Letters.braided (good hδ)
  meridianL (D := HTr R (T s v δ)) (A := ⟨OSCat.F _ _ _ _⟩) (B := ⟨OSCat.E _ _ _ _⟩) R
    (incl.map (η_ _ _)) (incl.map (capF v _ _))

variable {H : ∀ n, Hecke R (s : R) ((s⁻¹ : Rˣ) : R) n}
  (hH : RowIdempotents R (s : R) ((s⁻¹ : Rˣ) : R) s.mul_inv H)

include hH

/-- **Hadji–Morton, Theorem 3.1**, in the Homfly skein of the annulus, for `φ̄`.

Cited result: arxiv-math-0408078v2#theorem:3.1 -/
theorem merE_A {N : ℕ} (star : Fin N → Bool) (w : Fin N → ℤ) :
    merE hδ (A hδ H star w) = value s v δ star w • A hδ H star w := by
  letI := Letters.braided (good hδ)
  exact End.ext (meridian_det_left (skein_E (good hδ)) (skein_F (good hδ)) hH (morton_annulus_comm (good hδ)) hδ
    (loopE (dim_loop (good hδ))) (loopE_E (cup_frame (good hδ)))
    (loopE_F (cup_frame (good hδ)) (cap_frame (good hδ))) star w)

/-- **Hadji–Morton, Theorem 3.1**, in the Homfly skein of the annulus, for `φ`.

Cited result: arxiv-math-0408078v2#theorem:3.1 -/
theorem merF_A {N : ℕ} (star : Fin N → Bool) (w : Fin N → ℤ) :
    merF hδ (A hδ H star w) = value s⁻¹ v⁻¹ δ star w • A hδ H star w := by
  letI := Letters.braided (good hδ)
  exact End.ext (meridian_det_right (skein_E (good hδ)) (skein_F (good hδ)) hH (morton_annulus_comm (good hδ)) hδ
    (loopF (dim_loop (good hδ))) (loopF_F (cap_frame (good hδ))) loopF_E star w)

end

end QOU.OrientedSkein.OS
