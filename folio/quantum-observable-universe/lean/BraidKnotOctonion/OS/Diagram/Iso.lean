/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.OS.Diagram.Descent
import BraidKnotOctonion.OS.Diagram.ToDiagrams

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Brundan's Theorem 1.1

The oriented skein category `OS(z, t)`, that is oriented ribbon diagrams modulo the moves of
Figure 1 and the relations (S), (T), (D), is isomorphic to the strict linear monoidal category with
generators `S`, `T`, `C`, `D` and relations (1)–(5). A diagram in general position is a string of
crossings, cups and caps; planar isotopy is the interchange law together with the moves (R0).

-- Ref: [brundan2017] Brundan, Representations of the oriented skein category, Theorem 1.1
-/

set_option autoImplicit false

namespace QOU.OrientedSkein.Diagram

open MathlibExt.PresentedMonoidal QOU.OrientedSkein CategoryTheory MonoidalCategory

noncomputable section

variable {R : Type*} [CommRing R]

section

variable {z t δ : R}

theorem X_true_FF_string : (dgm z t δ).X true false false =
    𝟙 _ ⊗≫
    (dgm z t δ).cupF ▷ (ltr false ⊗ ltr false) ⊗≫
    ltr false ◁ (𝟙 (ltr true ⊗ ltr false) ⊗≫ (dgm z t δ).cupF ▷ (ltr true ⊗ ltr false) ⊗≫
      ltr false ◁ (dgm z t δ).X true true true ▷ ltr false ⊗≫
        (ltr false ⊗ ltr true) ◁ (dgm z t δ).capT ⊗≫ 𝟙 (ltr false ⊗ ltr true)) ▷ ltr false ⊗≫
      (ltr false ⊗ ltr false) ◁ (dgm z t δ).capT ⊗≫ 𝟙 _ := by
  rw [← (dgm z t δ).side_eq]; exact ((dgm z t δ).rot_X false false).symm

/-- Read off the image of an elementary diagram. -/
macro "gen_rel " e:term : tactic =>
  `(tactic| (
    have h := $e
    simp only [dgm, dgen] at h
    pcat_unfold at h
    have h := mem_of_homMk_eq h
    simp only [fromDgm_im, img, side2, OS.sidewaysPath, toFour_pth, stepMap, List.map_cons,
      List.map_nil, Assignment.ext_cons, Assignment.ext_nil, Assignment.step, map_smul, map_add,
      map_sub, map_one, bp, toDgm_S, toDgm_T, toDgm_C, toDgm_D]
    convert h using 2
    all_goals (str_simp; try rfl)))

/-- The image of an elementary diagram that is one of the four. -/
macro "gen_same" : tactic =>
  `(tactic| (
    refine (congrArg (· ∈ _) (sub_eq_zero.2 ?_)).mpr (zero_mem _)
    simp only [fromDgm_im, img, toFour_pth, stepMap, List.map_cons, List.map_nil,
      Assignment.ext_cons, Assignment.ext_nil, Assignment.step, bp, toDgm_S, toDgm_T, toDgm_C,
      toDgm_D, whiskA_nil, mul_one]))

set_option maxHeartbeats 1600000 in
-- twelve elementary diagrams are compared, each by unfolding the monoidal structure
/-- Each elementary diagram is the one built from `S`, `T`, `C`, `D`. -/
theorem to_from (g : DGen) : (toDgm R).ext ((fromDgm z t).im g) - pth [⟨[], g, []⟩] ∈
    rels (drels z t δ) (dsig.src g) (dsig.tgt g) := by
  rcases g with ⟨_ | _, _ | _, _ | _⟩ | ⟨_ | _⟩ | ⟨_ | _⟩
  · have e := (dgm z t δ).X_false_FF
    rw [X_true_FF_string] at e
    gen_rel e.symm
  · gen_rel (dgm z t δ).X_false_FE.symm
  · gen_rel (dgm z t δ).side_eq.symm
  · gen_rel (dgm z t δ).X_false_EE.symm
  · gen_rel (X_true_FF_string (z := z) (t := t) (δ := δ)).symm
  · gen_same
  · have e := (dgm z t δ).X_true_EF
    rw [(dgm z t δ).side_eq] at e
    gen_rel e.symm
  · gen_same
  · gen_same
  · gen_rel (dgm z t δ).cup_true.symm
  · gen_rel (dgm z t δ).cap_false.symm
  · gen_same

end

theorem from_to {z t δ : R} (g : OS.Gen) : (fromDgm z t).ext ((toDgm R).im g) - pth [⟨[], g, []⟩] ∈
    rels (brels z t δ) (bsig.src g) (bsig.tgt g) := by
  have e : (fromDgm z t).ext ((toDgm R).im g) = pth [⟨[], g, []⟩] := by
    cases g <;>
      simp only [toDgm_S, toDgm_T, toDgm_C, toDgm_D, dp, Assignment.ext_cons, Assignment.ext_nil,
        Assignment.step, fromDgm_im, img, toFour_pth, whiskA_nil, mul_one] <;> rfl
  rw [e, sub_self]; exact zero_mem _

variable (z t : Rˣ)

/-- `(t - t⁻¹) / z` -/
def loopVal : R := ↑z⁻¹ * (↑t - ↑t⁻¹)

theorem loopVal_spec : (z : R) * loopVal z t = ↑t - ↑t⁻¹ := by
  rw [loopVal, ← mul_assoc, Units.mul_inv, one_mul]

/-- A generator as a morphism of the presented category. -/
def fgen {z t δ : R} (g : OS.Gen) : (⟨bsig.src g⟩ : Four z t δ) ⟶ ⟨bsig.tgt g⟩ :=
  homMk (bp [⟨[], g, []⟩]) (Assignment.lone_mem (σ := bsig) g)

/-- The functor from the presented category to diagrams; the identity on words in `E = ↑`,
`F = ↓`. -/
def toDiagrams : Four (z : R) (t : R) (loopVal z t) ⥤ Dgm (z : R) (t : R) (loopVal z t) :=
  Assignment.functor toDgm_respects

/-- The functor from diagrams to the presented category. -/
def ofDiagrams : Dgm (z : R) (t : R) (loopVal z t) ⥤ Four (z : R) (t : R) (loopVal z t) :=
  Assignment.functor (fromDgm_respects (Units.mul_inv t) (loopVal_spec z t))

/-- **Brundan, Theorem 1.1.** For units `z`, `t` of a commutative ring, the oriented skein category
`OS(z, t)` is isomorphic to the strict linear monoidal category with the generators `S`, `T`, `C`,
`D` and the relations (1)–(5): the functors `toDiagrams` and `ofDiagrams` are inverse to each other,
they are linear and strictly monoidal, and `toDiagrams` sends `S` and `T` to the two crossings, `C`
to a cup and `D` to a cap.

Cited result: arxiv-1712.08953v1#theorem:1.1 -/
theorem oriented_skein_presentation :
    toDiagrams z t ⋙ ofDiagrams z t = 𝟭 _ ∧ ofDiagrams z t ⋙ toDiagrams z t = 𝟭 _ ∧
    (toDiagrams z t).Additive ∧
    (∀ (X Y : Four (z : R) (t : R) (loopVal z t)) (r : R) (f : X ⟶ Y),
      (toDiagrams z t).map (r • f) = r • (toDiagrams z t).map f) ∧
    (toDiagrams z t).obj (𝟙_ _) = 𝟙_ _ ∧
    (∀ X Y : Four (z : R) (t : R) (loopVal z t),
      (toDiagrams z t).obj (X ⊗ Y) = (toDiagrams z t).obj X ⊗ (toDiagrams z t).obj Y) ∧
    (∀ (X Y X' Y' : Four (z : R) (t : R) (loopVal z t)) (f : X ⟶ Y) (g : X' ⟶ Y'),
      (toDiagrams z t).map (f ⊗ₘ g) = (toDiagrams z t).map f ⊗ₘ (toDiagrams z t).map g) ∧
    (toDiagrams z t).obj ⟨[true]⟩ = ⟨[true]⟩ ∧ (toDiagrams z t).obj ⟨[false]⟩ = ⟨[false]⟩ ∧
    (toDiagrams z t).map (fgen .S) = dgen (.X true true true) ∧
    (toDiagrams z t).map (fgen .T) = dgen (.X true false true) ∧
    (toDiagrams z t).map (fgen .C) = dgen (.cup false) ∧
    (toDiagrams z t).map (fgen .D) = dgen (.cap true) := by
  have key : ∀ (g : OS.Gen) (π : List (Step dsig)), (toDgm R).im g = dp π →
      (toDgm R).ext (bp [⟨[], g, []⟩]) = dp π := fun g π h => by
    rw [Assignment.ext_cons, Assignment.ext_nil, Assignment.step, whiskA_nil, mul_one, h]
  exact ⟨Assignment.functor_comp _ _ from_to, Assignment.functor_comp _ _ to_from,
    inferInstanceAs (Assignment.functor _).Additive,
    fun X Y r f => (Assignment.homMap toDgm_respects X.w Y.w).map_smul r f, rfl, fun _ _ => rfl,
    fun _ _ _ _ f g => Assignment.functor_tensorHom _ f g, rfl, rfl,
    homMk_congr (key .S _ rfl) _ _, homMk_congr (key .T _ rfl) _ _,
    homMk_congr (key .C _ rfl) _ _, homMk_congr (key .D _ rfl) _ _⟩

end

end QOU.OrientedSkein.Diagram
