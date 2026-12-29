/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.AnnulusDeterminant
import MathlibExt.RibbonStrandCircle
import MathlibExt.PivotalDuality

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# From the skein of the annulus to the skein of the plane

In a ribbon category a picture in the annulus becomes a picture in the plane when the hole is filled.
`plane` is this map, a homomorphism of algebras from `Ann R C` to `End (𝟙_ C)`. The closed row idempotent
with `n + 1` strands and the one with `n` strands satisfy the recursion `plane_row`.

-- Ref: [arxiv-math-0408078v2] Hadji, Morton, A basis for the full Homfly skein of the annulus, §3
-/

namespace QOU.OrientedSkein.AnnulusRow

open CategoryTheory MonoidalCategory BraidedCategory _root_.MathlibExt _root_.MathlibExt.HTr
  _root_.MathlibExt.RibbonTrace _root_.MathlibExt.BalancedCategory _root_.MathlibExt.MurphySeries
  QOU.SchurWeyl QOU.OrientedSkein.Morton

universe r v w

variable {R : Type r} [CommRing R] {C : Type w} [Category.{v} C] [Preadditive C] [Linear R C]
  [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear R C] [BraidedCategory C]
  [RightRigidCategory C] [RibbonCategory C]

variable (R C) in
/-- fill the hole of the annulus -/
noncomputable def planeL : ((⟨𝟙_ C⟩ : HTr R C) ⟶ ⟨𝟙_ C⟩) →ₗ[R] (𝟙_ C ⟶ 𝟙_ C) :=
  HTr.desc (R := R) (X := 𝟙_ C) (Y := 𝟙_ C)
    (fun W =>
      { toFun := fun f => trR ((λ_ W).inv ≫ f ≫ (ρ_ W).hom)
        map_add' := fun f g => by rw [Preadditive.add_comp, Preadditive.comp_add, trR_add]
        map_smul' := fun r f => by
          rw [Linear.smul_comp, Linear.comp_smul, trR_smul]; rfl })
    (fun {V W} φ f => by
      change trR ((λ_ W).inv ≫ (f ≫ φ ▷ 𝟙_ C) ≫ (ρ_ W).hom) =
        trR ((λ_ V).inv ≫ (𝟙_ C ◁ φ ≫ f) ≫ (ρ_ V).hom)
      have h1 : (λ_ W).inv ≫ (f ≫ φ ▷ 𝟙_ C) ≫ (ρ_ W).hom = ((λ_ W).inv ≫ f ≫ (ρ_ V).hom) ≫ φ := by
        simp
      have h2 : (λ_ V).inv ≫ (𝟙_ C ◁ φ ≫ f) ≫ (ρ_ V).hom = φ ≫ (λ_ W).inv ≫ f ≫ (ρ_ V).hom := by
        simp
      rw [h1, h2, trR_comp_comm])

theorem planeL_cls (W : C) (f : 𝟙_ C ⊗ W ⟶ W ⊗ 𝟙_ C) :
    planeL R C (cls R W f) = trR ((λ_ W).inv ≫ f ≫ (ρ_ W).hom) := HTr.desc_cls _ _ _ _

theorem planeL_clos {W : C} (x : W ⟶ W) : planeL R C (clos x) = trR x := by
  refine (planeL_cls (R := R) W _).trans (congrArg _ ?_)
  simp

theorem planeL_comp (a b : (⟨𝟙_ C⟩ : HTr R C) ⟶ ⟨𝟙_ C⟩) :
    planeL R C (a ≫ b) = planeL R C b ≫ planeL R C a := by
  refine Skein.induction (P := fun a => planeL R C (HTr.comp a b) = planeL R C b ≫ planeL R C a)
    (fun W f => ?_) (fun x y hx hy => ?_) a
  · refine Skein.induction (P := fun b => planeL R C (HTr.comp (cls R W f) b) =
      planeL R C b ≫ planeL R C (cls R W f)) (fun V g => ?_) (fun x y hx hy => ?_) b
    · beta_reduce
      rw [comp_cls]
      refine (planeL_cls (R := R) (W ⊗ V) _).trans ?_
      rw [planeL_cls, planeL_cls, ← trR_tensor]
      congr 1
      simp only [stack, tensorHom_def]
      monoidal
    · have := congrArg₂ (· + ·) hx hy
      beta_reduce
      rw [map_add]
      refine (map_add (planeL R C) _ _).trans (this.trans ?_)
      exact (Preadditive.add_comp _ _ _ _ _ _).symm.trans
        (congrArg (· ≫ planeL R C (cls R W f)) (map_add (planeL R C) x y).symm)
  · have := congrArg₂ (· + ·) hx hy
    beta_reduce
    rw [map_add]
    refine (map_add (planeL R C) _ _).trans (this.trans ?_)
    exact (Preadditive.comp_add _ _ _ _ _ _).symm.trans
      (congrArg (planeL R C b ≫ ·) (map_add (planeL R C) x y).symm)

theorem planeL_one : planeL R C (𝟙 (⟨𝟙_ C⟩ : HTr R C)) = 𝟙 (𝟙_ C) := by
  change planeL R C (ofHom R (𝟙 (𝟙_ C))) = _
  refine (planeL_cls (R := R) (𝟙_ C) _).trans ?_
  refine Eq.trans (congrArg _ ?_) (dimR_tensorUnit (C := C))
  change (λ_ (𝟙_ C)).inv ≫ ((ρ_ (𝟙_ C)).hom ≫ 𝟙 (𝟙_ C) ≫ (λ_ (𝟙_ C)).inv) ≫ (ρ_ (𝟙_ C)).hom = _
  rw [Category.id_comp, ← unitors_equal]; simp

variable (R C) in
/-- **Fill the hole of the annulus**: a homomorphism of algebras. -/
noncomputable def plane : Ann R C →ₐ[R] End (𝟙_ C) :=
  AlgHom.ofLinearMap
    ((End.linearEquiv (R := R)).symm.toLinearMap ∘ₗ planeL R C ∘ₗ (End.linearEquiv (R := R)).toLinearMap)
    (End.ext planeL_one)
    fun a b => End.ext ((planeL_comp b.asHom a.asHom).trans (MathlibExt.endUnit_comm _ _))

theorem plane_clos {W : C} (x : W ⟶ W) : plane R C (End.of (clos x)) = End.of (trR x) :=
  End.ext (planeL_clos x)

/-- a closed diagram beside a strand -/
theorem trR_whiskerLeft (X : C) {Y : C} (g : Y ⟶ Y) : trR (X ◁ g) = trR g ≫ dimR X := by
  rw [← id_tensorHom, trR_tensor]; rfl

/-- Close the second strand of a crossing: a curl. -/
theorem closeR_hd {E P : C} (w : E ⊗ P ⟶ E ⊗ P) :
    RibbonTrace.ptrR (Y := E ⊗ P) (hd (β_ E E).hom P ≫ E ◁ w) = twist E ≫ RibbonTrace.ptrR w := by
  have h : (α_ E E P).hom ≫ (hd (β_ E E).hom P ≫ E ◁ w) ≫ (α_ E E P).inv =
      (β_ E E).hom ▷ P ≫ (α_ E E P).hom ≫ E ◁ w ≫ (α_ E E P).inv := by simp [hd]
  rw [RibbonTrace.ptrR_tensor, h, RibbonTrace.ptrR_whiskerRight_comp, RibbonTrace.ptrR_whiskerLeft,
    ← braiding_naturality_left, RibbonTrace.ptrR_whiskerRight_comp, ptrR_braiding, twist_naturality]

set_option allowUnsafeReducibility true in
attribute [local reducible] tpow

variable {s u : R} {E : C} {vi : R} {δ : R}

/-- cyclicity of the closure of all strands but the first -/
theorem closeR_comm {n : ℕ} (g : tpow E n ⟶ tpow E n) (w : E ⊗ tpow E n ⟶ E ⊗ tpow E n) :
    RibbonTrace.ptrR (w ≫ E ◁ g) = RibbonTrace.ptrR (E ◁ g ≫ w) := RibbonTrace.ptrR_comp_comm _ _

/-- **One strand more.** The traces of the row idempotents on `n + 1` and `n + 2` strands. -/
theorem trR_row {b : E ⊗ E ⟶ E ⊗ E} {x : ∀ n, tpow E n ⟶ tpow E n} (hb : b = (β_ E E).hom)
    (T : Tower (R := R) E b s x) (ht : twist E = vi • 𝟙 E) (hδ : dimR E = δ • 𝟙 _) (n : ℕ) :
    cc s (n + 2) • trR (x (n + 2)) = (δ + s * vi * cc s (n + 1)) • trR (x (n + 1)) := by
  subst hb
  have k : E ◁ x (n + 1) + s • (E ◁ x (n + 1) ≫ hd (β_ E E).hom (tpow E n) ≫ E ◁ GamM s T.g n) =
      (cc s (n + 2) • x (n + 2) : E ⊗ (E ⊗ tpow E n) ⟶ E ⊗ (E ⊗ tpow E n)) := by
    refine Eq.trans ?_ (T.up (n + 1))
    rw [GamM_succ T.cross, Preadditive.comp_add, Linear.comp_smul]
    exact congrArg (· + _) (Category.comp_id _).symm
  have k1 : RibbonTrace.ptrR (Y := E ⊗ tpow E n) (E ◁ x (n + 1) ≫ hd (β_ E E).hom (tpow E n) ≫
      E ◁ GamM s T.g n) = (vi * cc s (n + 1)) • RibbonTrace.ptrR (Y := tpow E n) (x (n + 1)) := by
    have c1 := closeR_comm (E := E) (n := n + 1) (GamM s T.g n)
      (E ◁ x (n + 1) ≫ hd (β_ E E).hom (tpow E n))
    rw [Category.assoc] at c1
    rw [c1, ← Category.assoc, ← MonoidalCategory.whiskerLeft_comp, T.left n,
      MonoidalLinear.whiskerLeft_smul, Linear.smul_comp, RibbonTrace.ptrR_smul]
    have c2 := closeR_comm (E := E) (n := n + 1) (x (n + 1)) (hd (β_ E E).hom (tpow E n))
    rw [← c2, closeR_hd, ht, Linear.smul_comp, Category.id_comp, smul_smul, mul_comm]
  have k2 := congrArg (fun f => trR (RibbonTrace.ptrR (Y := E ⊗ tpow E n) f)) k
  beta_reduce at k2
  rw [RibbonTrace.ptrR_add, RibbonTrace.ptrR_smul, RibbonTrace.ptrR_smul, k1, trR_add, trR_smul, trR_smul, trR_smul, trR_ptrR, trR_ptrR,
    trR_ptrR, trR_whiskerLeft, hδ, Linear.comp_smul, Category.comp_id, smul_smul] at k2
  rw [add_smul, mul_assoc, k2]

/-- **The closed row idempotents in the plane**: `[1] ⋯ [n] h_n = ∏ (δ + s v⁻¹ (1 + s² + ⋯))`. -/
theorem trR_row_prod {x : ∀ n, tpow E n ⟶ tpow E n} (h0 : x 0 = 𝟙 _)
    (T : Tower (R := R) E (β_ E E).hom s x) (ht : twist E = vi • 𝟙 E) (hδ : dimR E = δ • 𝟙 _) (n : ℕ) :
    (∏ i ∈ Finset.range n, cc s (i + 1)) • trR (x n) =
      (∏ i ∈ Finset.range n, (δ + s * vi * cc s i)) • 𝟙 (𝟙_ C) := by
  have h1 : trR (x 0) = 𝟙 _ := by rw [h0]; exact dimR_tensorUnit
  have h2 : cc s 1 • trR (x 1) = (δ + s * vi * cc s 0) • 𝟙 (𝟙_ C) := by
    have := T.up 0
    rw [GamM_zero, h0, whiskerLeft_id, Category.comp_id] at this
    rw [← trR_smul, ← this]
    refine (dimR_tensor E (𝟙_ C)).trans ?_
    rw [dimR_tensorUnit, Category.id_comp, hδ]; simp [cc]
  induction n with
  | zero => simp [h1]
  | succ n ih =>
    rw [Finset.prod_range_succ, Finset.prod_range_succ, mul_smul]
    rcases n with _ | n
    · simpa using h2
    · rw [trR_row rfl T ht hδ n, smul_comm, ih, smul_smul, mul_comm]

end QOU.OrientedSkein.AnnulusRow
