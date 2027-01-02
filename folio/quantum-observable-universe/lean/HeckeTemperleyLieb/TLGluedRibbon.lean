/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import HeckeTemperleyLieb.TLGluedBalanced
import MathlibExt.RibbonClosure

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# Duals and the ribbon structure on the glued Temperley–Lieb category

The idempotent completion `TLMonObj T hε` of the glued Temperley–Lieb category, taken modulo
negligibles, is **right rigid**, and with the balanced structure of `TLGluedBalanced` it is a
**ribbon category** (`MathlibExt.RibbonCategory`).

## Construction

* The one-strand object `strand = [0]` is self-dual (`strandPairing`): the cup is the vacuum
  idempotent `δ⁻¹ e_0`, the cap is `e_0`, and the two zigzag identities are the Temperley–Lieb
  relations `e_1 e_0 = zag`, `e_0 e_1 = zig` on three strands (`snakeG1`, `snakeG2`).
* Tensor powers `Vpow n = V^{⊗(n+1)}` get the nested pairing `vpowPairing` with `Vpow' n`
  (`MathlibExt.tensorExactPairing`), and `[n] ≅ Vpow n` (`vpowIso`).
* Every object `P` is a retract of `Vpow P.X.a`; its dual `dualObj P` is the mate idempotent
  cut out of `Vpow' P.X.a`, and `MathlibExt.retractExactPairing` gives `dualPairing`, hence the
  instance `rightRigid`.
* On one strand the twist is the scalar `ι A³` (`θG_strand`), so the ribbon condition holds for
  `strand`; `MathlibExt.ribbonPairing_tensor` and `MathlibExt.ribbonPairing_retract` carry it to
  every dual pair, and `MathlibExt.twist_rightDual_of_ribbonPairing` turns it into
  `θ_{Pᘁ} = (θ_P)ᘁ`. This is `ribbonCategory`, for `δ = A² + A⁻²` and `ι² = -1`.

Sorry-free; `#print axioms ribbonCategory` reports `propext`, `Classical.choice`, `Quot.sound`.

-- Ref: [kassel1995] Kassel, Quantum Groups, GTM 155, Springer 1995, Ch. XII and XIV
-- Ref: [turaev1994] Turaev, Quantum Invariants of Knots and 3-Manifolds, de Gruyter 1994, Ch. I, XII
-/

namespace QOU.HeckeTemperleyLieb.TLGluedBraided

open CategoryTheory MonoidalCategory
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLCableBraiding QOU.HeckeTemperleyLieb.TLZigzag
open QOU.HeckeTemperleyLieb.TLRectHom QOU.HeckeTemperleyLieb.TLQuotientTensor
open QOU.HeckeTemperleyLieb.TLQuotientBraiding QOU.HeckeTemperleyLieb.TLGluedAssoc
open QOU.HeckeTemperleyLieb.TLSlideIso QOU.HeckeTemperleyLieb.TLCupCap
open QOU.HeckeTemperleyLieb.TLGlued QOU.HeckeTemperleyLieb.TLGluedTensor
open QOU.HeckeTemperleyLieb.TLNegligible QOU.HeckeTemperleyLieb.TLQuotientModular
open QOU.HeckeTemperleyLieb.TLGluedMonoidal

section Ribbon

variable {K : Type*} [CommRing K] {δ ε : K} {T : MarkovTower δ ε} {hε : δ * ε = 1}

variable (T hε) in
/-- The one-strand object `[0]`. -/
noncomputable abbrev strand : TLMonObj T hε := (inclG T hε).obj (GObj.mk 0)

theorem strand_p : (strand T hε).p = 𝟙 (GObj.mk 0) := rfl

/-- The cup on one strand: `δ⁻¹ e_0`. -/
noncomputable def coevS :
    TLMonHom (unitObj (T := T) (hε := hε)) (mTensObj (strand T hε) (strand T hε)) where
  f := vacIdem
  comm := by
    rw [mTensObj_p, strand_p, unitObj_p]
    erw [tensHom_id, Category.comp_id]
    exact vacIdem_idem

/-- The cap element `e_0` on two strands. -/
noncomputable def capQ0 : Q T 1 := ((gen δ 1 0 : TLFin K δ 1) : Q T 1)

/-- The cap on one strand in `GObj`: `e_0 : [1] ⟶ [1]`. -/
noncomputable def evG : (GObj.mk 1 : GObj T hε) ⟶ GObj.mk 1 :=
  gl T hε 1 le_rfl rfl le_rfl rfl (capQ0 (T := T)) (mem_top 1 _)

theorem evG_vacIdem : evG (T := T) (hε := hε) ≫ vacIdem = evG := by
  unfold evG vacIdem
  rw [gl_comp 1]
  refine gl_congr 1 _ _ _ _ _ _ ?_
  rw [vacQ, capQ0, ← RingCon.coe_mul, vacTL, smul_mul_assoc, gen_sq (by omega), smul_smul,
    Ring.inverse_mul_cancel δ (IsUnit.of_mul_eq_one (a := δ) ε hε), one_smul]

theorem snakeG1 :
    tensHom (vacIdem (T := T) (hε := hε)) (𝟙 (GObj.mk 0)) ≫
      eqToHom (tensObj_assoc (GObj.mk 0) (GObj.mk 0) (GObj.mk 0)) ≫
        tensHom (𝟙 (GObj.mk 0)) (evG (T := T) (hε := hε)) = uL 0 ≫ vR 0 := by
  rw [← gl_id 0]
  unfold vacIdem evG uL uL' vR
  rw [tensHom_gl, tensHom_gl]
  simp only [eqToHom_refl, Category.id_comp]
  rw [gl_comp' (by omega : 1 + 0 + 1 = 0 + 1 + 1), gl_comp (0 + 1 + 1)]
  refine gl_congr (0 + 1 + 1) _ _ _ _ _ _ ?_
  rw [tensLvl_base T _ (mem_top 0 _), tensLvl_base T _ (mem_top 1 _), vacQ, capQ0,
    ← RingCon.coe_one, tensQ_coe, tensQ_coe, recastQ_coe, ← RingCon.coe_mul, PQ,
    ← RingCon.coe_mul, p_mul_zV (IsUnit.of_mul_eq_one (a := δ) ε hε)]
  congr 1
  rw [tens_one_left, tens_one_right, pl_gen _ (by omega), vacTL, map_smul, pl_gen _ (by omega),
    map_smul, recast_gen, zV, zag_succ, zag_succ, zag, mul_one, mul_smul_comm]

theorem snakeG2 :
    tensHom (𝟙 (GObj.mk 0)) (vacIdem (T := T) (hε := hε)) ≫
      eqToHom (tensObj_assoc (GObj.mk 0) (GObj.mk 0) (GObj.mk 0)).symm ≫
        tensHom (evG (T := T) (hε := hε)) (𝟙 (GObj.mk 0)) = uR 0 ≫ vL 0 := by
  rw [← gl_id 0]
  unfold vacIdem evG uR vL vL'
  rw [tensHom_gl, tensHom_gl]
  simp only [eqToHom_refl, Category.id_comp, Category.comp_id]
  rw [gl_comp' (by omega : 0 + 1 + 1 = 1 + 0 + 1), gl_comp (0 + 1 + 1)]
  refine gl_congr (0 + 1 + 1) _ _ _ _ _ _ ?_
  rw [tensLvl_base T _ (mem_top 0 _), tensLvl_base T _ (mem_top 1 _), vacQ, capQ0,
    ← RingCon.coe_one, tensQ_coe, tensQ_coe, recastQ_coe, ← RingCon.coe_mul, PQ,
    ← RingCon.coe_mul, zU_mul_p (IsUnit.of_mul_eq_one (a := δ) ε hε)]
  congr 1
  rw [tens_one_left, tens_one_right, pl_gen _ (by omega), vacTL, map_smul, pl_gen _ (by omega),
    map_smul, recast_gen, zU, zig_succ, zig_succ, zig, one_mul, mul_smul_comm]

/-- The cap on one strand: `e_0`. -/
noncomputable def evS :
    TLMonHom (mTensObj (strand T hε) (strand T hε)) (unitObj (T := T) (hε := hε)) where
  f := evG
  comm := by
    rw [mTensObj_p, strand_p, unitObj_p]
    erw [tensHom_id, Category.id_comp]
    exact evG_vacIdem

theorem strand_p' : (strand T hε).p = 𝟙 (strand T hε).X := rfl

theorem tlWhiskerLeft_f (P : TLMonObj T hε) {Q R : TLMonObj T hε} (g : Q ⟶ R) :
    (P ◁ g).f = tensHom P.p g.f := rfl
theorem tlWhiskerRight_f {P Q : TLMonObj T hε} (f : P ⟶ Q) (R : TLMonObj T hε) :
    (f ▷ R).f = tensHom f.f R.p := rfl
theorem tlAssoc_hom_f (P Q R : TLMonObj T hε) :
    (α_ P Q R).hom.f = tensHom (tensHom P.p Q.p) R.p ≫ eqToHom (tensObj_assoc P.X Q.X R.X) := rfl
theorem tlAssoc_inv_f (P Q R : TLMonObj T hε) :
    (α_ P Q R).inv.f = tensHom P.p (tensHom Q.p R.p) ≫ eqToHom (tensObj_assoc P.X Q.X R.X).symm :=
  rfl
theorem tlLeftUnitor_hom_f (P : TLMonObj T hε) : (λ_ P).hom.f = uL P.X.a ≫ P.p := rfl
theorem tlLeftUnitor_inv_f (P : TLMonObj T hε) : (λ_ P).inv.f = P.p ≫ vL P.X.a := rfl
theorem tlRightUnitor_hom_f (P : TLMonObj T hε) : (ρ_ P).hom.f = uR P.X.a ≫ P.p := rfl
theorem tlRightUnitor_inv_f (P : TLMonObj T hε) : (ρ_ P).inv.f = P.p ≫ vR P.X.a := rfl

theorem strand_snake1 :
    (coevS (T := T) (hε := hε) : 𝟙_ (TLMonObj T hε) ⟶ strand T hε ⊗ strand T hε) ▷ strand T hε ≫
      (α_ _ _ _).hom ≫ strand T hε ◁ (evS : strand T hε ⊗ strand T hε ⟶ 𝟙_ _) =
      (λ_ _).hom ≫ (ρ_ _).inv := by
  apply TLMonHom.ext
  rw [comp_f, comp_f, comp_f, tlWhiskerRight_f, tlAssoc_hom_f, tlWhiskerLeft_f, tlLeftUnitor_hom_f,
    tlRightUnitor_inv_f]
  simp only [strand_p', tensHom_id, Category.id_comp, Category.comp_id]
  exact snakeG1 (T := T) (hε := hε)

theorem strand_snake2 :
    strand T hε ◁ (coevS (T := T) (hε := hε) : 𝟙_ (TLMonObj T hε) ⟶ strand T hε ⊗ strand T hε) ≫
      (α_ _ _ _).inv ≫ (evS : strand T hε ⊗ strand T hε ⟶ 𝟙_ _) ▷ strand T hε =
      (ρ_ _).hom ≫ (λ_ _).inv := by
  apply TLMonHom.ext
  rw [comp_f, comp_f, comp_f, tlWhiskerRight_f, tlAssoc_inv_f, tlWhiskerLeft_f, tlLeftUnitor_inv_f,
    tlRightUnitor_hom_f]
  simp only [strand_p', tensHom_id, Category.id_comp, Category.comp_id]
  exact snakeG2 (T := T) (hε := hε)

/-- **The one-strand object is self-dual**, with cup `δ⁻¹ e_0` and cap `e_0`. -/
noncomputable instance strandPairing : ExactPairing (strand T hε) (strand T hε) where
  coevaluation' := coevS
  evaluation' := evS
  coevaluation_evaluation' := strand_snake2
  evaluation_coevaluation' := strand_snake1

variable (T hε) in
/-- The tensor powers `V^{⊗(n+1)}` of the one-strand object, bracketed to the left. -/
noncomputable def Vpow : ℕ → TLMonObj T hε
  | 0 => strand T hε
  | n + 1 => Vpow n ⊗ strand T hε

variable (T hε) in
/-- Their duals `V^{⊗(n+1)}`, bracketed to the right. -/
noncomputable def Vpow' : ℕ → TLMonObj T hε
  | 0 => strand T hε
  | n + 1 => strand T hε ⊗ Vpow' n

/-- The exact pairing between `Vpow n` and `Vpow' n`, nested cups and caps. -/
noncomputable instance vpowPairing : (n : ℕ) → ExactPairing (Vpow T hε n) (Vpow' T hε n)
  | 0 => strandPairing
  | n + 1 =>
    letI := vpowPairing n
    MathlibExt.tensorExactPairing (Vpow T hε n) (Vpow' T hε n) (strand T hε) (strand T hε)

variable (T hε) in
/-- `[n]` is the `n+1`-fold tensor power of the one-strand object. -/
noncomputable def vpowIso : (n : ℕ) → (inclG T hε).obj (GObj.mk n) ≅ Vpow T hε n
  | 0 => Iso.refl _
  | n + 1 =>
    eqToIso (inclG_tensorObj (T := T) (hε := hε) (GObj.mk n) (GObj.mk 0)) ≪≫
      whiskerRightIso (vpowIso n) (strand T hε)

/-- `Vpow n` has `Vpow' n` as right dual. -/
noncomputable instance vpowHasRightDual (n : ℕ) : HasRightDual (Vpow T hε n) where
  rightDual := Vpow' T hε n
  exact := vpowPairing n

/-- `P` is a retract of `[P.X]`: the inclusion. -/
def toIncl (P : TLMonObj T hε) : P ⟶ (inclG T hε).obj P.X :=
  ⟨P.p, by show P.p ≫ P.p ≫ 𝟙 _ = P.p; rw [Category.comp_id, P.idem]⟩

/-- `P` is a retract of `[P.X]`: the projection. -/
def fromIncl (P : TLMonObj T hε) : (inclG T hε).obj P.X ⟶ P :=
  ⟨P.p, by show 𝟙 _ ≫ P.p ≫ P.p = P.p; rw [Category.id_comp, P.idem]⟩

theorem toIncl_fromIncl (P : TLMonObj T hε) : toIncl P ≫ fromIncl P = 𝟙 P :=
  TLMonHom.ext P.idem

/-- The inclusion of `P` into the tensor power `Vpow P.X.a`. -/
noncomputable def retI (P : TLMonObj T hε) : P ⟶ Vpow T hε P.X.a :=
  toIncl P ≫ (vpowIso T hε P.X.a).hom

/-- The projection of `Vpow P.X.a` onto `P`. -/
noncomputable def retR (P : TLMonObj T hε) : Vpow T hε P.X.a ⟶ P :=
  (vpowIso T hε P.X.a).inv ≫ fromIncl P

theorem retI_retR (P : TLMonObj T hε) : retI P ≫ retR P = 𝟙 P := by
  rw [retI, retR, Category.assoc, Iso.hom_inv_id_assoc, toIncl_fromIncl]

/-- The idempotent on `Vpow P.X.a` cutting out `P`. -/
noncomputable def retE (P : TLMonObj T hε) : Vpow T hε P.X.a ⟶ Vpow T hε P.X.a :=
  retR P ≫ retI P

theorem retE_idem (P : TLMonObj T hε) : retE P ≫ retE P = retE P := by
  rw [retE, Category.assoc, ← Category.assoc (retI P), retI_retR, Category.id_comp]

theorem retE_mate_idem (P : TLMonObj T hε) : (retE P)ᘁ ≫ (retE P)ᘁ = (retE P)ᘁ := by
  rw [← comp_rightAdjointMate, retE_idem]

/-- **The right dual of `P`**: the mate idempotent cut out of `Vpow' P.X.a`. -/
noncomputable def dualObj (P : TLMonObj T hε) : TLMonObj T hε :=
  ⟨(Vpow' T hε P.X.a).X, (retE P)ᘁ.f, congrArg TLMonHom.f (retE_mate_idem P)⟩

/-- Inclusion of the dual. -/
noncomputable def dualJ (P : TLMonObj T hε) : dualObj P ⟶ Vpow' T hε P.X.a :=
  ⟨(retE P)ᘁ.f, by
    show (retE P)ᘁ.f ≫ (retE P)ᘁ.f ≫ (Vpow' T hε P.X.a).p = (retE P)ᘁ.f
    erw [TLMonHom.comm_right ((retE P)ᘁ)]
    rw [← comp_f, retE_mate_idem]⟩

/-- Projection onto the dual. -/
noncomputable def dualS (P : TLMonObj T hε) : Vpow' T hε P.X.a ⟶ dualObj P :=
  ⟨(retE P)ᘁ.f, by
    show (Vpow' T hε P.X.a).p ≫ (retE P)ᘁ.f ≫ (retE P)ᘁ.f = (retE P)ᘁ.f
    rw [← comp_f, retE_mate_idem]
    exact TLMonHom.comm_left ((retE P)ᘁ)⟩

theorem dualJ_dualS (P : TLMonObj T hε) : dualJ P ≫ dualS P = 𝟙 (dualObj P) :=
  TLMonHom.ext (by
    show (retE P)ᘁ.f ≫ (retE P)ᘁ.f = (retE P)ᘁ.f
    rw [← comp_f, retE_mate_idem])

theorem dualS_dualJ (P : TLMonObj T hε) : dualS P ≫ dualJ P = (retE P)ᘁ :=
  TLMonHom.ext (by
    show (retE P)ᘁ.f ≫ (retE P)ᘁ.f = (retE P)ᘁ.f
    rw [← comp_f, retE_mate_idem])

theorem ret_hη (P : TLMonObj T hε) :
    η_ (Vpow T hε P.X.a) (Vpow' T hε P.X.a) ≫ (retR P ≫ retI P) ▷ Vpow' T hε P.X.a =
      η_ (Vpow T hε P.X.a) (Vpow' T hε P.X.a) ≫ Vpow T hε P.X.a ◁ (dualS P ≫ dualJ P) := by
  rw [dualS_dualJ]
  exact (coevaluation_comp_rightAdjointMate (retE P)).symm

theorem ret_hε (P : TLMonObj T hε) :
    (dualS P ≫ dualJ P) ▷ Vpow T hε P.X.a ≫ ε_ (Vpow T hε P.X.a) (Vpow' T hε P.X.a) =
      Vpow' T hε P.X.a ◁ (retR P ≫ retI P) ≫ ε_ (Vpow T hε P.X.a) (Vpow' T hε P.X.a) := by
  rw [dualS_dualJ]
  exact rightAdjointMate_comp_evaluation (retE P)

/-- **Every object of `TLMonObj` has a right dual**, a retract of a tensor power of the
self-dual strand. -/
noncomputable instance dualPairing (P : TLMonObj T hε) : ExactPairing P (dualObj P) :=
  MathlibExt.retractExactPairing (retI P) (retR P) (dualJ P) (dualS P) (retI_retR P)
    (dualJ_dualS P) (ret_hη P) (ret_hε P)

/-- **The idempotent-completed glued Temperley–Lieb category is right rigid.** -/
noncomputable instance rightRigid : RightRigidCategory (TLMonObj T hε) where
  rightDual P := ⟨dualObj P⟩

section Balanced

variable {A : K} (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) {ι : K} (hι : ι ^ 2 = -1)

/-- On one strand the balancing twist is the scalar `ι A³`. -/
theorem θG_strand :
    θG hε A ι (GObj.mk 0 : GObj T hε) = (ι * A ^ 3) • 𝟙 (GObj.mk 0 : GObj T hε) := by
  rw [← gl_id 0, ← gl_smul]
  unfold θG
  refine gl_congr 0 _ _ _ _ _ _ ?_
  rw [zθ, twistQ, twist, Θ]
  simp [D, smul_smul]

/-- On the strand the twist is the scalar `ι A³`. -/
theorem mTwist_strand :
    mTwist hA hδ hι (strand T hε) = (ι * A ^ 3) • 𝟙 (strand T hε) :=
  TLMonHom.ext (by
    show 𝟙 _ ≫ θG hε A ι (GObj.mk 0) = (ι * A ^ 3) • 𝟙 (GObj.mk 0)
    rw [Category.id_comp, θG_strand])

theorem ribbonPairing_strand :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := balancedCategory (T := T) (hε := hε) hA hδ hι
    MathlibExt.RibbonPairing (strand T hε) (strand T hε) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := balancedCategory (T := T) (hε := hε) hA hδ hι
  show mTwist hA hδ hι (strand T hε) ▷ strand T hε ≫ ε_ _ _ =
    strand T hε ◁ mTwist hA hδ hι (strand T hε) ≫ ε_ _ _
  rw [mTwist_strand, MonoidalLinear.smul_whiskerRight, MonoidalLinear.whiskerLeft_smul,
    Linear.smul_comp, Linear.smul_comp, id_whiskerRight, MonoidalCategory.whiskerLeft_id]

theorem ribbonPairing_vpow (n : ℕ) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := balancedCategory (T := T) (hε := hε) hA hδ hι
    MathlibExt.RibbonPairing (Vpow T hε n) (Vpow' T hε n) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := balancedCategory (T := T) (hε := hε) hA hδ hι
  induction n with
  | zero => exact ribbonPairing_strand hA hδ hι
  | succ n ih => exact MathlibExt.ribbonPairing_tensor ih (ribbonPairing_strand hA hδ hι)

theorem ribbonPairing_dual (P : TLMonObj T hε) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := balancedCategory (T := T) (hε := hε) hA hδ hι
    MathlibExt.RibbonPairing P (dualObj P) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := balancedCategory (T := T) (hε := hε) hA hδ hι
  exact MathlibExt.ribbonPairing_retract (retI P) (retR P) (dualJ P) (dualS P) (retI_retR P)
    (dualJ_dualS P) (ret_hη P) (ret_hε P) (ribbonPairing_vpow hA hδ hι _)

/-- **The ribbon structure** on the idempotent-completed glued Temperley–Lieb category, for
`δ = A² + A⁻²` and `ι² = -1`: the balanced structure `balancedCategory` together with
`θ_{Pᘁ} = (θ_P)ᘁ` for the right duals `dualObj`. -/
noncomputable def ribbonCategory :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    MathlibExt.RibbonCategory (TLMonObj T hε) :=
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := balancedCategory (T := T) (hε := hε) hA hδ hι
  { balancedCategory (T := T) (hε := hε) hA hδ hι with
    twist_dual := fun P => MathlibExt.twist_rightDual_of_ribbonPairing P
      (ribbonPairing_dual hA hδ hι P) }

end Balanced

end Ribbon

end QOU.HeckeTemperleyLieb.TLGluedBraided
