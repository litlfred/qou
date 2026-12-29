/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.OS.Diagram.Presentation
import BraidKnotOctonion.OS.Diagram.Moves

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The elementary diagrams satisfy the moves, and the relations (1)–(5)

`dgm` reads the relations of Figure 1 as equations between morphisms of `Dgm z t δ`. The
consequences found in `Moves` then give the relations (1)–(5) for `S`, `T`, `C`, `D`.

-- Ref: [brundan2017] Brundan, Representations of the oriented skein category, Theorem 1.1
-/

set_option autoImplicit false

namespace QOU.OrientedSkein.Diagram

open MathlibExt.PresentedMonoidal QOU.OrientedSkein CategoryTheory MonoidalCategory

noncomputable section

section Generic

variable {R : Type*} [CommRing R] {A : Type*} {σ : Signature A} {P : Relations R σ}

/-- A given relation as an equation between morphisms. -/
theorem given_eq (ρ : P.Rel) {X Y : PCat P} (hX : X.w = P.src ρ) (hY : Y.w = P.tgt ρ)
    {f g : PA R σ} (hf : f ∈ supp R σ X.w Y.w) (hg : g ∈ supp R σ X.w Y.w)
    (hfl : f = P.lhs ρ) (hgr : g = P.rhs ρ) : (homMk f hf : X ⟶ Y) = homMk g hg := by
  subst hfl hgr
  refine homMk_eq_homMk _ _ ?_
  have := whiskA_rel_mem_rels (Relator.given ρ) [] [] (x := X.w) (y := Y.w)
    (by simpa [Relator.src] using hX) (by simpa [Relator.tgt] using hY)
  rwa [whiskA_nil] at this

theorem id_homMk (X : PCat P) : 𝟙 X = homMk 1 (one_mem_supp rfl) := rfl

end Generic

/-- Unfold the monoidal structure to representatives. -/
macro "pcat_unfold" loc:(Lean.Parser.Tactic.location)? : tactic =>
  `(tactic| simp only [monoidalComp, MonoidalCoherence.assoc_iso, MonoidalCoherence.assoc'_iso,
      MonoidalCoherence.refl_iso, MonoidalCoherence.whiskerLeft_iso,
      MonoidalCoherence.whiskerRight_iso, MonoidalCoherence.tensor_right_iso,
      MonoidalCoherence.tensor_right'_iso, MonoidalCoherence.left_iso, MonoidalCoherence.left'_iso,
      MonoidalCoherence.right_iso, MonoidalCoherence.right'_iso, Iso.trans_hom, Iso.refl_hom,
      Iso.symm_hom, whiskerLeftIso_hom, whiskerRightIso_hom, associator_hom, associator_inv,
      leftUnitor_hom, leftUnitor_inv, rightUnitor_hom, rightUnitor_inv, id_homMk,
      whiskerLeft_homMk, homMk_whiskerRight, homMk_comp, ← homMk_smul, ← homMk_add, ← homMk_sub,
      Category.assoc] $[$loc]?)

/-- Compute a product of whiskered strings. -/
macro "str_simp" : tactic =>
  `(tactic| simp only [whiskA_pth, whiskA_one, whiskA_nil, ← pth_nil, pth_mul, List.map_cons,
      List.map_nil, List.cons_append, List.nil_append, List.append_nil, Step.whisk,
      List.singleton_append, one_mul, mul_one, drels, DRel.lhs, DRel.rhs, DRel.curl, dp])

variable {R : Type*} [CommRing R] {z t δ : R}

/-- A single strand. -/
def ltr (b : Bool) : Dgm z t δ := ⟨[b]⟩

/-- An elementary diagram as a morphism. -/
def dgen (g : DGen) : (⟨dsig.src g⟩ : Dgm z t δ) ⟶ ⟨dsig.tgt g⟩ :=
  homMk (dp [⟨[], g, []⟩]) (Assignment.lone_mem (σ := dsig) g)

set_option maxHeartbeats 1600000 in
-- sixteen relations are read off, each by unfolding the monoidal structure
variable (z t δ) in
/-- The elementary diagrams satisfy the moves. -/
def dgm : Moves z t δ (ltr : Bool → Dgm z t δ) where
  X o a b := dgen (.X o a b)
  cupT := dgen (.cup true)
  cupF := dgen (.cup false)
  capT := dgen (.cap true)
  capF := dgen (.cap false)
  zigE := by
    simp only [dgen]; pcat_unfold
    exact given_eq (P := drels z t δ) (DRel.zig true) rfl rfl _ _
      (by str_simp; try rfl) (by str_simp; try rfl)
  zigE' := by
    simp only [dgen]; pcat_unfold
    exact given_eq (P := drels z t δ) (DRel.zig' true) rfl rfl _ _
      (by str_simp; try rfl) (by str_simp; try rfl)
  zigF := by
    simp only [dgen]; pcat_unfold
    exact given_eq (P := drels z t δ) (DRel.zig false) rfl rfl _ _
      (by str_simp; try rfl) (by str_simp; try rfl)
  zigF' := by
    simp only [dgen]; pcat_unfold
    exact given_eq (P := drels z t δ) (DRel.zig' false) rfl rfl _ _
      (by str_simp; try rfl) (by str_simp; try rfl)
  slideT o c := by
    simp only [dgen]; pcat_unfold
    exact given_eq (P := drels z t δ) (DRel.slide o true c) rfl rfl _ _
      (by str_simp; try rfl) (by str_simp; try rfl)
  slideF o c := by
    simp only [dgen]; pcat_unfold
    exact given_eq (P := drels z t δ) (DRel.slide o false c) rfl rfl _ _
      (by str_simp; try rfl) (by str_simp; try rfl)
  r2 o := by
    simp only [dgen]; pcat_unfold
    exact given_eq (P := drels z t δ) (DRel.r2 o) rfl rfl _ _
      (by str_simp; try rfl) (by str_simp; try rfl)
  r2F := by
    simp only [dgen]; pcat_unfold
    exact given_eq (P := drels z t δ) DRel.r2F rfl rfl _ _
      (by str_simp; try rfl) (by str_simp; try rfl)
  r2E := by
    simp only [dgen]; pcat_unfold
    exact given_eq (P := drels z t δ) DRel.r2E rfl rfl _ _
      (by str_simp; try rfl) (by str_simp; try rfl)
  r3 := by
    simp only [dgen, leftCross]; pcat_unfold
    exact given_eq (P := drels z t δ) DRel.r3 rfl rfl _ _
      (by str_simp; try rfl) (by str_simp; try rfl)
  fr1 := by
    simp only [dgen]; pcat_unfold
    exact given_eq (P := drels z t δ) DRel.fr1 rfl rfl _ _
      (by str_simp; try rfl) (by str_simp; try rfl)
  skein := by
    simp only [dgen]; pcat_unfold
    exact given_eq (P := drels z t δ) DRel.skein rfl rfl _ _
      (by str_simp; try rfl) (by str_simp; try rfl)
  twist := by
    simp only [dgen]; pcat_unfold
    exact given_eq (P := drels z t δ) DRel.twist rfl rfl _ _
      (by str_simp; try rfl) (by str_simp; try rfl)
  dim := by
    simp only [dgen]; pcat_unfold
    exact given_eq (P := drels z t δ) DRel.dim rfl rfl _ _
      (by str_simp; try rfl) (by str_simp; try rfl)

end

end QOU.OrientedSkein.Diagram
