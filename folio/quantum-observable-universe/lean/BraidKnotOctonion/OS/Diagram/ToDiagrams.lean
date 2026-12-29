/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.OS.Diagram.DgmMoves

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# From the presentation to diagrams

The generators `S`, `T`, `C`, `D` go to two crossings, a cup and a cap; the relations (1)–(5) hold
for these diagrams by the moves of Figure 1.

-- Ref: [brundan2017] Brundan, Representations of the oriented skein category, Theorem 1.1
-/

set_option autoImplicit false

namespace QOU.OrientedSkein.Diagram

open MathlibExt.PresentedMonoidal QOU.OrientedSkein CategoryTheory MonoidalCategory

noncomputable section

/-- An equation between morphisms, read as a relation. -/
theorem mem_of_homMk_eq {R : Type*} [CommRing R] {A : Type*} {σ : Signature A} {P : Relations R σ}
    {X Y : PCat P} {f g : PA R σ} {hf : f ∈ supp R σ X.w Y.w} {hg : g ∈ supp R σ X.w Y.w}
    (h : (homMk f hf : X ⟶ Y) = homMk g hg) : f - g ∈ rels P X.w Y.w := (mk_eq_mk hf hg).1 h

variable {R : Type*} [CommRing R] {z t δ : R}

variable (R) in
/-- The four generators as diagrams. -/
def toDgm : Assignment R bsig dsig where
  im
    | .S => dp [⟨[], .X true true true, []⟩]
    | .T => dp [⟨[], .X true false true, []⟩]
    | .C => dp [⟨[], .cup false, []⟩]
    | .D => dp [⟨[], .cap true, []⟩]
  mem g := by
    cases g <;> exact pth_mem_supp
      (by simp [Step.src, Step.tgt, dsig, bsig, OS.Gen.src, OS.Gen.tgt])

theorem toDgm_S : (toDgm R).im OS.Gen.S = dp [⟨[], .X true true true, []⟩] := rfl
theorem toDgm_T : (toDgm R).im OS.Gen.T = dp [⟨[], .X true false true, []⟩] := rfl
theorem toDgm_C : (toDgm R).im OS.Gen.C = dp [⟨[], .cup false, []⟩] := rfl
theorem toDgm_D : (toDgm R).im OS.Gen.D = dp [⟨[], .cap true, []⟩] := rfl

namespace Moves

variable {𝒞 : Type*} [Category 𝒞] [Preadditive 𝒞] [Linear R 𝒞]
  [MonoidalCategory 𝒞] [MonoidalPreadditive 𝒞] [MonoidalLinear R 𝒞] {V : Bool → 𝒞}
  (M : Moves z t δ V)

/-- Relation (1). -/
theorem one : M.X true true true ≫ M.X true true true = z • M.X true true true + 𝟙 _ := by
  have h := M.r2 true
  rw [Bool.not_true, M.X_false_EE, Preadditive.comp_sub, Linear.comp_smul, Category.comp_id,
    sub_eq_iff_eq_add] at h
  rw [h, add_comm]

/-- The sideways crossing of relation (4). -/
theorem side_eq : M.X false true false = 𝟙 (V true ⊗ V false) ⊗≫ M.cupF ▷ (V true ⊗ V false) ⊗≫
    V false ◁ M.X true true true ▷ V false ⊗≫ (V false ⊗ V true) ◁ M.capT ⊗≫
      𝟙 (V false ⊗ V true) := (M.rot_X true true).symm

/-- Relation (4), one side. -/
theorem four : M.X true false true ≫ (𝟙 (V true ⊗ V false) ⊗≫ M.cupF ▷ (V true ⊗ V false) ⊗≫
    V false ◁ M.X true true true ▷ V false ⊗≫ (V false ⊗ V true) ◁ M.capT ⊗≫
      𝟙 (V false ⊗ V true)) = 𝟙 _ := by rw [← M.side_eq, M.r2F]

/-- Relation (4), the other side. -/
theorem four' : (𝟙 (V true ⊗ V false) ⊗≫ M.cupF ▷ (V true ⊗ V false) ⊗≫
    V false ◁ M.X true true true ▷ V false ⊗≫ (V false ⊗ V true) ◁ M.capT ⊗≫
      𝟙 (V false ⊗ V true)) ≫ M.X true false true = 𝟙 _ := by rw [← M.side_eq, M.r2E]

end Moves

/-- Compute the image of a string. -/
macro "to_simp" : tactic =>
  `(tactic| simp only [Assignment.ext_cons, Assignment.ext_nil, Assignment.step, map_smul, map_add,
      map_sub, map_one, brels, BRel.lhs, BRel.rhs, BRel.side, bp, List.cons_append,
      List.nil_append, toDgm_S, toDgm_T,
      toDgm_C, toDgm_D])

/-- Read an equation between morphisms as the membership to be shown. -/
macro "to_rel " e:term : tactic =>
  `(tactic| (
    have h := $e
    simp only [dgm, dgen, leftCross] at h
    pcat_unfold at h
    have h := mem_of_homMk_eq h
    to_simp
    convert h using 2
    all_goals (str_simp; try rfl)))

set_option maxHeartbeats 1600000 in
-- seven relations are read off, each by unfolding the monoidal structure
/-- **The relations (1)–(5) hold for diagrams.** -/
theorem toDgm_respects : (toDgm R).Respects (brels z t δ) (drels z t δ) := by
  intro ρ
  cases ρ with
  | quad => to_rel (dgm z t δ).one
  | braid => to_rel (dgm z t δ).r3
  | zigE => to_rel (dgm z t δ).zigE
  | zigF => to_rel (dgm z t δ).zigF'
  | TS => to_rel (dgm z t δ).four
  | ST => to_rel (dgm z t δ).four'
  | dim => to_rel (dgm z t δ).five

end

end QOU.OrientedSkein.Diagram
