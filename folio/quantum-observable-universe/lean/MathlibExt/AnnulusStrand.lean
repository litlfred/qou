/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.StrandWords
import MathlibExt.StrandMoves
import MathlibExt.HorizontalTraceTurn

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The strand in the annulus

Let `C` be a braided linear category and `E`, `F` dual objects such that the crossing of `E` with itself
satisfies a quadratic relation and the curl on `E` is a scalar. In the annulus (`HTr R C`) the object `E`
is a `Strand`, with the turn around the annulus as its last datum (`AnnulusStrand.strand`), and the
strands `E` and `F` move over every object (`AnnulusStrand.moves`).
-/

namespace MathlibExt.HTr

open CategoryTheory MonoidalCategory BraidedCategory

universe r v u

section Explicit

variable {D : Type u} [Category.{v} D] [MonoidalCategory D] {E F : D}

theorem cup_form {p : E ⊗ E ⟶ E ⊗ E} {cup : 𝟙_ D ⟶ E ⊗ F} {c : F ⊗ E ⟶ E ⊗ F}
    (h : E ◁ cup ≫ (α_ E E F).inv ≫ p ▷ F ≫ (α_ E E F).hom =
      (ρ_ E).hom ≫ (λ_ E).inv ≫ cup ▷ E ≫ (α_ E F E).hom ≫ E ◁ c) :
    E ◁ cup ⊗≫ p ▷ F ⊗≫ 𝟙 (E ⊗ E ⊗ F) = 𝟙 _ ⊗≫ cup ▷ E ⊗≫ E ◁ c :=
  calc _ = E ◁ cup ≫ (α_ E E F).inv ≫ p ▷ F ≫ (α_ E E F).hom := by monoidal
    _ = _ := by rw [h]; monoidal

theorem cap_form {p : E ⊗ E ⟶ E ⊗ E} {cap : E ⊗ F ⟶ 𝟙_ D} {c : E ⊗ F ⟶ F ⊗ E}
    (h : (α_ E E F).inv ≫ p ▷ F ≫ (α_ E E F).hom ≫ E ◁ cap =
      E ◁ c ≫ (α_ E F E).inv ≫ cap ▷ E ≫ (λ_ E).hom ≫ (ρ_ E).inv) :
    𝟙 (E ⊗ E ⊗ F) ⊗≫ p ▷ F ⊗≫ E ◁ cap = E ◁ c ⊗≫ cap ▷ E ⊗≫ 𝟙 _ :=
  calc _ = (α_ E E F).inv ≫ p ▷ F ≫ (α_ E E F).hom ≫ E ◁ cap := by monoidal
    _ = _ := by rw [h]; monoidal

end Explicit

variable {R : Type r} [CommRing R] {C : Type u} [Category.{v} C]

section Braid

variable [MonoidalCategory C] [BraidedCategory C] {E F : C}

theorem cup_past' (cup : 𝟙_ C ⟶ E ⊗ F) :
    E ◁ cup ≫ (α_ E E F).inv ≫ (β_ E E).hom ▷ F ≫ (α_ E E F).hom =
      (ρ_ E).hom ≫ (λ_ E).inv ≫ cup ▷ E ≫ (α_ E F E).hom ≫ E ◁ (β_ E F).inv := by
  have := braiding_naturality_right E cup
  rw [braiding_tensor_right_hom, braiding_tensorUnit_right] at this
  have h2 := congrArg (· ≫ (α_ E F E).hom ≫ E ◁ (β_ E F).inv) this
  simpa [← MonoidalCategory.whiskerLeft_comp] using h2

theorem cup_past_inv (cup : 𝟙_ C ⟶ E ⊗ F) :
    E ◁ cup ≫ (α_ E E F).inv ≫ (β_ E E).inv ▷ F ≫ (α_ E E F).hom =
      (ρ_ E).hom ≫ (λ_ E).inv ≫ cup ▷ E ≫ (α_ E F E).hom ≫ E ◁ (β_ F E).hom := by
  have := braiding_inv_naturality_right E cup
  rw [braiding_tensor_left_inv, braiding_inv_tensorUnit_left] at this
  have h2 := congrArg (· ≫ (α_ E F E).hom ≫ E ◁ (β_ F E).hom) this
  simpa [← MonoidalCategory.whiskerLeft_comp] using h2

theorem cap_past' (cap : E ⊗ F ⟶ 𝟙_ C) :
    (α_ E E F).inv ≫ (β_ E E).inv ▷ F ≫ (α_ E E F).hom ≫ E ◁ cap =
      E ◁ (β_ E F).hom ≫ (α_ E F E).inv ≫ cap ▷ E ≫ (λ_ E).hom ≫ (ρ_ E).inv := by
  have := braiding_naturality_right E cap
  rw [braiding_tensor_right_hom, braiding_tensorUnit_right] at this
  have h2 := congrArg (fun f => (α_ E E F).inv ≫ (β_ E E).inv ▷ F ≫ (α_ E E F).hom ≫ f) this
  rw [← cancel_mono ((ρ_ E).hom ≫ (λ_ E).inv)]
  simpa [← comp_whiskerRight_assoc] using h2

theorem yang_inv : (α_ E E E).hom ≫ E ◁ (β_ E E).inv ≫ (α_ E E E).inv ≫ (β_ E E).inv ▷ E ≫
      (α_ E E E).hom ≫ E ◁ (β_ E E).inv = (β_ E E).inv ▷ E ≫ (α_ E E E).hom ≫ E ◁ (β_ E E).inv ≫
      (α_ E E E).inv ≫ (β_ E E).inv ▷ E ≫ (α_ E E E).hom := by
  have h := yang_baxter_iso E E E
  have h2 := congrArg Iso.inv h
  simp only [Iso.trans_inv, whiskerRightIso_inv, whiskerLeftIso_inv, Iso.symm_inv, Category.assoc] at h2
  rw [← Iso.eq_inv_comp]
  simpa using h2.symm

end Braid

variable [Preadditive C] [Linear R C] [MonoidalCategory C] [MonoidalPreadditive C]
  [MonoidalLinear R C] [BraidedCategory C]

section Transfer

variable {X Y Z : C}

theorem ci {f : X ⟶ Y} {g : Y ⟶ Z} {f' : (⟨X⟩ : HTr R C) ⟶ ⟨Y⟩} {g' : (⟨Y⟩ : HTr R C) ⟶ ⟨Z⟩}
    (hf : f' = incl.map f) (hg : g' = incl.map g) : f' ≫ g' = (incl (R := R)).map (f ≫ g) := by
  rw [hf, hg]; exact (incl.map_comp f g).symm

theorem wli {f : X ⟶ Y} {f' : (⟨X⟩ : HTr R C) ⟶ ⟨Y⟩} (hf : f' = incl.map f) :
    (⟨Z⟩ : HTr R C) ◁ f' = (incl (R := R)).map (Z ◁ f) := by rw [hf]; exact incl_whiskerLeft f Z

theorem wri {f : X ⟶ Y} {f' : (⟨X⟩ : HTr R C) ⟶ ⟨Y⟩} (hf : f' = incl.map f) :
    f' ▷ (⟨Z⟩ : HTr R C) = (incl (R := R)).map (f ▷ Z) := by rw [hf]; exact incl_whiskerRight f Z

theorem carry {f g : X ⟶ Y} {f' g' : (⟨X⟩ : HTr R C) ⟶ ⟨Y⟩} (h : f = g) (hf : f' = incl.map f)
    (hg : g' = incl.map g) : f' = g' := by rw [hf, hg, h]

end Transfer

open Lean Elab Tactic Meta in
/-- write a composite of images as an image -/
elab "carry_step" : tactic => do
  let t ← instantiateMVars (← (← getMainGoal).getType)
  let some (_, l, _) := t.consumeMData.eq? | throwError "not an equation"
  let n := l.consumeMData.getAppFn.constName
  if n == ``CategoryStruct.comp then evalTactic (← `(tactic| refine ci ?_ ?_))
  else if n == ``MonoidalCategoryStruct.whiskerLeft then evalTactic (← `(tactic| refine wli ?_))
  else if n == ``MonoidalCategoryStruct.whiskerRight then evalTactic (← `(tactic| refine wri ?_))
  else evalTactic (← `(tactic| exact rfl))

/-- write a composite of images as an image -/
macro "carry_tac" : tactic => `(tactic| repeat' carry_step)

theorem incl_smul {X Y : C} (r : R) (f : X ⟶ Y) :
    (incl (R := R)).map (r • f) = r • incl.map f := by
  change ofHom R _ = r • ofHom R _
  unfold ofHom
  rw [← cls_smul]
  simp

theorem curl_form {D : Type u} [Category.{v} D] [MonoidalCategory D] {E F : D} {p : E ⊗ E ⟶ E ⊗ E}
    {cup : 𝟙_ D ⟶ E ⊗ F} {cap : E ⊗ F ⟶ 𝟙_ D} {s : E ⊗ 𝟙_ D ⟶ E}
    (h : E ◁ cup ≫ (α_ E E F).inv ≫ p ▷ F ≫ (α_ E E F).hom ≫ E ◁ cap ≫ (ρ_ E).hom = s) :
    E ◁ cup ⊗≫ p ▷ F ⊗≫ E ◁ cap ⊗≫ 𝟙 E = s := by rw [← h]; monoidal

variable (R) in
/-- The hypotheses on two objects `E` and `F`. -/
structure AnnulusStrand (E F : C) [ExactPairing F E] [ExactPairing E F] where
  z : R
  θ : R
  quad : (β_ E E).hom = (β_ E E).inv + z • 𝟙 _
  coev : η_ E F = η_ F E ≫ (β_ F E).hom
  ev : ε_ E F = (β_ E F).inv ≫ ε_ F E
  curl : (β_ F E).hom ≫ ε_ F E = θ • ε_ E F

namespace AnnulusStrand

variable {E F : C} [ExactPairing F E] [ExactPairing E F] (H : AnnulusStrand R E F)

theorem curl' : E ◁ η_ E F ≫ (α_ E E F).inv ≫ (β_ E E).inv ▷ F ≫ (α_ E E F).hom ≫ E ◁ ε_ F E ≫
    (ρ_ E).hom = H.θ • (ρ_ E).hom := by
  have h := congrArg (· ≫ E ◁ ε_ F E ≫ (ρ_ E).hom) (cup_past_inv (η_ E F))
  simp only [Category.assoc] at h
  rw [h, ← MonoidalCategory.whiskerLeft_comp_assoc, H.curl, MonoidalLinear.whiskerLeft_smul]
  simp only [Linear.smul_comp, Linear.comp_smul]
  have := ExactPairing.evaluation_coevaluation_assoc E F (ρ_ E).hom
  rw [this]; simp

/-- **The strand `E` in the annulus.** -/
noncomputable def strand : Strand R (⟨E⟩ : HTr R C) ⟨F⟩ where
  p := isoOf (β_ E E).symm
  z := H.z
  a := ⟨turn R E, turnInv F E, turn_turnInv, turnInv_turn⟩
  c := isoOf (β_ E F).symm
  cup := incl.map (η_ E F)
  cap := incl.map (ε_ F E)
  θ := H.θ
  p_inv := by
    change ofHom R _ = ofHom R _ + H.z • ofHom R _
    have := congrArg (incl (R := R)).map H.quad
    refine this.trans ?_
    unfold incl ofHom
    dsimp only
    rw [← cls_smul, ← cls_add]
    refine congrArg (cls R (𝟙_ C)) ?_
    change _ = (ρ_ (E ⊗ E)).hom ≫ (β_ E E).inv ≫ (λ_ (E ⊗ E)).inv +
      H.z • ((ρ_ (E ⊗ E)).hom ≫ 𝟙 (E ⊗ E) ≫ (λ_ (E ⊗ E)).inv)
    simp
  braid := by
    refine carry (?_ : (α_ E E E).hom ≫ E ◁ (β_ E E).inv ≫ (α_ E E E).inv ≫ (β_ E E).inv ▷ E ≫
      (α_ E E E).hom ≫ E ◁ (β_ E E).inv = (β_ E E).inv ▷ E ≫ (α_ E E E).hom ≫ E ◁ (β_ E E).inv ≫
      (α_ E E E).inv ≫ (β_ E E).inv ▷ E ≫ (α_ E E E).hom) ?_ ?_
    · exact yang_inv
    · carry_tac
    · carry_tac
  turn := whiskerLeft_turn E E
  curl := by
    refine curl_form (Eq.trans ?_ (incl_smul H.θ (ρ_ E).hom))
    refine carry H.curl' (by carry_tac) rfl
  cup_past := cup_form (carry (cup_past' (η_ E F)) (by carry_tac) (by carry_tac))
  cap_past := cap_form (carry (cap_past' (ε_ F E)) (by carry_tac) (by carry_tac))

/-- **The strands move over every object.** -/
noncomputable def moves : H.strand.Moves where
  T := isoOf (β_ F E)
  ov X := incl.map (StrandMoves.ov E X.obj)
  sh X := incl.map (StrandMoves.sh X.obj)
  cl X := incl.map (StrandMoves.cl X.obj)
  W X Y g := ∃ f : X.obj ⟶ Y.obj, g = incl.map f
  W_left := by
    rintro X Y Z _ ⟨f, rfl⟩
    exact ⟨Z.obj ◁ f, incl_whiskerLeft f Z.obj⟩
  sh_natural := by
    rintro X Y _ ⟨f, rfl⟩
    exact carry (StrandMoves.sh_natural f) (by carry_tac) (by carry_tac)
  ov_nil := carry (braiding_inv_tensorUnit_right E) (by carry_tac) (by carry_tac)
  ov_E X := carry (StrandMoves.ov_tensor E E X.obj) (by carry_tac) (by carry_tac)
  ov_F X := carry (StrandMoves.ov_sh X.obj) (by carry_tac) (by carry_tac)
  cl_nil := by
    refine carry (?_ : StrandMoves.cl (𝟙_ C) = (ρ_ E).hom ▷ F ≫ ε_ F E) (by carry_tac) (by carry_tac)
    simp [StrandMoves.cl, StrandMoves.ov, ← unitors_inv_equal]
  cl_E X := carry (StrandMoves.cl_E X.obj) (by carry_tac) (by carry_tac)
  cl_F X := carry (StrandMoves.cl_sh X.obj) (by carry_tac) (by carry_tac)
  sh_cl X := carry (StrandMoves.sh_cl X.obj) (by carry_tac) (by carry_tac)
  cup_sh X := carry (StrandMoves.cup_sh X.obj) (by carry_tac) (by carry_tac)
  sh_T X := carry (StrandMoves.sh_T X.obj) (by carry_tac) (by carry_tac)
  cup_T := cup_form (carry (cup_past_inv (η_ E F)) (by carry_tac) (by carry_tac))

end AnnulusStrand

end MathlibExt.HTr
