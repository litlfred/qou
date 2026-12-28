/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.OS.Diagram.Images
import BraidKnotOctonion.OS.Diagram.Braided

/-!
# The images of the elementary diagrams satisfy the moves

`OSCat q q⁻¹ t δ` is braided (`OS.Letters.braided`), so its braiding and pairings satisfy the moves
of Figure 1 (`osMoves`). The strings `img` represent these morphisms (`osStr`).

-- Ref: [brundan2017] Brundan, Representations of the oriented skein category, Theorem 1.1
-/

set_option autoImplicit false

namespace QOU.OrientedSkein.Diagram

open CategoryTheory MonoidalCategory QOU.OrientedSkein.OS

universe v u

noncomputable section

section Copy

variable {R : Type*} [CommRing R]
variable {𝒞 : Type u} [Category.{v} 𝒞] [Preadditive 𝒞] [Linear R 𝒞]
  [MonoidalCategory 𝒞] [MonoidalPreadditive 𝒞] [MonoidalLinear R 𝒞]

/-- The same moves with other names for the diagrams. -/
def Moves.copy {z t δ : R} {V : Bool → 𝒞} (M : Moves z t δ V)
    (X : ∀ _ a b : Bool, V a ⊗ V b ⟶ V b ⊗ V a) (cT : 𝟙_ 𝒞 ⟶ V true ⊗ V false)
    (cF : 𝟙_ 𝒞 ⟶ V false ⊗ V true) (kT : V true ⊗ V false ⟶ 𝟙_ 𝒞) (kF : V false ⊗ V true ⟶ 𝟙_ 𝒞)
    (hX : M.X = X) (h1 : M.cupT = cT) (h2 : M.cupF = cF) (h3 : M.capT = kT) (h4 : M.capF = kF) :
    Moves z t δ V where
  X := X
  cupT := cT
  cupF := cF
  capT := kT
  capF := kF
  zigE := by subst hX h1 h2 h3 h4; exact M.zigE
  zigE' := by subst hX h1 h2 h3 h4; exact M.zigE'
  zigF := by subst hX h1 h2 h3 h4; exact M.zigF
  zigF' := by subst hX h1 h2 h3 h4; exact M.zigF'
  slideT := by subst hX h1 h2 h3 h4; exact M.slideT
  slideF := by subst hX h1 h2 h3 h4; exact M.slideF
  r2 := by subst hX h1 h2 h3 h4; exact M.r2
  r2F := by subst hX h1 h2 h3 h4; exact M.r2F
  r2E := by subst hX h1 h2 h3 h4; exact M.r2E
  r3 := by subst hX h1 h2 h3 h4; exact M.r3
  fr1 := by subst hX h1 h2 h3 h4; exact M.fr1
  skein := by subst hX h1 h2 h3 h4; exact M.skein
  twist := by subst hX h1 h2 h3 h4; exact M.twist
  dim := by subst hX h1 h2 h3 h4; exact M.dim

end Copy

variable {R : Type*} [CommRing R] {q qi t ti δ : R}

/-- The strands of `OSCat`. -/
def st (q qi t δ : R) (b : Bool) : OSCat q qi t δ := ⟨[b]⟩

instance : ExactPairing (st q qi t δ false) (st q qi t δ true) :=
  inferInstanceAs (ExactPairing (OSCat.F q qi t δ) (OSCat.E q qi t δ))

/-- `OSCat` satisfies the moves. -/
def osMoves (hg : Good q qi t ti δ) : Moves (q - qi) t δ (st q qi t δ) :=
  letI := Letters.braided hg
  ofBraided (st q qi t δ) _ _ rfl rfl
    (by
      change (Letters.br hg (OSCat.E q qi t δ) (OSCat.E q qi t δ)).hom -
        (Letters.br hg (OSCat.E q qi t δ) (OSCat.E q qi t δ)).inv = _
      have e : Letters.br hg (OSCat.E q qi t δ) (OSCat.E q qi t δ) = Letters.SIso hg :=
        Iso.ext (Letters.br_EE hg)
      rw [e]
      exact sub_sub_cancel _ _)
    (by
      have h := Letters.th_C hg
      have h2 := h.symm.trans (Category.id_comp _)
      refine Eq.trans ?_ h2
      refine Eq.trans ?_ (congrArg (_ ≫ ·) (Letters.th_pair hg false true)).symm
      exact (Linear.comp_smul _ _ _ _ _ _).symm)
    (by
      have h := (OSCat.datum q qi t δ).dim
      rw [← Letters.br_FE hg] at h
      exact h)

theorem osMoves_S (hg : Good q qi t ti δ) :
    (osMoves hg).X true true true = OSCat.gen .S := Letters.br_EE hg

theorem osMoves_T (hg : Good q qi t ti δ) :
    (osMoves hg).X true false true = OSCat.gen .T := Letters.br_FE hg

theorem osMoves_C (hg : Good q qi t ti δ) : (osMoves hg).cupF = OSCat.gen .C := rfl

theorem osMoves_D (hg : Good q qi t ti δ) : (osMoves hg).capT = OSCat.gen .D := rfl

end

end QOU.OrientedSkein.Diagram
