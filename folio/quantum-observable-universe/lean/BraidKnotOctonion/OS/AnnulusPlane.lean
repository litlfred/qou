/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.AnnulusPlane
import BraidKnotOctonion.OS.HadjiMorton

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The closed row idempotents in the Homfly skein of the plane

-- Ref: [arxiv-math-0408078v2] Hadji, Morton, A basis for the full Homfly skein of the annulus, §3
-/

namespace QOU.OrientedSkein.OS

open CategoryTheory MonoidalCategory _root_.MathlibExt _root_.MathlibExt.HTr
  _root_.MathlibExt.RibbonTrace _root_.MathlibExt.BalancedCategory _root_.MathlibExt.MurphySeries
  QOU.SchurWeyl QOU.OrientedSkein.Morton QOU.OrientedSkein.AnnulusRow

noncomputable section

variable {R : Type*} [CommRing R] {q qi t ti δ : R}

theorem dim_F (hg : Good q qi t ti δ) :
    letI := Letters.braided hg; letI := Letters.rigid hg; letI := Letters.ribbon hg
    dimR (OSCat.F q qi t δ) = δ • 𝟙 _ := by
  letI := Letters.braided hg; letI := Letters.rigid hg; letI := Letters.ribbon hg
  have ht : twist (OSCat.F q qi t δ) = t • 𝟙 _ := Letters.th_single hg false
  rw [dimR, trR_eq_pairing (OSCat.E q qi t δ), ht, Category.id_comp, MonoidalLinear.smul_whiskerRight,
    id_whiskerRight, Linear.smul_comp, Category.id_comp, Linear.comp_smul, dim_loop hg, smul_smul,
    ← mul_assoc, hg.ht, one_mul]

theorem dim_E (hg : Good q qi t ti δ) :
    letI := Letters.braided hg; letI := Letters.rigid hg; letI := Letters.ribbon hg
    dimR (OSCat.E q qi t δ) = δ • 𝟙 _ := by
  letI := Letters.braided hg; letI := Letters.rigid hg; letI := Letters.ribbon hg
  have ht : twist (OSCat.E q qi t δ) = t • 𝟙 _ := Letters.th_single hg true
  letI := BraidedCategory.exactPairing_swap (OSCat.F q qi t δ) (OSCat.E q qi t δ)
  rw [dimR, trR_eq_pairing (OSCat.F q qi t δ), ht, Category.id_comp, MonoidalLinear.smul_whiskerRight,
    id_whiskerRight, Linear.smul_comp, Category.id_comp, Linear.comp_smul]
  have h : η_ (OSCat.E q qi t δ) (OSCat.F q qi t δ) ≫
      (β_ (OSCat.E q qi t δ) (OSCat.F q qi t δ)).hom ≫ ε_ (OSCat.E q qi t δ) (OSCat.F q qi t δ) =
      (ti * δ) • 𝟙 _ := by
    change (η_ (OSCat.F q qi t δ) (OSCat.E q qi t δ) ≫ (β_ (OSCat.E q qi t δ) (OSCat.F q qi t δ)).inv) ≫ _ ≫
      (β_ (OSCat.F q qi t δ) (OSCat.E q qi t δ)).hom ≫ ε_ (OSCat.F q qi t δ) (OSCat.E q qi t δ) = _
    rw [Category.assoc, Iso.inv_hom_id_assoc]
    exact dim_loop hg
  rw [h, smul_smul, ← mul_assoc, hg.ht, one_mul]

end

end QOU.OrientedSkein.OS
