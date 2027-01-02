/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.OS.Diagram.Strings

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# From diagrams to the presentation, for `z = q - q⁻¹`

The relations of Figure 1 hold for the images of the elementary diagrams in the presentation
    (1)–(5).

-- Ref: [brundan2017] Brundan, Representations of the oriented skein category, Theorem 1.1
-/

set_option autoImplicit false

namespace QOU.OrientedSkein.Diagram

open CategoryTheory MonoidalCategory MathlibExt.PresentedMonoidal QOU.OrientedSkein

noncomputable section

variable {R : Type*} [CommRing R] {q qi t ti δ : R}

/-- An equation between morphisms of `OSCat`, read as a consequence of (1)–(5). -/
theorem four_of_eq (hq : q * qi = 1) {X Y : OS.OSCat q qi t δ} {f g : OS.PA R}
    {hf : f ∈ OS.supp R X.w Y.w} {hg : g ∈ OS.supp R X.w Y.w}
    (h : (OS.homMk f hf : X ⟶ Y) = OS.homMk g hg) :
    toFour R f - toFour R g ∈ rels (brels (q - qi) t δ) X.w Y.w := by
  rw [← map_sub]; exact toFour_rels hq ((OS.mk_eq_mk hf hg).1 h)

theorem fromDgm_im (z t : R) (g : DGen) : (fromDgm z t).im g = toFour R (img z t g) := rfl

/-- Read off a relation from an equation between morphisms of `OSCat`. -/
macro "from_rel " hq:term ", " e:term : tactic =>
  `(tactic| (
    have h := $e
    simp only [osStr, Moves.copy, sX, sCupT, sCupF, sCapT, sCapF, leftCross] at h
    simp only [monoidalComp, MonoidalCoherence.assoc_iso, MonoidalCoherence.assoc'_iso,
      MonoidalCoherence.refl_iso, MonoidalCoherence.whiskerLeft_iso,
      MonoidalCoherence.whiskerRight_iso, MonoidalCoherence.tensor_right_iso,
      MonoidalCoherence.tensor_right'_iso, MonoidalCoherence.left_iso, MonoidalCoherence.left'_iso,
      MonoidalCoherence.right_iso, MonoidalCoherence.right'_iso, Iso.trans_hom, Iso.refl_hom,
      Iso.symm_hom, whiskerLeftIso_hom, whiskerRightIso_hom, OS.associator_hom, OS.associator_inv,
      OS.leftUnitor_hom, OS.leftUnitor_inv, OS.rightUnitor_hom, OS.rightUnitor_inv, OS.id_eq_homMk,
      OS.whiskerLeft_homMk, OS.homMk_whiskerRight, OS.homMk_comp, ← OS.homMk_smul, ← OS.homMk_add,
      ← OS.homMk_sub, Category.assoc] at h
    have h := four_of_eq $hq h
    simp only [map_mul, map_one, map_smul, map_sub, toFour_whiskA, st, one_mul, mul_one, whiskA_nil,
      whiskA_mul, whiskA_whiskA, whiskA_one, List.nil_append, List.append_nil] at h
    simp only [Assignment.ext_cons, Assignment.ext_nil, Assignment.step, fromDgm_im, map_smul,
      map_sub, map_one, mul_one, drels, DRel.lhs, DRel.rhs, DRel.curl, dp, whiskA_nil,
      Bool.not_true, Bool.not_false]
    try simp only [mul_assoc] at h ⊢
    exact h))

set_option maxHeartbeats 3200000 in
-- eighteen relations are read off, each by unfolding the monoidal structure
/-- **The relations of Figure 1 hold in the presentation**, for `z = q - q⁻¹`. -/
theorem fromDgm_respects_q (hg : OS.Good q qi t ti δ) :
    (fromDgm (q - qi) t).Respects (drels (q - qi) t δ) (brels (q - qi) t δ) := by
  intro ρ
  cases ρ with
  | zig a =>
    cases a
    · from_rel hg.hq, (osStr hg).zigF
    · from_rel hg.hq, (osStr hg).zigE
  | zig' a =>
    cases a
    · from_rel hg.hq, (osStr hg).zigF'
    · from_rel hg.hq, (osStr hg).zigE'
  | slide o a c =>
    cases a
    · from_rel hg.hq, (osStr hg).slideF o c
    · from_rel hg.hq, (osStr hg).slideT o c
  | r2 o => from_rel hg.hq, (osStr hg).r2 o
  | r2F => from_rel hg.hq, (osStr hg).r2F
  | r2E => from_rel hg.hq, (osStr hg).r2E
  | r3 => from_rel hg.hq, (osStr hg).r3
  | fr1 => from_rel hg.hq, (osStr hg).fr1
  | skein => from_rel hg.hq, (osStr hg).skein
  | twist => from_rel hg.hq, (osStr hg).twist
  | dim => from_rel hg.hq, (osStr hg).dim

end

end QOU.OrientedSkein.Diagram
