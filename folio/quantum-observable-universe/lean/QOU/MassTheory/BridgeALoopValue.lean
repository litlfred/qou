import MathlibExt.RankTwoCrossing
import QOU.MassTheory.BridgeAHeckeIndependence
import QOU.MassTheory.BridgeAHeckePremise

/-!
# Bridge A: the Hecke relation holds when the loop value is not `±2`

Audit: `docs/audits/2026-12-23-bridge-a-locality-and-independence.md` (beans `qou-3ewg`, `qou-xp08`).

The Hecke relation on the crossing `B` of the fundamental object needs the premise
`B = a + b (ε ≫ η)` (`BridgeAHeckePremise`), which the axioms alone do not give
(`BridgeAHeckeIndependence`). This file derives the premise from a condition on one scalar, the loop
value `δ` of the fundamental object. Over a domain, for a two-strand chiral universe with free fibre:

* `crossingInSpan_of_loopScalar`: if `δ² ≠ 4` then `B = a + b (ε ≫ η)` with `a b = 1`;
* `heckeCrossing_of_loopScalar`: so `B` satisfies a Hecke relation;
* `heckeCrossing_iff_loopScalar`: a Hecke crossing with `p⁴ ≠ 1` exists iff `δ² ≠ 4`.

In terms of a root `q` of `x² + δ x + 1`, the condition is `q ≠ q⁻¹`. No assumption is made on the
endomorphisms of `V` or of `V ⊗ V`. The counterexample of `BridgeAHeckeIndependence` has `δ² = 4`
(`qFaithful_loopScalar_sq`): its parameter `q` is generic, but it is not a root of `x² + δ x + 1`.

No measured value.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory Module
open MathlibExt.FibreTorsionFree MathlibExt.RankTwoCrossing

universe u v w

namespace QOU.MassTheory.BridgeALoopValue

open BridgeAHeckePremise

variable {R : Type w} [CommRing R] [IsDomain R] (Q : QuantumObservableUniverse.{u, v, w} R)

/-- **The missing premise follows from the loop value.** -/
theorem crossingInSpan_of_loopScalar (hχ : Q.TwoStrandChiral) {n : ℕ}
    (b : letI := Q.catInst; Basis (Fin n) R (Q.fibreFunctor.obj Q.fundamentalObj))
    (hδ : Q.loopScalar ^ 2 ≠ 4) : ∃ x y : R, x * y = 1 ∧ CrossingInSpan Q x y := by
  letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
  letI := Q.braidedInst; letI := Q.fibreMonoidal; letI := Q.fibreFaithful
  letI := Q.fibreAdditive; letI := Q.fibreLinear
  obtain rfl := Q.fibreRank_eq_two_of_chiral hχ b
  have hloop : cap (formCoeff Q.fibreFunctor b (Q.exteriorSquareProj ≫ Q.volumeIso.hom))
      (coformCoeff Q.fibreFunctor b Q.coform) = Q.loopScalar :=
    coform_comp_form Q.fibreFunctor b _ Q.coform
  let V := Q.fundamentalObj
  let e : V ⊗ V ⟶ 𝟙_ Q.C := Q.exteriorSquareProj ≫ Q.volumeIso.hom
  have hv : (β_ V V).hom ≫ e = (-Q.twistScalarInv) • e := Q.braiding_volumeForm
  have hv' : (β_ V V).inv ≫ e = (-Q.twistScalar) • e := by
    have h : e = (-Q.twistScalarInv) • ((β_ V V).inv ≫ e) := by
      rw [← Linear.comp_smul, ← hv, Iso.inv_hom_id_assoc]
    conv_rhs => rw [h]
    rw [smul_smul, neg_mul_neg, Q.twistScalar_mul_inv, one_smul]
  have s1 : (β_ V V).hom ▷ V ≫ (α_ V V V).hom ≫ V ◁ e ≫ (ρ_ V).hom =
      (α_ V V V).hom ≫ V ◁ (β_ V V).inv ≫ (α_ V V V).inv ≫ e ▷ V ≫ (λ_ V).hom := by
    rw [MathlibExt.HeckeBraidingSelfDual.whiskerLeft_comp_rightUnitor_eq_braid_inv e]
    simp only [Category.assoc, Iso.hom_inv_id_assoc]
    rw [← comp_whiskerRight_assoc, Iso.hom_inv_id, id_whiskerRight, Category.id_comp]
  have s2 : (β_ V V).inv ▷ V ≫ (α_ V V V).hom ≫ V ◁ e ≫ (ρ_ V).hom =
      (α_ V V V).hom ≫ V ◁ (β_ V V).hom ≫ (α_ V V V).inv ≫ e ▷ V ≫ (λ_ V).hom := by
    rw [MathlibExt.FibreLoopScalar.whiskerLeft_comp_rightUnitor_eq_braid e]
    simp only [Category.assoc, Iso.hom_inv_id_assoc]
    rw [← comp_whiskerRight_assoc, Iso.inv_hom_id, id_whiskerRight, Category.id_comp]
  have sl : Slides (endCoeff Q.fibreFunctor b (β_ V V).hom) (endCoeff Q.fibreFunctor b (β_ V V).inv) (formCoeff Q.fibreFunctor b e)
      (-Q.twistScalarInv) (-Q.twistScalar) := by
    refine Slides.of_coeff (fun k l i j => ?_) (fun i j k m => slide_coeff Q.fibreFunctor b e _ _ s1 i j k m)
      (fun i j k m => slide_coeff Q.fibreFunctor b e _ _ s2 i j k m) (fun i j => ?_) (fun i j => ?_)
    · rw [← endCoeff_comp, Iso.inv_hom_id, endCoeff_id]
    · rw [← endCoeff_comp_form, hv, formCoeff_smul]
    · rw [← endCoeff_comp_form, hv', formCoeff_smul]
  have sn := fun m i => snake_coeff Q.fibreFunctor b e Q.coform Q.coform_snake_left i m
  have hsn : Snake (formCoeff Q.fibreFunctor b e) (coformCoeff Q.fibreFunctor b Q.coform) := by
    refine ⟨?_, sn⟩
    have s00 := sn 0 0; have s01 := sn 0 1; have s10 := sn 1 0; have s11 := sn 1 1
    simp only [Fin.sum_univ_two] at s00 s01 s10 s11
    simp at s00 s01 s10 s11
    exact snake_symm s00 s01 s10 s11
  obtain ⟨x, y, hxy, h⟩ := exists_eq_kauffman sl hsn (by rw [hloop]; exact hδ)
  refine ⟨x, y, hxy, eq_of_endCoeff Q.fibreFunctor b ?_⟩
  funext k l i j
  have hk := congrFun (congrFun (h (Std.e2 i j)) k) l
  have hop : op (endCoeff Q.fibreFunctor b (β_ V V).hom) (Std.e2 i j) k l = endCoeff Q.fibreFunctor b (β_ V V).hom k l i j := by
    simp only [op, Std.e2, Fin.sum_univ_two]
    fin_cases i <;> fin_cases j <;> simp
  have hcap : cap (formCoeff Q.fibreFunctor b e) (Std.e2 i j) = formCoeff Q.fibreFunctor b e i j := by
    simp only [cap, Std.e2, Fin.sum_univ_two]
    fin_cases i <;> fin_cases j <;> simp
  rw [hop, Pi.add_apply, Pi.add_apply, Pi.smul_apply, Pi.smul_apply, Pi.smul_apply, Pi.smul_apply,
    hcap, smul_eq_mul, smul_eq_mul] at hk
  rw [hk, endCoeff_add, endCoeff_smul, endCoeff_smul, endCoeff_id, endCoeff_form_coform]
  simp only [Std.e2, mul_assoc]
  rfl

/-- **The Hecke relation follows from the loop value.** -/
theorem heckeCrossing_of_loopScalar (hχ : Q.TwoStrandChiral) {n : ℕ}
    (b : letI := Q.catInst; Basis (Fin n) R (Q.fibreFunctor.obj Q.fundamentalObj))
    (hδ : Q.loopScalar ^ 2 ≠ 4) : ∃ p, Q.HeckeCrossing p :=
  let ⟨x, _, _, h⟩ := crossingInSpan_of_loopScalar Q hχ b hδ
  ⟨x, heckeCrossing_of_span Q h⟩

/-- A chiral universe with free fibre and no Hecke crossing has loop value `±2`. -/
theorem loopScalar_sq_of_not_hecke (hχ : Q.TwoStrandChiral) {n : ℕ}
    (b : letI := Q.catInst; Basis (Fin n) R (Q.fibreFunctor.obj Q.fundamentalObj))
    (h : ∀ p, ¬ Q.HeckeCrossing p) : Q.loopScalar ^ 2 = 4 := by
  by_contra hδ
  obtain ⟨p, hp⟩ := heckeCrossing_of_loopScalar Q hχ b hδ
  exact h p hp

omit [IsDomain R] in
/-- The cup-cap squares to the loop value times itself. -/
theorem cupCap_sq :
    letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
    let E := (Q.exteriorSquareProj ≫ Q.volumeIso.hom) ≫ Q.coform
    E ≫ E = Q.loopScalar • E := by
  letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
  letI := Q.fibreMonoidal; letI := Q.fibreFaithful
  letI := Q.fibreAdditive; letI := Q.fibreLinear
  intro E
  have h : Q.coform ≫ Q.exteriorSquareProj ≫ Q.volumeIso.hom = Q.loopScalar • 𝟙 (𝟙_ Q.C) :=
    eq_loopScalarOf_smul Q.fibreFunctor _
  calc E ≫ E = (Q.exteriorSquareProj ≫ Q.volumeIso.hom) ≫
        (Q.coform ≫ Q.exteriorSquareProj ≫ Q.volumeIso.hom) ≫ Q.coform := by
        simp only [E, Category.assoc]
    _ = _ := by rw [h, Linear.smul_comp, Category.id_comp, Linear.comp_smul]

/-- **The Hecke relation and the loop value.** A Hecke crossing with `p⁴ ≠ 1` exists iff the loop
value is not `±2`. -/
theorem heckeCrossing_iff_loopScalar (hχ : Q.TwoStrandChiral) {n : ℕ}
    (b : letI := Q.catInst; Basis (Fin n) R (Q.fibreFunctor.obj Q.fundamentalObj)) :
    (∃ p, p ^ 4 ≠ 1 ∧ Q.HeckeCrossing p) ↔ Q.loopScalar ^ 2 ≠ 4 := by
  letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
  letI := Q.braidedInst; letI := Q.fibreMonoidal; letI := Q.fibreFaithful
  letI := Q.fibreAdditive; letI := Q.fibreLinear
  haveI := Q.noZeroSMulDivisors_end b
  haveI : MonoidalPreadditive Q.C := monoidalPreadditive_of_faithful Q.fibreFunctor
  haveI : MonoidalLinear R Q.C := monoidalLinearOfFaithful R Q.fibreFunctor
  set E := (Q.exteriorSquareProj ≫ Q.volumeIso.hom) ≫ Q.coform with hE
  have hsq : E ≫ E = Q.loopScalar • E := cupCap_sq Q
  -- a crossing in the span is not a scalar, so the cup-cap is not zero
  have hE0 : ∀ x y, CrossingInSpan Q x y → E ≠ 0 := by
    intro x y h h0
    refine Q.braiding_ne_smul_id hχ b x ?_
    have h' : (β_ Q.fundamentalObj Q.fundamentalObj).hom = x • 𝟙 _ + y • E := h
    rw [h', h0, smul_zero, add_zero]
  constructor
  · rintro ⟨p, hp4, hH⟩ h4
    have hs := Q.p_mul_inv (Q.twistScalar_eq_cube hχ b hH)
    set p' := p ^ 2 * Q.twistScalarInv
    have h1 : E ≫ E = (-(p ^ 2 + p' ^ 2)) • E :=
      MathlibExt.HeckeBraidingSelfDual.cupCap_sq Q.coform_snake_left Q.coform_snake_right hH
        Q.braiding_volumeForm (Q.braiding_ne_smul_id hχ b _) hs hp4
    have h2 : (Q.loopScalar + (p ^ 2 + p' ^ 2)) • E = 0 := by
      rw [add_smul, ← hsq, h1, neg_smul, neg_add_cancel]
    have h3 := (eq_zero_or_eq_zero_of_smul_eq_zero h2).resolve_right (hE0 _ _ (Q.braiding_eq_kauffman hχ b hH hp4))
    have h5 : (p ^ 2 - p' ^ 2) ^ 2 = 0 := by
      linear_combination h4 - (Q.loopScalar - (p ^ 2 + p' ^ 2)) * h3 - 4 * (p * p' + 1) * hs
    have h6 : p ^ 2 = p' ^ 2 := sub_eq_zero.mp (pow_eq_zero_iff two_ne_zero |>.mp h5)
    exact hp4 (by linear_combination p ^ 2 * h6 + (p * p' + 1) * hs)
  · intro h4
    obtain ⟨x, y, hxy, h⟩ := crossingInSpan_of_loopScalar Q hχ b h4
    have hH := heckeCrossing_of_span Q h
    refine ⟨x, fun hx => h4 ?_, hH⟩
    have hs := Q.twistScalar_eq_cube hχ b hH
    have hr : -Q.twistScalarInv = -y ^ 3 := by
      linear_combination -y ^ 3 * Q.twistScalar_mul_inv + y ^ 3 * Q.twistScalarInv * hs
        + Q.twistScalarInv * (1 + x * y + (x * y) ^ 2) * hxy
    have h' : (β_ Q.fundamentalObj Q.fundamentalObj).hom = x • 𝟙 _ + y • E := h
    have h1 : (β_ Q.fundamentalObj Q.fundamentalObj).hom ≫ E = (-y ^ 3) • E := by
      rw [hE, ← Category.assoc, Q.braiding_volumeForm, Linear.smul_comp, hr]
    have h2 : (x + y * Q.loopScalar + y ^ 3) • E = 0 := by
      have : (x + y * Q.loopScalar) • E = (-y ^ 3) • E := by
        rw [← h1, h', Preadditive.add_comp, Linear.smul_comp, Linear.smul_comp, Category.id_comp,
          hsq, smul_smul, add_smul]
      rw [add_smul, this, neg_smul, neg_add_cancel]
    have h3 := (eq_zero_or_eq_zero_of_smul_eq_zero h2).resolve_right (hE0 _ _ h)
    have hδ : Q.loopScalar = -(x ^ 2 + y ^ 2) := by
      linear_combination x * h3 - (Q.loopScalar + y ^ 2) * hxy
    have hy : x ^ 2 = y ^ 2 := by
      linear_combination y ^ 2 * hx - x ^ 2 * (x * y + 1) * hxy
    rw [hδ, hy]
    linear_combination 4 * y ^ 2 * (-hy) + 4 * (x * y + 1) * hxy

/-- **The counterexample sits at the excluded value**: the `q`-faithful universe has loop value
`±2`, for every admissible `q`. -/
theorem qFaithful_loopScalar_sq [IsNoetherianRing R] (q qinv : R) (hq : q * qinv = 1)
    (hcasimir : IsUnit (q - qinv)) (hsix : IsUnit (6 : R)) (hgeneric : ∀ k : ℕ, 2 ≤ k → q ^ k ≠ 1) :
    (QFaithfulWitness.qFaithfulQOU R q qinv hq hcasimir hsix hgeneric).loopScalar ^ 2 = 4 :=
  loopScalar_sq_of_not_hecke _
    (BridgeAHeckeIndependence.qFaithful_chiral q qinv hq hcasimir hsix hgeneric)
    (n := 2) (Pi.basisFun R (Fin 2) : Basis (Fin 2) R (Fin 2 → R))
    (BridgeAHeckeIndependence.qFaithful_not_heckeCrossing q qinv hq hcasimir hsix hgeneric)

end QOU.MassTheory.BridgeALoopValue
