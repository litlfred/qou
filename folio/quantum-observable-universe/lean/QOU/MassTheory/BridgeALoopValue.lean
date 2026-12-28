import MathlibExt.QuantumSL2.CrossingFromLoop
import QOU.MassTheory.BridgeAHeckeIndependence
import QOU.MassTheory.BridgeAHeckePremise

/-!
# Bridge A: the Hecke relation holds when the loop value stays away from `±2`

Audit: `docs/audits/2026-12-23-bridge-a-locality-and-independence.md` (beans `qou-3ewg`, `qou-xp08`).

The Hecke relation on the crossing `B` of the fundamental object needs the premise
`B = a + b (ε ≫ η)` (`BridgeAHeckePremise`), which the axioms alone do not give
(`BridgeAHeckeIndependence`). This file derives the premise from a condition on one scalar, the loop
value `δ` of the fundamental object. Over any commutative ring, for a two-strand chiral universe with
free fibre:

* `crossingInSpan_of_loopScalar`: if `δ² - 4` is not a zero divisor then `B = a + b (ε ≫ η)` with
  `a b = 1`;
* `heckeCrossing_of_loopScalar`: so `B` satisfies a Hecke relation;
* `heckeCrossing_iff_loopScalar`: a Hecke crossing with `p⁴ - 1` not a zero divisor exists iff
  `δ² - 4` is not a zero divisor, since `p⁴ (δ² - 4) = (p⁴ - 1)²`.

Over a domain the condition is `δ² ≠ 4`; in terms of a root `q` of `x² + δ x + 1`, it is `q ≠ q⁻¹`.
No assumption is made on the endomorphisms of `V` or of `V ⊗ V`. The counterexample of
`BridgeAHeckeIndependence` has `δ² = 4` (`qFaithful_loopScalar_sq`): its parameter `q` is generic, but
it is not a root of `x² + δ x + 1`.

No measured value.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory Module
open MathlibExt.FibreTorsionFree

universe u v w

namespace QOU.MassTheory.BridgeALoopValue

open BridgeAHeckePremise

variable {R : Type w} [CommRing R] (Q : QuantumObservableUniverse.{u, v, w} R)

/-- **The missing premise follows from the loop value.** -/
theorem crossingInSpan_of_loopScalar (hχ : Q.TwoStrandChiral) {n : ℕ}
    (b : letI := Q.catInst; Basis (Fin n) R (Q.fibreFunctor.obj Q.fundamentalObj))
    (hδ : Q.loopScalar ^ 2 - 4 ∈ nonZeroDivisors R) : ∃ x y : R, x * y = 1 ∧ CrossingInSpan Q x y := by
  letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
  letI := Q.braidedInst; letI := Q.fibreMonoidal; letI := Q.fibreFaithful
  letI := Q.fibreAdditive; letI := Q.fibreLinear
  obtain rfl := Q.fibreRank_eq_two_of_chiral hχ b
  have he : MathlibExt.QuantumSL2.fibreForm Q.fibreFunctor Q.fundamentalObj
      ((β_ Q.fundamentalObj Q.fundamentalObj).hom ≫ Q.exteriorSquareProj ≫ Q.volumeIso.hom) =
      (-Q.twistScalarInv) • MathlibExt.QuantumSL2.fibreForm Q.fibreFunctor Q.fundamentalObj
        (Q.exteriorSquareProj ≫ Q.volumeIso.hom) := by
    rw [Q.braiding_volumeForm]
    simp only [MathlibExt.QuantumSL2.fibreForm, Functor.map_smul, Linear.smul_comp, Linear.comp_smul]
  obtain ⟨x, y, hxy, h⟩ := MathlibExt.QuantumSL2.exists_fibreEnd_braiding_eq Q.fibreFunctor
    Q.fundamentalObj b Q.coform (Q.exteriorSquareProj ≫ Q.volumeIso.hom) Q.coform_snake_left he hδ
  refine ⟨x, y, hxy, eq_of_endCoeff Q.fibreFunctor b ?_⟩
  have h1 : fibreEnd Q.fibreFunctor (β_ Q.fundamentalObj Q.fundamentalObj).hom =
      fibreEnd Q.fibreFunctor (x • 𝟙 (Q.fundamentalObj ⊗ Q.fundamentalObj)
        + y • ((Q.exteriorSquareProj ≫ Q.volumeIso.hom) ≫ Q.coform)) := by
    refine h.trans ?_
    simp [fibreEnd, MathlibExt.QuantumSL2.fibreForm, MathlibExt.QuantumSL2.fibreCoform, Functor.map_smul,
      Preadditive.add_comp, Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul]
  funext k l i j
  rw [endCoeff, endCoeff, h1]

/-- **The Hecke relation follows from the loop value.** -/
theorem heckeCrossing_of_loopScalar (hχ : Q.TwoStrandChiral) {n : ℕ}
    (b : letI := Q.catInst; Basis (Fin n) R (Q.fibreFunctor.obj Q.fundamentalObj))
    (hδ : Q.loopScalar ^ 2 - 4 ∈ nonZeroDivisors R) : ∃ p, Q.HeckeCrossing p :=
  let ⟨x, _, _, h⟩ := crossingInSpan_of_loopScalar Q hχ b hδ
  ⟨x, heckeCrossing_of_span Q h⟩

/-- A chiral universe with free fibre and no Hecke crossing has `δ² - 4` a zero divisor. -/
theorem loopScalar_sq_sub_of_not_hecke (hχ : Q.TwoStrandChiral) {n : ℕ}
    (b : letI := Q.catInst; Basis (Fin n) R (Q.fibreFunctor.obj Q.fundamentalObj))
    (h : ∀ p, ¬ Q.HeckeCrossing p) : Q.loopScalar ^ 2 - 4 ∉ nonZeroDivisors R := fun hδ =>
  let ⟨p, hp⟩ := heckeCrossing_of_loopScalar Q hχ b hδ
  h p hp

/-- Over a domain, a chiral universe with free fibre and no Hecke crossing has loop value `±2`. -/
theorem loopScalar_sq_of_not_hecke [IsDomain R] (hχ : Q.TwoStrandChiral) {n : ℕ}
    (b : letI := Q.catInst; Basis (Fin n) R (Q.fibreFunctor.obj Q.fundamentalObj))
    (h : ∀ p, ¬ Q.HeckeCrossing p) : Q.loopScalar ^ 2 = 4 := by
  by_contra hδ
  exact loopScalar_sq_sub_of_not_hecke Q hχ b h (mem_nonZeroDivisors_of_ne_zero (sub_ne_zero.2 hδ))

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

/-- `(p⁴ - 1)²` and `δ² - 4` differ by a unit when `δ = -(p² + p'²)` and `p p' = 1`. -/
theorem sub_mem_iff {δ p p' : R} (hp : p * p' = 1) (hδ : δ = -(p ^ 2 + p' ^ 2)) :
    p ^ 4 - 1 ∈ nonZeroDivisors R ↔ δ ^ 2 - 4 ∈ nonZeroDivisors R := by
  have hu : IsUnit (p ^ 4) := (IsUnit.of_mul_eq_one (a := p) p' hp).pow 4
  have h : p ^ 4 * (δ ^ 2 - 4) = (p ^ 4 - 1) * (p ^ 4 - 1) := by
    rw [hδ]
    linear_combination (2 * p ^ 4 * (p * p' + 1) + ((p * p') ^ 3 + (p * p') ^ 2 + p * p' + 1)) * hp
  constructor
  · intro h1
    exact (mul_mem_nonZeroDivisors.1 (h ▸ mul_mem h1 h1)).2
  · intro h1
    exact (mul_mem_nonZeroDivisors.1 (h ▸ mul_mem hu.mem_nonZeroDivisors h1)).1

/-- **The Hecke relation and the loop value.** A Hecke crossing with `p⁴ - 1` not a zero divisor
exists iff `δ² - 4` is not a zero divisor. -/
theorem heckeCrossing_iff_loopScalar (hχ : Q.TwoStrandChiral) {n : ℕ}
    (b : letI := Q.catInst; Basis (Fin n) R (Q.fibreFunctor.obj Q.fundamentalObj)) :
    (∃ p, p ^ 4 - 1 ∈ nonZeroDivisors R ∧ Q.HeckeCrossing p) ↔
      Q.loopScalar ^ 2 - 4 ∈ nonZeroDivisors R := by
  letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
  letI := Q.braidedInst; letI := Q.fibreMonoidal; letI := Q.fibreFaithful
  letI := Q.fibreAdditive; letI := Q.fibreLinear
  haveI : MonoidalPreadditive Q.C := monoidalPreadditive_of_faithful Q.fibreFunctor
  haveI : MonoidalLinear R Q.C := MonoidalLinear.ofFaithful R Q.fibreFunctor
  haveI := Q.nontrivial_of_chiral hχ
  obtain rfl := Q.fibreRank_eq_two_of_chiral hχ b
  set E := (Q.exteriorSquareProj ≫ Q.volumeIso.hom) ≫ Q.coform with hE
  have hsq : E ≫ E = Q.loopScalar • E := cupCap_sq Q
  -- no scalar kills the cup-cap
  have hE0 : ∀ u : R, u • E = 0 → u = 0 := fun u hu =>
    eq_zero_of_smul_cupCap_eq_zero Q.fibreFunctor b _ _ Q.coform_snake_left hu
  constructor
  · rintro ⟨p, hp4, hH⟩
    have hs := Q.p_mul_inv (Q.twistScalar_eq_cube hχ b hH)
    have h1 : E ≫ E = (-(p ^ 2 + (p ^ 2 * Q.twistScalarInv) ^ 2)) • E :=
      MathlibExt.HeckeBraidingSelfDual.cupCap_sq Q.coform_snake_left Q.coform_snake_right hH
        Q.braiding_volumeForm (Q.eq_zero_of_smul_braiding_sub hχ b _) hs
        (Q.eq_zero_of_smul_end_eq_zero b hp4)
    have h2 := hE0 (Q.loopScalar - -(p ^ 2 + (p ^ 2 * Q.twistScalarInv) ^ 2))
      (by rw [sub_smul, ← hsq, h1, sub_self])
    exact (sub_mem_iff hs (sub_eq_zero.1 h2)).1 hp4
  · intro h4
    obtain ⟨x, y, hxy, h⟩ := crossingInSpan_of_loopScalar Q hχ b h4
    have hH := heckeCrossing_of_span Q h
    have hs := Q.twistScalar_eq_cube hχ b hH
    have hr : -Q.twistScalarInv = -y ^ 3 := by
      linear_combination -y ^ 3 * Q.twistScalar_mul_inv + y ^ 3 * Q.twistScalarInv * hs
        + Q.twistScalarInv * (1 + x * y + (x * y) ^ 2) * hxy
    have h' : (β_ Q.fundamentalObj Q.fundamentalObj).hom = x • 𝟙 _ + y • E := h
    have h1 : (β_ Q.fundamentalObj Q.fundamentalObj).hom ≫ E = (-y ^ 3) • E := by
      rw [hE, ← Category.assoc, Q.braiding_volumeForm, Linear.smul_comp, hr]
    have h3 := hE0 (x + y * Q.loopScalar + y ^ 3) (by
      have : (x + y * Q.loopScalar) • E = (-y ^ 3) • E := by
        rw [← h1, h', Preadditive.add_comp, Linear.smul_comp, Linear.smul_comp, Category.id_comp,
          hsq, smul_smul, add_smul]
      rw [add_smul, this, neg_smul, neg_add_cancel])
    have hδ : Q.loopScalar = -(x ^ 2 + y ^ 2) := by
      linear_combination x * h3 - (Q.loopScalar + y ^ 2) * hxy
    exact ⟨x, (sub_mem_iff hxy hδ).2 h4, hH⟩

/-- The `q`-faithful universe has loop value `-2`, for every admissible `q` and over every ring. -/
theorem qFaithful_loopScalar [IsNoetherianRing R] (q qinv : R) (hq : q * qinv = 1)
    (hcasimir : IsUnit (q - qinv)) (hsix : IsUnit (6 : R)) (hgeneric : ∀ k : ℕ, 2 ≤ k → q ^ k ≠ 1) :
    (QFaithfulWitness.qFaithfulQOU R q qinv hq hcasimir hsix hgeneric).loopScalar = -2 := by
  change QFaithfulWitness.detVL (QFaithfulWitness.coformVL (1 : R)) = -2
  rw [QFaithfulWitness.coformVL_apply, one_smul, map_sub]
  simp [QFaithfulWitness.detVL, QFaithfulWitness.eb]
  norm_num

/-- **The counterexample sits at the excluded value** `δ² = 4`, over every ring. -/
theorem qFaithful_loopScalar_sq [IsNoetherianRing R] (q qinv : R) (hq : q * qinv = 1)
    (hcasimir : IsUnit (q - qinv)) (hsix : IsUnit (6 : R)) (hgeneric : ∀ k : ℕ, 2 ≤ k → q ^ k ≠ 1) :
    (QFaithfulWitness.qFaithfulQOU R q qinv hq hcasimir hsix hgeneric).loopScalar ^ 2 = 4 := by
  rw [qFaithful_loopScalar]; norm_num

end QOU.MassTheory.BridgeALoopValue
