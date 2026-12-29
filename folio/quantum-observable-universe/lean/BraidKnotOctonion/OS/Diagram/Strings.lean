/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.OS.Diagram.Skein

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The strings `img` represent the crossings, cups and caps of `OSCat`

-- Ref: [brundan2017] Brundan, Representations of the oriented skein category, Theorem 1.1
-/

set_option autoImplicit false

namespace QOU.OrientedSkein.Diagram

open CategoryTheory MonoidalCategory QOU.OrientedSkein.OS

noncomputable section

variable {R : Type*} [CommRing R] {q qi t ti δ : R}

/-- The crossing given by the string `img`. -/
def sX (q qi t δ : R) (o a b : Bool) :
    st q qi t δ a ⊗ st q qi t δ b ⟶ st q qi t δ b ⊗ st q qi t δ a :=
  homMk (img (q - qi) t (.X o a b)) (img_mem _ _ (.X o a b))

/-- The cup `↑↓` given by the string `img`. -/
def sCupT (q qi t δ : R) : 𝟙_ (OSCat q qi t δ) ⟶ st q qi t δ true ⊗ st q qi t δ false :=
  homMk (img (q - qi) t (.cup true)) (img_mem _ _ (.cup true))

/-- The cup `↓↑` given by the string `img`. -/
def sCupF (q qi t δ : R) : 𝟙_ (OSCat q qi t δ) ⟶ st q qi t δ false ⊗ st q qi t δ true :=
  homMk (img (q - qi) t (.cup false)) (img_mem _ _ (.cup false))

/-- The cap `↑↓` given by the string `img`. -/
def sCapT (q qi t δ : R) : st q qi t δ true ⊗ st q qi t δ false ⟶ 𝟙_ (OSCat q qi t δ) :=
  homMk (img (q - qi) t (.cap true)) (img_mem _ _ (.cap true))

/-- The cap `↓↑` given by the string `img`. -/
def sCapF (q qi t δ : R) : st q qi t δ false ⊗ st q qi t δ true ⟶ 𝟙_ (OSCat q qi t δ) :=
  homMk (img (q - qi) t (.cap false)) (img_mem _ _ (.cap false))

/-- Compare two strings after unfolding. -/
macro "str_eq" : tactic =>
  `(tactic| (
    os_unfold
    try simp only [← homMk_smul, ← homMk_add, ← homMk_sub]
    refine homMk_congr ?_ _ _
    simp only [img, side2, st, whiskA_pth, map_smul, map_sub, map_add, smul_mul_assoc,
    mul_smul_comm]
    path_simp
    try rfl))

theorem sX_TTT : sX q qi t δ true true true = OSCat.gen .S := rfl

theorem sX_TFT : sX q qi t δ true false true = OSCat.gen .T := rfl

theorem sX_FTF : sX q qi t δ false true false =
    𝟙 (st q qi t δ true ⊗ st q qi t δ false) ⊗≫
      sCupF q qi t δ ▷ (st q qi t δ true ⊗ st q qi t δ false) ⊗≫
      st q qi t δ false ◁ sX q qi t δ true true true ▷ st q qi t δ false ⊗≫
        (st q qi t δ false ⊗ st q qi t δ true) ◁ sCapT q qi t δ ⊗≫
          𝟙 (st q qi t δ false ⊗ st q qi t δ true) := by
  simp only [sX, sCupF, sCapT]; str_eq

theorem sX_TFF : sX q qi t δ true false false =
    𝟙 (st q qi t δ false ⊗ st q qi t δ false) ⊗≫
      sCupF q qi t δ ▷ (st q qi t δ false ⊗ st q qi t δ false) ⊗≫
      st q qi t δ false ◁ sX q qi t δ false true false ▷ st q qi t δ false ⊗≫
        (st q qi t δ false ⊗ st q qi t δ false) ◁ sCapT q qi t δ ⊗≫
          𝟙 (st q qi t δ false ⊗ st q qi t δ false) := by
  simp only [sX, sCupF, sCapT]; str_eq

theorem sX_FTT : sX q qi t δ false true true = sX q qi t δ true true true - (q - qi) • 𝟙 _ := by
  simp only [sX]; str_eq

theorem sX_FFF : sX q qi t δ false false false = sX q qi t δ true false false - (q - qi) • 𝟙 _ := by
  simp only [sX]; str_eq

theorem sX_TTF : sX q qi t δ true true false =
    sX q qi t δ false true false - (q - qi) • (sCapT q qi t δ ≫ sCupF q qi t δ) := by
  simp only [sX, sCupF, sCapT]; str_eq

theorem sX_FFT : sX q qi t δ false false true = sX q qi t δ true false true +
    ((q - qi) * t ^ 2) • (sX q qi t δ true false true ≫ sCapT q qi t δ ≫ sCupF q qi t δ ≫
      sX q qi t δ true false true) := by
  simp only [sX, sCupF, sCapT]; str_eq

theorem sCupT_eq : sCupT q qi t δ = t • (sCupF q qi t δ ≫ sX q qi t δ true false true) := by
  simp only [sX, sCupF, sCupT]; str_eq

theorem sCapF_eq : sCapF q qi t δ = t • (sX q qi t δ true false true ≫ sCapT q qi t δ) := by
  simp only [sX, sCapF, sCapT]; str_eq

theorem osMoves_X (hg : Good q qi t ti δ) : (osMoves hg).X = sX q qi t δ := by
  have a1 : (osMoves hg).X true true true = sX q qi t δ true true true := osMoves_S hg
  have a2 : (osMoves hg).X true false true = sX q qi t δ true false true := osMoves_T hg
  have a3 : (osMoves hg).cupF = sCupF q qi t δ := osMoves_C hg
  have a4 : (osMoves hg).capT = sCapT q qi t δ := osMoves_D hg
  have a5 : (osMoves hg).X false true false = sX q qi t δ false true false := by
    rw [sX_FTF, ← a1, ← a3, ← a4]; exact ((osMoves hg).rot_X true true).symm
  have a6 : (osMoves hg).X true false false = sX q qi t δ true false false := by
    rw [sX_TFF, ← a5, ← a3, ← a4]; exact ((osMoves hg).rot_X false false).symm
  funext o a b
  rcases o with _ | _ <;> rcases a with _ | _ <;> rcases b with _ | _
  · rw [(osMoves hg).X_false_FF, a6, sX_FFF]
  · rw [(osMoves hg).X_false_FE, a2, a3, a4, sX_FFT]
  · exact a5
  · rw [(osMoves hg).X_false_EE, a1, sX_FTT]
  · exact a6
  · exact a2
  · rw [(osMoves hg).X_true_EF, a5, a3, a4, sX_TTF]
  · exact a1

/-- **The strings `img` satisfy the moves of Figure 1** in `OSCat q q⁻¹ t δ`. -/
def osStr (hg : Good q qi t ti δ) : Moves (q - qi) t δ (st q qi t δ) :=
  (osMoves hg).copy (sX q qi t δ) (sCupT q qi t δ) (sCupF q qi t δ) (sCapT q qi t δ)
    (sCapF q qi t δ)
    (osMoves_X hg)
    (by rw [(osMoves hg).cup_true, osMoves_X hg, sCupT_eq]; rfl) rfl rfl
    (by rw [(osMoves hg).cap_false, osMoves_X hg, sCapF_eq]; rfl)

end

end QOU.OrientedSkein.Diagram
